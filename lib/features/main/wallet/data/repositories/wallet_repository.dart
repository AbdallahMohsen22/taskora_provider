import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/main/wallet/data/models/transfer_money_request_model.dart';
import 'package:taskora_provider/features/main/wallet/data/models/transfer_money_response_model.dart';
import 'package:taskora_provider/features/main/wallet/data/models/wallet_balance_response_model.dart';

class WalletRepository {
  const WalletRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<WalletBalanceResponseModel> getBalance() {
    return _apiClient.getWalletBalance();
  }

  Future<TransferMoneyResponseModel> transferMoney({
    required String accountNumber,
    required num amount,
    String? notes,
  }) {
    return _apiClient.transferMoney(
      TransferMoneyRequestModel(
        accountNumber: accountNumber,
        amount: amount,
        notes: notes,
      ),
    );
  }
}
