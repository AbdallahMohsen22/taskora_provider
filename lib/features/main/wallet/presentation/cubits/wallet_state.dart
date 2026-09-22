part of 'wallet_cubit.dart';

sealed class WalletState {
  const WalletState();
}

class WalletInitial extends WalletState {
  const WalletInitial();
}

class WalletLoading extends WalletState {
  const WalletLoading();
}

class WalletSuccess extends WalletState {
  const WalletSuccess(this.balance, {this.heldBalance});

  final String balance;
  final String? heldBalance;
}

class WalletError extends WalletState {
  const WalletError(this.message);

  final String message;
}
