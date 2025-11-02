import 'package:injectable/injectable.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/main/home/data/statistics_response_model.dart';

@injectable
class StatisticsRepository {
  const StatisticsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<StatisticsResponseModel> getStatistics() {
    return _apiClient.getStatistics();
  }
}
