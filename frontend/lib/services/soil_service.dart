import '../models/api_models.dart';
import 'api_service.dart';
import 'mock_data_service.dart';

class SoilService {
  final ApiService _apiService = ApiService();

  Future<List<SoilAnalysisModel>> getSoilData() async {
    try {
      final response = await _apiService.client.get('/soil/soil-data');
      final entities = response.data['entities'] as List<dynamic>? ?? [];
      if (entities.isEmpty) return MockDataService.getMockSoilData();
      return entities
          .map((e) =>
              SoilAnalysisModel.fromNgsiEntity(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return MockDataService.getMockSoilData();
    }
  }
}

