import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_account_state.freezed.dart';

@freezed
class VerifyAccountState with _$VerifyAccountState {
  const factory VerifyAccountState.initial() = _Initial;
  const factory VerifyAccountState.loading() = Loading;
  const factory VerifyAccountState.success({
    required String message,
  }) = Success;
  const factory VerifyAccountState.error({
    required String message,
  }) = Error;
}
