// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import '../models/api_models.dart';
import '../models/dashboard_data.dart';
import '../services/analysis_service.dart';
import '../services/farm_service.dart';
import '../services/mock_data_service.dart';
import '../services/weather_service.dart';

class DashboardViewModel extends ChangeNotifier {
  // State
  bool _isLoading = true;
  DashboardStats _stats = DashboardStats.empty();
  List<FieldStatus> _fields = [];
  List<ActivityLog> _activities = [];
  WeatherData _weather = WeatherData.getMockData();
  String? _selectedFarmId;
  List<double> _soilMoistureHistory = [];

  // Getters
  bool get isLoading => _isLoading;
  DashboardStats get stats => _stats;
  List<FieldStatus> get fields => _fields;
  List<ActivityLog> get activities => _activities;
  WeatherData get weather => _weather;
  String? get selectedFarmId => _selectedFarmId;

  final WeatherService _weatherService = WeatherService();
  final FarmService _farmService = FarmService();
  final AnalysisService _analysisService = AnalysisService();

  // Initialize data
  Future<void> initData() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load mock data for activities
      _activities = ActivityLog.getMockList();

      // Fetch real farms
      await _fetchFarms();

      // Stop loading to show UI immediately
      _isLoading = false;
      notifyListeners();

      // Fetch real weather data in background
      await _fetchWeatherData();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _fetchFarms() async {
    try {
      final farmDtos = await _farmService.getMyFarms();
      _fields = farmDtos.map((dto) => _mapDtoToFieldStatus(dto)).toList();

      if (_fields.isNotEmpty && _selectedFarmId == null) {
        _selectedFarmId = _fields.first.id;
      }
      _updateStats();

      // Fetch NDVI for each farm in background
      _fetchNdviForFarms(farmDtos);
    } catch (e) {
      // Fallback to mock farms so dashboard is never blank
      final mockDtos = MockDataService.getMockFarms();
      _fields = mockDtos.map((dto) => _mapDtoToFieldStatus(dto)).toList();
      if (_selectedFarmId == null && _fields.isNotEmpty) {
        _selectedFarmId = _fields.first.id;
      }
      _updateStats();
    }
  }

  Future<void> _fetchNdviForFarms(List<FarmAreaResponseDTO> farmDtos) async {
    try {
      final now = DateTime.now();
      final startDate = now.subtract(const Duration(days: 60));

      for (int i = 0; i < farmDtos.length; i++) {
        final dto = farmDtos[i];
        if (dto.coordinates.isEmpty) continue;

        try {
          // Calculate bbox from coordinates
          double minLat = double.infinity, maxLat = -double.infinity;
          double minLng = double.infinity, maxLng = -double.infinity;
          for (var coord in dto.coordinates) {
            if (coord.latitude < minLat) minLat = coord.latitude;
            if (coord.latitude > maxLat) maxLat = coord.latitude;
            if (coord.longitude < minLng) minLng = coord.longitude;
            if (coord.longitude > maxLng) maxLng = coord.longitude;
          }

          final request = NDVIRequest(
            bbox: [minLng, minLat, maxLng, maxLat],
            startDate: startDate.toIso8601String(),
            endDate: now.toIso8601String(),
            farmId: dto.id,
          );

          final response = await _analysisService.calculateNDVI(request);

          // Update the field with real NDVI
          if (i < _fields.length) {
            _fields[i] = FieldStatus(
              id: _fields[i].id,
              name: _fields[i].name,
              status: _getNdviStatus(response.meanNdvi),
              ndvi: response.meanNdvi,
              area: _fields[i].area,
              lastUpdate: _fields[i].lastUpdate,
            );
          }
        } catch (e) {
          // Keep default NDVI if fetch fails for this farm
        }
      }

      _updateStats();
      notifyListeners();
    } catch (e) {
      // Silent fail
    }
  }

  String _getNdviStatus(double ndvi) {
    if (ndvi >= 0.6) return 'excellent';
    if (ndvi >= 0.4) return 'healthy';
    if (ndvi >= 0.2) return 'moderate';
    return 'warning';
  }

