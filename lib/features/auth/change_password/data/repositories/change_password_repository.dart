import 'package:injectable/injectable.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/auth/change_password/data/models/change_password_request_model.dart';
import 'package:taskora_provider/features/auth/change_password/data/models/change_password_response_model.dart';

@injectable
class ChangePasswordRepository {
  const ChangePasswordRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<ChangePasswordResponseModel> changePassword(ChangePasswordRequestModel requestModel) {
    return _apiClient.changePassword(requestModel);
  }
}
