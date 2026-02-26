// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:dio/dio.dart';
import '../models/api_models.dart';
import 'api_service.dart';
import 'auth_service.dart';
import 'mock_data_service.dart';

class CommodityPriceService {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  Future<CommodityPriceListResponse> getCommodityPrices({
    String? category,
    String? startDate,
    String? endDate,
    int? limit,
  }) async {
    try {
      final token = await _authService.getToken();
      final response = await _apiService.client.get(
        '/commodity-prices/',
        queryParameters: {
          if (category != null) 'category': category,
          if (startDate != null) 'start_date': startDate,
          if (endDate != null) 'end_date': endDate,
          if (limit != null) 'limit': limit,
        },
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      final result = CommodityPriceListResponse.fromJson(response.data);
      // Fallback to mock if API returns empty list
      return result.commodities.isEmpty
          ? MockDataService.getMockCommodityPrices(category: category)
          : result;
    } catch (_) {
      return MockDataService.getMockCommodityPrices(category: category);
    }
  }

  Future<CommodityPriceDetailResponse> getCommodityPriceDetail(
      String commodityId) async {
    try {
      final token = await _authService.getToken();
      final response = await _apiService.client.get(
        '/commodity-prices/$commodityId',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      return CommodityPriceDetailResponse.fromJson(response.data);
    } catch (_) {
      return MockDataService.getMockCommodityDetail(commodityId);
    }
  }

  Future<List<String>> getCategories() async {
    try {
      final token = await _authService.getToken();
      final response = await _apiService.client.get(
        '/commodity-prices/categories/list',
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      final cats = List<String>.from(response.data['categories']);
      return cats.isEmpty ? MockDataService.getMockCommodityCategories() : cats;
    } catch (_) {
      return MockDataService.getMockCommodityCategories();
    }
  }
}
