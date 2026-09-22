import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/main/wallet/data/repositories/wallet_repository.dart';

part 'gift_state.dart';

class GiftCubit extends Cubit<GiftState> {
  GiftCubit(this._repository) : super(const GiftInitial());

  final WalletRepository _repository;

  Future<bool> sendGift({
    required String firstName,
    required String lastName,
    required String phone,
    required String amount,
    String? message,
  }) async {
    emit(const GiftLoading());
    try {
      final response = await _repository.sendGift(
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        amount: amount,
        message: message,
      );

      if (response.success == true) {
        emit(GiftSuccess(response.message));
        return true;
      } else {
        emit(GiftError(response.message ?? 'Failed to send gift'));
        return false;
      }
    } catch (e) {
      logE('Error sending gift: $e');
      emit(GiftError(e.toString()));
      return false;
    }
  }
}