  void _updateStats() {
    double totalArea = 0;
    double totalNdvi = 0;

    if (_fields.isNotEmpty) {
      for (var field in _fields) {
        totalArea += field.area;
        totalNdvi += field.ndvi;
      }
      totalNdvi = totalNdvi / _fields.length;
    }

    double currentSoilMoisture = 0;
    if (_soilMoistureHistory.isNotEmpty) {
      currentSoilMoisture = _soilMoistureHistory.first;
    }

    _stats = DashboardStats(
      totalFields: _fields.length,
      totalArea: totalArea,
      averageNDVI: totalNdvi,
      activeAlerts: 0, // Placeholder
      soilMoisture: currentSoilMoisture,
      weatherCondition: _weather.condition,
      temperature: _weather.temperature,
      soilMoistureHistory: _soilMoistureHistory,
    );
  }

  void selectFarm(String id) {
    _selectedFarmId = id;
    notifyListeners();
  }

  FieldStatus _mapDtoToFieldStatus(FarmAreaResponseDTO dto) {
    return FieldStatus(
      id: dto.id.toString(),
      name: dto.name,
      status: 'healthy', // Default status as backend doesn't provide it yet
      ndvi: 0.0, // Default
      area: dto.areaSize ?? 0.0,
      lastUpdate: 'Hôm nay',
    );
  }

  Future<void> _fetchWeatherData() async {
    try {
      final position = await _weatherService.getCurrentLocation();
      final weatherData = await _weatherService.getWeatherData(
        position.latitude,
        position.longitude,
      );
      _weather = _mapToWeatherData(weatherData);

      if (weatherData['hourly'] != null &&
          weatherData['hourly']['soil_moisture'] != null) {
        final soilMoistureList =
            (weatherData['hourly']['soil_moisture'] as List).cast<double>();
        _soilMoistureHistory = [];
        // Aggregate to daily (assuming 24 hours per day)
        for (int i = 0; i < 7; i++) {
          double sum = 0;
          int count = 0;
          for (int j = 0; j < 24; j++) {
            final int index = i * 24 + j;
            if (index < soilMoistureList.length) {
              sum += soilMoistureList[index];
              count++;
            }
          }
          if (count > 0) {
            // Convert m³/m³ to percentage (approximate, assuming 0.5 is saturation)
            _soilMoistureHistory.add((sum / count) * 200);
          } else {
            _soilMoistureHistory.add(0);
          }
        }
      }

      // If soil_moisture not in API response, use fallback
      if (_soilMoistureHistory.isEmpty) {
        _soilMoistureHistory = [62, 68, 55, 72, 65, 70, 67];
      }

      _updateStats();
      notifyListeners();
    } catch (e) {
      // Fallback mock soil moisture history
      if (_soilMoistureHistory.isEmpty) {
        _soilMoistureHistory = [62, 68, 55, 72, 65, 70, 67];
        _updateStats();
        notifyListeners();
      }
    }
  }

  WeatherData _mapToWeatherData(Map<String, dynamic> data) {
    final current = data['current'];
    final weatherCode = current['weather_code'] as int;
    final weatherInfo = _weatherService.getWeatherInfo(weatherCode, 'vi');

    return WeatherData(
      condition: weatherInfo['desc'] ?? 'Không xác định',
      temperature: (current['temperature_2m'] as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num).toInt(),
      rainfall: (current['precipitation'] as num).toDouble(),
      icon: _getWeatherEmoji(weatherInfo['icon']),
    );
  }

  String _getWeatherEmoji(String? iconName) {
    switch (iconName) {
      case 'clear_day':
        return '☀️';
      case 'partly_cloudy_day':
        return '⛅';
      case 'cloudy':
        return '☁️';
      case 'foggy':
        return '🌫️';
      case 'rainy_light':
        return '🌦️';
      case 'rainy':
        return '🌧️';
      case 'rainy_heavy':
        return '⛈️';
      case 'thunderstorm':
        return '⛈️';
      default:
        return '☁️';
    }
  }

  // Refresh data
  Future<void> refreshData() async {
    await initData();
  }
}
