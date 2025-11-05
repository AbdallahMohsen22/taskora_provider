import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/database/user_cache_service.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora_provider/core/shared/models/user_model.dart';
import 'package:taskora_provider/core/utils/logger.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(const UserState.initial()) {
    loadUser();
  }

  static UserCubit get(context) => BlocProvider.of<UserCubit>(context);

  Future<void> loadUser() async {
    try {
      emit(const UserState.loading());
      final user = await UserCacheService.getUser();

      if (user != null) {
        emit(UserState.loaded(user: user));
        logI('User loaded successfully: ${user.firstName} ${user.lastName}');
      } else {
        emit(const UserState.error(message: 'No user found'));
        logW('No user found in cache');
      }
    } catch (e) {
      logE('Error loading user: $e');
      emit(UserState.error(message: 'Failed to load user'));
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      await UserCacheService.saveUser(user);
      emit(UserState.loaded(user: user));
      logI('User updated successfully');
    } catch (e) {
      logE('Error updating user: $e');
      emit(UserState.error(message: 'Failed to update user'));
    }
  }

  Future<void> clearUser() async {
    try {
      await UserCacheService.deleteUser();
      emit(const UserState.initial());
      logI('User cleared successfully');
    } catch (e) {
      logE('Error clearing user: $e');
    }
  }
}


