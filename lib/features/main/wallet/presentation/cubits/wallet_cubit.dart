import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/main/wallet/data/repositories/wallet_repository.dart';

part 'wallet_state.dart';

/// A single shared instance (registered as a DI singleton, see
/// `unread_notifications_cubit.dart` for the same pattern) so the balance
/// stays consistent everywhere it's shown - the app bar chip on every
/// screen and the wallet tab itself - regardless of where in the widget
/// tree it's accessed from. Pushed routes (e.g. the send-money screen) are
/// siblings of the tab shell in the Navigator's route stack, not
/// descendants of it, so they can't reach a cubit provided via
/// `BlocProvider` there - `di<WalletCubit>()` works from anywhere.
class WalletCubit extends Cubit<WalletState> {
  WalletCubit(this._repository) : super(const WalletInitial()) {
    getBalance();
  }

  final WalletRepository _repository;

  Future<void> getBalance() async {
    emit(const WalletLoading());
    try {
      final response = await _repository.getBalance();
      emit(
        WalletSuccess(
          response.data?.balanceText ?? '0.00',
          heldBalance: response.data?.heldBalanceText,
        ),
      );
    } catch (e) {
      logE('Error loading wallet balance: $e');
      emit(WalletError(e.toString()));
    }
  }
}
