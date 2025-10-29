import 'package:injectable/injectable.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/auth/login/data/model/login_request_model.dart';
import 'package:taskora_provider/features/auth/login/data/model/login_response_model.dart';

@injectable
class LoginRepository {
  const LoginRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<LoginResponseModel> login(LoginRequestModel requestModel) {
    return _apiClient.login(requestModel);
  }
}
