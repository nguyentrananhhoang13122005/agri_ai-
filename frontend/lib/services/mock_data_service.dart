// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

/// Centralized mock data service.
/// Used as fallback when API calls fail or data is unavailable.
library mock_data_service;

import 'package:latlong2/latlong.dart';
import '../models/api_models.dart';

class MockDataService {
  MockDataService._();

  // ---------------------------------------------------------------------------
  // Farms
  // ---------------------------------------------------------------------------

  static List<FarmAreaResponseDTO> getMockFarms() {
    return [
      FarmAreaResponseDTO(
        id: 1,
        userId: 1,
        name: 'Cánh đồng lúa Hà Nội',
        description: 'Ruộng lúa vụ Đông Xuân tại Hà Nội',
        coordinates: [
          const LatLng(21.027763, 105.834160),
          const LatLng(21.029000, 105.836000),
          const LatLng(21.028500, 105.838000),
          const LatLng(21.027000, 105.836500),
          const LatLng(21.027763, 105.834160),
        ],
        areaSize: 2.5,
        cropType: 'Lúa',
      ),
      FarmAreaResponseDTO(
        id: 2,
        userId: 1,
        name: 'Vườn cà phê Đắk Lắk',
        description: 'Vườn cà phê Robusta tại Đắk Lắk',
        coordinates: [
          const LatLng(12.665172, 108.037738),
          const LatLng(12.667000, 108.040000),
          const LatLng(12.666000, 108.042000),
          const LatLng(12.664000, 108.040500),
          const LatLng(12.665172, 108.037738),
        ],
        areaSize: 5.0,
        cropType: 'Cà phê',
      ),
      FarmAreaResponseDTO(
        id: 3,
        userId: 1,
        name: 'Vườn thanh long Bình Thuận',
        description: 'Vườn thanh long ruột đỏ tại Bình Thuận',
        coordinates: [
          const LatLng(11.099710, 108.089860),
          const LatLng(11.101000, 108.092000),
          const LatLng(11.100000, 108.094000),
          const LatLng(11.098500, 108.092000),
          const LatLng(11.099710, 108.089860),
        ],
        areaSize: 3.2,
        cropType: 'Thanh long',
      ),
    ];
  }

  // ---------------------------------------------------------------------------
  // Commodity Prices
  // ---------------------------------------------------------------------------

  static List<String> getMockCommodityCategories() {
    return ['Lương thực', 'Cây công nghiệp', 'Rau củ quả', 'Thủy sản'];
  }

  static CommodityPriceListResponse getMockCommodityPrices({
    String? category,
  }) {
    final now = DateTime.now();

    List<PricePoint> genPrices(double base, int days) {
      return List.generate(days, (i) {
        final date = now.subtract(Duration(days: days - i));
        final variation = (i % 3 == 0 ? 1.02 : (i % 3 == 1 ? 0.99 : 1.01));
        return PricePoint(
          date: '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
          price: double.parse((base * variation).toStringAsFixed(0)),
        );
      });
    }

    final allCommodities = [
      CommodityPriceDTO(
        id: 'lua-gao-viet-nam',
        name: 'Lúa gạo',
        nameEn: 'Rice',
        unit: 'VNĐ/kg',
        category: 'Lương thực',
        prices: genPrices(7500, 30),
        currentPrice: 7500,
        priceChange24h: 50,
        priceChangePercent24h: 0.67,
        minPrice: 7200,
        maxPrice: 7800,
      ),
      CommodityPriceDTO(
        id: 'ca-phe-robusta',
        name: 'Cà phê Robusta',
        nameEn: 'Robusta Coffee',
        unit: 'VNĐ/kg',
        category: 'Cây công nghiệp',
        prices: genPrices(68000, 30),
        currentPrice: 68000,
        priceChange24h: -500,
        priceChangePercent24h: -0.73,
        minPrice: 60000,
        maxPrice: 72000,
      ),
      CommodityPriceDTO(
        id: 'tieu-den',
        name: 'Tiêu đen',
        nameEn: 'Black Pepper',
        unit: 'VNĐ/kg',
        category: 'Cây công nghiệp',
        prices: genPrices(145000, 30),
        currentPrice: 145000,
        priceChange24h: 1000,
        priceChangePercent24h: 0.69,
        minPrice: 138000,
        maxPrice: 150000,
      ),
      CommodityPriceDTO(
        id: 'thanh-long',
        name: 'Thanh long ruột đỏ',
        nameEn: 'Red Dragon Fruit',
        unit: 'VNĐ/kg',
        category: 'Rau củ quả',
        prices: genPrices(28000, 30),
        currentPrice: 28000,
        priceChange24h: -200,
        priceChangePercent24h: -0.71,
        minPrice: 22000,
        maxPrice: 35000,
      ),
      CommodityPriceDTO(
        id: 'tom-the-chan-trang',
        name: 'Tôm thẻ chân trắng',
        nameEn: 'White Leg Shrimp',
        unit: 'VNĐ/kg',
        category: 'Thủy sản',
        prices: genPrices(115000, 30),
        currentPrice: 115000,
        priceChange24h: 2000,
        priceChangePercent24h: 1.77,
        minPrice: 108000,
        maxPrice: 125000,
      ),
      CommodityPriceDTO(
        id: 'ngo-hat',
        name: 'Ngô hạt',
        nameEn: 'Corn',
        unit: 'VNĐ/kg',
        category: 'Lương thực',
        prices: genPrices(6200, 30),
        currentPrice: 6200,
        priceChange24h: 100,
        priceChangePercent24h: 1.64,
        minPrice: 5800,
        maxPrice: 6500,
      ),
    ];

    final filtered = category != null
        ? allCommodities.where((c) => c.category == category).toList()
        : allCommodities;

    return CommodityPriceListResponse(
      commodities: filtered,
      total: filtered.length,
      lastUpdated: now.toIso8601String(),
    );
  }

