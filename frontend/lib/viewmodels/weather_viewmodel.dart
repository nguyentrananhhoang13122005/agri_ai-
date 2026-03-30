// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../models/api_models.dart';
import '../services/ai_service.dart';
import '../services/farm_service.dart';
import '../services/weather_service.dart';

class WeatherViewModel extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  final FarmService _farmService = FarmService();
  final AiService _aiService = AiService();

  // State
  bool _isLoading = true;
  String _locationName = "Thái Nguyên";
  Map<String, dynamic>? _weatherData;
  List<Map<String, dynamic>> _searchResults = [];
  bool _showSearchResults = false;
  LatLng _currentLocation = const LatLng(21.5944, 105.8412);
  String _forecastTab = 'hourly';
  String? _errorMessage;
  String _languageCode = 'vi';

  // Farm state
  List<FarmAreaResponseDTO> _farms = [];
  FarmAreaResponseDTO? _selectedFarm;

  // AI analysis state
  Map<String, dynamic>? _aiAnalysis;
  bool _isLoadingAnalysis = false;

  // Getters
  bool get isLoading => _isLoading;
  String get locationName => _locationName;
  Map<String, dynamic>? get weatherData => _weatherData;
  List<Map<String, dynamic>> get searchResults => _searchResults;
  bool get showSearchResults => _showSearchResults;
  LatLng get currentLocation => _currentLocation;
  String get forecastTab => _forecastTab;
  String? get errorMessage => _errorMessage;
  List<FarmAreaResponseDTO> get farms => _farms;
  FarmAreaResponseDTO? get selectedFarm => _selectedFarm;
  Map<String, dynamic>? get aiAnalysis => _aiAnalysis;
  bool get isLoadingAnalysis => _isLoadingAnalysis;

  // Setters
  void setForecastTab(String tab) {
    _forecastTab = tab;
    notifyListeners();
  }

  void toggleSearchResults(bool show) {
    _showSearchResults = show;
    notifyListeners();
  }

  void clearErrorMessage() {
    _errorMessage = null;
    notifyListeners();
  }

  // Load user farms
  Future<void> _loadFarms() async {
    try {
      _farms = await _farmService.getMyFarms();
    } catch (_) {
      _farms = [];
    }
  }

  // Select a farm zone and fetch its weather
  void selectFarm(FarmAreaResponseDTO farm) {
    _selectedFarm = farm;
    final center = _calculateCenter(farm.coordinates);
    _currentLocation = center;
    _locationName = farm.name;
    _isLoading = true;
    _showSearchResults = false;
    notifyListeners();
    fetchWeather(center.latitude, center.longitude, preserveLocationName: true);
  }

  // Calculate polygon centroid
  LatLng _calculateCenter(List<LatLng> points) {
    if (points.isEmpty) return const LatLng(21.5944, 105.8412);
    double lat = 0.0, lng = 0.0;
    for (final p in points) {
      lat += p.latitude;
      lng += p.longitude;
    }
    return LatLng(lat / points.length, lng / points.length);
  }

  // Initialize weather data
  Future<void> initWeather(String languageCode) async {
    _languageCode = languageCode;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Load user farms first
    await _loadFarms();
    notifyListeners();

    if (_farms.isNotEmpty) {
      // Default to first farm
      _selectedFarm = _farms.first;
      final center = _calculateCenter(_selectedFarm!.coordinates);
      _currentLocation = center;
      _locationName = _selectedFarm!.name;
      await fetchWeather(center.latitude, center.longitude,
          preserveLocationName: true);
      return;
    }

    // No farms — try GPS
    try {
      final position = await _weatherService.getCurrentLocation();
      _currentLocation = LatLng(position.latitude, position.longitude);
      _locationName = "Vị trí hiện tại (GPS)";
      await fetchWeather(_currentLocation.latitude, _currentLocation.longitude);
    } catch (e) {
      // Fallback to Thái Nguyên
      _locationName = "Thái Nguyên";
      await fetchWeather(_currentLocation.latitude, _currentLocation.longitude,
          preserveLocationName: true);
    }
  }

  // Fetch weather data
  Future<void> fetchWeather(double lat, double lon,
      {bool preserveLocationName = false}) async {
    try {
      final data = await _weatherService.getWeatherData(lat, lon);
      _weatherData = data;
      // Update location name from API response unless caller wants to keep its own name
      if (!preserveLocationName) {
        final locationData = data['location'] as Map<String, dynamic>?;
        if (locationData != null) {
          final apiName = locationData['name'] as String?;
          if (apiName != null && apiName.isNotEmpty && apiName != 'Unknown') {
            _locationName = apiName;
          } else if (_locationName == 'Đang tải...') {
            _locationName = 'Thái Nguyên';
          }
        } else if (_locationName == 'Đang tải...') {
          _locationName = 'Thái Nguyên';
        }
      }
      _isLoading = false;
      notifyListeners();
      // Fetch AI analysis in background after weather loads
      _fetchAiAnalysis();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Không thể tải dữ liệu thời tiết: $e';
      notifyListeners();
    }
  }

  void updateLanguage(String languageCode) {
    if (_languageCode != languageCode) {
      _languageCode = languageCode;
      _fetchAiAnalysis();
    }
  }

  Future<void> _fetchAiAnalysis() async {
    if (_weatherData == null) return;
    _isLoadingAnalysis = true;
    _aiAnalysis = null;
    notifyListeners();
    try {
      final current = _weatherData!['current'] as Map<String, dynamic>;
      final daily = _weatherData!['daily'] as Map<String, dynamic>?;
      final maxTemps = (daily?['temperature_2m_max'] as List?)
          ?.map((e) => (e as num).toDouble())
          .toList();
      final minTemps = (daily?['temperature_2m_min'] as List?)
          ?.map((e) => (e as num).toDouble())
          .toList();
      final currentTemp = (current['temperature_2m'] as num).toDouble();
      final tempMax = (maxTemps != null && maxTemps.isNotEmpty)
          ? maxTemps.reduce((a, b) => a > b ? a : b)
          : currentTemp;
      final tempMin = (minTemps != null && minTemps.isNotEmpty)
          ? minTemps.reduce((a, b) => a < b ? a : b)
          : currentTemp;

      _aiAnalysis = await _aiService.analyzeWeather(
        _languageCode,
        location: _locationName,
        temperature: (current['temperature_2m'] as num).toDouble(),
        apparentTemperature:
            (current['apparent_temperature'] as num? ??
                    current['temperature_2m'] as num)
                .toDouble(),
        humidity: (current['relative_humidity_2m'] as int),
        weatherCode: (current['weather_code'] as int),
        windSpeed: (current['wind_speed_10m'] as num).toDouble(),
        precipitation: (current['precipitation'] as num).toDouble(),
        tempMax: tempMax,
        tempMin: tempMin,
        cropType: _selectedFarm?.cropType ?? 'Không xác định',
      );
    } catch (e) {
      _aiAnalysis = {
        'summary': 'Không thể tải phân tích AI: $e',
        'insights': <String>[],
        'recommendations': <String>[],
        'risk_level': 'unknown',
        'risk_reason': '',
      };
    }
    _isLoadingAnalysis = false;
    notifyListeners();
  }

  // Search location
  Future<void> searchLocation(String query) async {
    if (query.isEmpty) return;

    try {
      final results = await _weatherService.searchLocation(query);
      _searchResults = results;
      _showSearchResults = true;
      notifyListeners();
    } catch (e) {
      // Handle search error silently
    }
  }

  // Select location
  void selectLocation(Map<String, dynamic> location) {
    final lat = location['lat'];
    final lon = location['lon'];
    final name = location['name'];

    _currentLocation = LatLng(lat, lon);
    _locationName = name;
    _showSearchResults = false;
    _searchResults = [];
    _isLoading = true;
    notifyListeners();

    fetchWeather(lat, lon);
  }

  // Helper to get weather info
  Map<String, dynamic> getWeatherInfo(int code, String localeCode) {
    return _weatherService.getWeatherInfo(code, localeCode);
  }
}
