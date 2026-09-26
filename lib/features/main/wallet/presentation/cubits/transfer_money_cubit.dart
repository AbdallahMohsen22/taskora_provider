import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/main/wallet/data/models/transfer_money_response_model.dart';
import 'package:taskora_provider/features/main/wallet/data/repositories/wallet_repository.dart';

part 'transfer_money_state.dart';

/// Submits a withdrawal/transfer request from the technician's wallet
/// balance to a bank account number. This does not send money directly -
/// the request lands with an admin in the control panel, who is the one
/// that sends it to the bank.
class TransferMoneyCubit extends Cubit<TransferMoneyState> {
  TransferMoneyCubit(this._repository) : super(const TransferMoneyInitial());

  final WalletRepository _repository;

  Future<bool> transferMoney({
    required String accountNumber,
    required num amount,
    String? notes,
  }) async {
    emit(const TransferMoneyLoading());
    try {
      final response = await _repository.transferMoney(
        accountNumber: accountNumber,
        amount: amount,
        notes: notes,
      );

      if (response.success == true && response.data != null) {
        emit(TransferMoneySuccess(response.message, response.data!));
        return true;
      } else {
        emit(
          TransferMoneyError(response.message ?? 'Failed to transfer money'),
        );
        return false;
      }
    } catch (e) {
      logE('Error transferring money: $e');
      emit(TransferMoneyError(e.toString()));
      return false;
    }
  }
}