  static CommodityPriceDetailResponse getMockCommodityDetail(String id) {
    final list = getMockCommodityPrices();
    final commodity = list.commodities.firstWhere(
      (c) => c.id == id,
      orElse: () => list.commodities.first,
    );

    final chartData = commodity.prices
        .map((p) => ChartDataPoint(
              date: p.date,
              price: p.price,
              open: p.price * 0.99,
              high: p.price * 1.02,
              low: p.price * 0.98,
              close: p.price,
            ))
        .toList();

    return CommodityPriceDetailResponse(
      commodity: commodity,
      chartData: chartData,
      priceHistory: commodity.prices,
    );
  }

  // ---------------------------------------------------------------------------
  // Soil
  // ---------------------------------------------------------------------------

  static List<SoilAnalysisModel> getMockSoilData() {
    return [
      SoilAnalysisModel(
        provinceName: 'Hà Nội',
        pH: 6.2,
        nitrogen: 0.18,
        phosphorus: 42.0,
        potassium: 180.0,
        organicMatter: 3.5,
        moisture: 28.0,
        soilType: 'Đất phù sa',
        recommendedCrops: ['Lúa', 'Ngô', 'Rau cải'],
        coordinate: const LatLng(21.0285, 105.8542),
      ),
      SoilAnalysisModel(
        provinceName: 'Đắk Lắk',
        pH: 5.8,
        nitrogen: 0.22,
        phosphorus: 38.0,
        potassium: 220.0,
        organicMatter: 4.8,
        moisture: 32.0,
        soilType: 'Đất đỏ bazan',
        recommendedCrops: ['Cà phê', 'Cao su', 'Tiêu'],
        coordinate: const LatLng(12.6654, 108.0378),
      ),
      SoilAnalysisModel(
        provinceName: 'Bình Thuận',
        pH: 6.5,
        nitrogen: 0.14,
        phosphorus: 35.0,
        potassium: 160.0,
        organicMatter: 2.8,
        moisture: 22.0,
        soilType: 'Đất xám bạc màu',
        recommendedCrops: ['Thanh long', 'Nho', 'Điều'],
        coordinate: const LatLng(11.0997, 108.0899),
      ),
      SoilAnalysisModel(
        provinceName: 'An Giang',
        pH: 6.0,
        nitrogen: 0.20,
        phosphorus: 45.0,
        potassium: 195.0,
        organicMatter: 3.8,
        moisture: 35.0,
        soilType: 'Đất phèn',
        recommendedCrops: ['Lúa', 'Cá tra', 'Rau muống'],
        coordinate: const LatLng(10.3862, 105.4356),
      ),
      SoilAnalysisModel(
        provinceName: 'Lâm Đồng',
        pH: 5.5,
        nitrogen: 0.25,
        phosphorus: 50.0,
        potassium: 240.0,
        organicMatter: 5.2,
        moisture: 38.0,
        soilType: 'Đất đỏ vàng',
        recommendedCrops: ['Cà phê Arabica', 'Dâu tây', 'Atisô'],
        coordinate: const LatLng(11.9404, 108.4583),
      ),
    ];
  }

  // ---------------------------------------------------------------------------
  // Pest forecast
  // ---------------------------------------------------------------------------

