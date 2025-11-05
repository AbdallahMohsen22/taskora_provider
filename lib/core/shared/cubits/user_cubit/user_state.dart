import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora_provider/core/shared/models/user_model.dart';

part 'user_state.freezed.dart';

@freezed
class UserState with _$UserState {
  const factory UserState.initial() = _Initial;
  const factory UserState.loading() = _Loading;
  const factory UserState.loaded({
    required UserModel user,
  }) = _Loaded;
  const factory UserState.error({
    required String message,
  }) = _Error;
}


