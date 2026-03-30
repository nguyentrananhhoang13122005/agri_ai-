// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:dio/dio.dart';
import 'api_service.dart';
import 'auth_service.dart';

class AiService {
  static final AiService _instance = AiService._internal();
  factory AiService() => _instance;
  AiService._internal();

  final ApiService _apiService = ApiService();

  Future<Options> _authOptions() async {
    final token = await AuthService().getToken();
    return Options(headers: {'Authorization': 'Bearer $token'});
  }

  /// Send a chat message to the AI assistant.
  /// Optionally include [context] with farm data for personalised advice.
  Future<String> chat(String message, String languageCode, {Map<String, dynamic>? context}) async {
    try {
      final response = await _apiService.client.post(
        '/ai/chat',
        data: {
          'message': message,
          'language': languageCode,
          if (context != null) 'context': context,
        },
        options: await _authOptions(),
      );
      return response.data['response'] as String;
    } on DioException catch (e) {
      throw Exception(
          e.response?.data?['detail'] ?? 'Không thể kết nối với AI');
    }
  }

  /// Generate farm insights from current farm data.
  Future<Map<String, dynamic>> generateInsights(
    String languageCode, {
    Map<String, dynamic>? weather,
    Map<String, dynamic>? soil,
    String? disease,
    String? location,
    String? crop,
    double? ndvi,
  }) async {
    try {
      final response = await _apiService.client.post(
        '/ai/insights',
        data: {
          'language': languageCode,
          if (weather != null) 'weather': weather,
          if (soil != null) 'soil': soil,
          if (disease != null) 'disease': disease,
          if (location != null) 'location': location,
          if (crop != null) 'crop': crop,
          if (ndvi != null) 'ndvi': ndvi,
        },
        options: await _authOptions(),
      );
      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      throw Exception(
          e.response?.data?['detail'] ?? 'Không thể tạo phân tích AI');
    }
  }

  /// Analyse weather data and return agricultural advice from AI.
  Future<Map<String, dynamic>> analyzeWeather(
    String languageCode, {
    required String location,
    required double temperature,
    required double apparentTemperature,
    required int humidity,
    required int weatherCode,
    required double windSpeed,
    required double precipitation,
    required double tempMax,
    required double tempMin,
    String cropType = 'Không xác định',
  }) async {
    try {
      final response = await _apiService.client.post(
        '/weather/analysis',
        data: {
          'language': languageCode,
          'location': location,
          'temperature': temperature,
          'apparent_temperature': apparentTemperature,
          'humidity': humidity,
          'weather_code': weatherCode,
          'wind_speed': windSpeed,
          'precipitation': precipitation,
          'temp_max': tempMax,
          'temp_min': tempMin,
          'crop_type': cropType,
        },
        options: await _authOptions(),
      );
      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      throw Exception(
          e.response?.data?['detail'] ?? 'Không thể tạo phân tích AI');
    }
  }
}
