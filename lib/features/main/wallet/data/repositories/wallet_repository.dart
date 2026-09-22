import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/main/wallet/data/models/gift_request_model.dart';
import 'package:taskora_provider/features/main/wallet/data/models/gift_response_model.dart';
import 'package:taskora_provider/features/main/wallet/data/models/wallet_balance_response_model.dart';

class WalletRepository {
  const WalletRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<WalletBalanceResponseModel> getBalance() {
    return _apiClient.getWalletBalance();
  }

  Future<GiftResponseModel> sendGift({
    required String firstName,
    required String lastName,
    required String phone,
    required String amount,
    String? message,
  }) {
    return _apiClient.sendGift(
      GiftRequestModel(
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        amount: amount,
        message: message,
      ),
    );
  }
}
