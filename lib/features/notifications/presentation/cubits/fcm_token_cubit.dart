import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/notifications/data/repositories/fcm_token_repository.dart';

part 'fcm_token_state.dart';

@injectable
class FcmTokenCubit extends Cubit<FcmTokenState> {
  FcmTokenCubit(this._repository) : super(const FcmTokenState.idle());

  final FcmTokenRepository _repository;
  StreamSubscription<String>? _refreshSub;

  Future<void> start({required int userId}) async {
    emit(const FcmTokenState.loading());
    try {
      final token = await FirebaseMessaging.instance.getToken();
      logD('[FCM] fetched token: $token');
      if (token != null && token.isNotEmpty) {
        await _repository.updateFcmToken(token: token);
        logD('[FCM] update response: success for userId=$userId');
      }

      _refreshSub?.cancel();
      _refreshSub = FirebaseMessaging.instance.onTokenRefresh.listen(
        (newToken) async {
          logD('[FCM] token refreshed: $newToken');
          try {
            if (newToken.isNotEmpty) {
              await _repository.updateFcmToken(token: newToken);
              logD(
                '[FCM] update response (refresh): success for userId=$userId',
              );
            }
          } catch (e) {
            logD('[FCM] update error (refresh): $e');
          }
        },
        onError: (e) => logD('[FCM] onTokenRefresh stream error: $e'),
      );

      emit(const FcmTokenState.ready());
    } catch (e) {
      logD('[FCM] start error: $e');
      emit(FcmTokenState.error(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _refreshSub?.cancel();
    return super.close();
  }
}
