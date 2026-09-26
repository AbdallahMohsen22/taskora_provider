part of 'transfer_money_cubit.dart';

sealed class TransferMoneyState {
  const TransferMoneyState();
}

class TransferMoneyInitial extends TransferMoneyState {
  const TransferMoneyInitial();
}

class TransferMoneyLoading extends TransferMoneyState {
  const TransferMoneyLoading();
}

class TransferMoneySuccess extends TransferMoneyState {
  const TransferMoneySuccess(this.message, this.data);

  final String? message;
  final TransferMoneyData data;
}

class TransferMoneyError extends TransferMoneyState {
  const TransferMoneyError(this.message);

  final String message;
}