  static PestRiskForecastResponseDTO getMockPestForecast({
    double lat = 21.0285,
    double lon = 105.8542,
  }) {
    return PestRiskForecastResponseDTO(
      location: {'latitude': lat, 'longitude': lon, 'radius_km': 10},
      pestSummary: {
        'Rầy nâu': PestSummaryDTO(
          pestName: 'Rầy nâu',
          vietnameseName: 'Rầy nâu hại lúa',
          speciesKey: 1234567,
          yearlyOccurrences: {
            '2021': 12,
            '2022': 18,
            '2023': 15,
            '2024': 22,
            '2025': 9
          },
          totalOccurrences: 76,
          mostRecentYear: 2025,
        ),
        'Sâu cuốn lá': PestSummaryDTO(
          pestName: 'Sâu cuốn lá',
          vietnameseName: 'Sâu cuốn lá nhỏ hại lúa',
          speciesKey: 2345678,
          yearlyOccurrences: {
            '2021': 8,
            '2022': 11,
            '2023': 14,
            '2024': 10,
            '2025': 5
          },
          totalOccurrences: 48,
          mostRecentYear: 2025,
        ),
        'Bệnh đạo ôn': PestSummaryDTO(
          pestName: 'Bệnh đạo ôn',
          vietnameseName: 'Nấm đạo ôn hại lúa',
          speciesKey: 3456789,
          yearlyOccurrences: {
            '2021': 20,
            '2022': 16,
            '2023': 19,
            '2024': 25,
            '2025': 14
          },
          totalOccurrences: 94,
          mostRecentYear: 2025,
        ),
      },
      warnings: [
        PestWarningDTO(
          pestName: 'Bệnh đạo ôn',
          vietnameseName: 'Nấm đạo ôn hại lúa',
          riskLevel: 'HIGH',
          message:
              'Nguy cơ cao: Đã phát hiện 94 lần trong 5 năm qua. Gần đây nhất: 2025.',
          lastSeenYear: 2025,
          occurrenceCount: 94,
        ),
        PestWarningDTO(
          pestName: 'Rầy nâu',
          vietnameseName: 'Rầy nâu hại lúa',
          riskLevel: 'MEDIUM',
          message:
              'Nguy cơ trung bình: Đã ghi nhận 76 lần. Theo dõi mật độ ruộng.',
          lastSeenYear: 2025,
          occurrenceCount: 76,
        ),
      ],
      checkedPests: ['Rầy nâu', 'Sâu cuốn lá', 'Bệnh đạo ôn'],
      totalOccurrences: 218,
    );
  }

  // ---------------------------------------------------------------------------
  // NDVI (satellite)
  // ---------------------------------------------------------------------------

  static NDVIResponse getMockNdviResponse() {
    final now = DateTime.now();
    final chartData = List.generate(10, (i) {
      final date = now.subtract(Duration(days: (9 - i) * 16));
      return <String, dynamic>{
        'date':
            '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
        'value': 0.35 + i * 0.025,
      };
    });

    return NDVIResponse(
      status: 'mock',
      ndviGeotiff: '',
      imageBase64: '',
      meanNdvi: 0.58,
      minNdvi: 0.12,
      maxNdvi: 0.82,
      acquisitionDate:
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}',
      chartData: chartData,
    );
  }

  // ---------------------------------------------------------------------------
  // Soil Moisture (satellite)
  // ---------------------------------------------------------------------------

  static SoilMoistureQueryResponse getMockSoilMoistureResponse() {
    final now = DateTime.now();
    final chartData = List.generate(10, (i) {
      final date = now.subtract(Duration(days: (9 - i) * 16));
      return <String, dynamic>{
        'date':
            '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}',
        'mean_value': 0.28 + i * 0.008,
      };
    });

    return SoilMoistureQueryResponse(
      status: 'mock',
      meanValue: 0.35,
      minValue: 0.20,
      maxValue: 0.52,
      acquisitionDate:
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}',
      chartData: chartData,
    );
  }

  // ---------------------------------------------------------------------------
  // Disease prediction (demo result when server is unreachable)
  // ---------------------------------------------------------------------------

  static DiseasePredictionDTO getMockDiseaseResult() {
    return DiseasePredictionDTO(
      className: 'Bệnh đạo ôn lúa (Rice Blast)',
      confidence: 0.87,
      description:
          'Nấm Magnaporthe oryzae gây hại trên lá và cổ bông lúa. '
          'Phổ biến vào mùa mưa ẩm, nhiệt độ 20–28°C.',
      symptoms: [
        'Vết bệnh hình thoi, màu nâu xám',
        'Viền nâu đậm, giữa vàng nhạt',
        'Lá bị cháy từ ngọn xuống',
        'Cổ bông thối, bông lép',
      ],
      treatment: [
        'Phun Tricyclazole 75WP hoặc Isoprothiolane 40EC',
        'Phun vào lúc chiều mát, 2 lần cách nhau 7 ngày',
        'Giảm liều đạm, tăng kali để tăng sức đề kháng',
      ],
      prevention: [
        'Dùng giống kháng bệnh',
        'Không gieo quá dày, thông thoáng vườn',
        'Xử lý hạt giống trước khi gieo',
        'Theo dõi đồng ruộng sau mưa',
      ],
      severity: 'medium',
    );
  }
}
