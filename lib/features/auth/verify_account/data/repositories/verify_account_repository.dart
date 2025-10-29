import 'package:injectable/injectable.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/verify_account_request_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/verify_account_response_model.dart';

@injectable
class VerifyAccountRepository {
  const VerifyAccountRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<VerifyAccountResponseModel> verify(
    VerifyAccountRequestModel requestModel,
  ) {
    return _apiClient.verifyAccount(requestModel);
  }
}
