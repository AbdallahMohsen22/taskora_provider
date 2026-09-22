part of 'gift_cubit.dart';

sealed class GiftState {
  const GiftState();
}

class GiftInitial extends GiftState {
  const GiftInitial();
}

class GiftLoading extends GiftState {
  const GiftLoading();
}

class GiftSuccess extends GiftState {
  const GiftSuccess(this.message);

  final String? message;
}

class GiftError extends GiftState {
  const GiftError(this.message);

  final String message;
}
