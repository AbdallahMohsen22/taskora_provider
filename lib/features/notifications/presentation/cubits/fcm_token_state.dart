part of 'fcm_token_cubit.dart';

class FcmTokenState {
  const FcmTokenState._(this.status, [this.message]);

  const FcmTokenState.idle() : this._('idle');
  const FcmTokenState.loading() : this._('loading');
  const FcmTokenState.ready() : this._('ready');
  const FcmTokenState.error(this.message) : status = 'error';

  final String status;
  final String? message;
}
