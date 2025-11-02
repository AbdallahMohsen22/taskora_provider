import 'package:injectable/injectable.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/sliders/data/models/sliders_response_model.dart';

@injectable
class SlidersRepository {
  const SlidersRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<SlidersResponseModel> getSliders() {
    return _apiClient.getSliders();
  }
}
