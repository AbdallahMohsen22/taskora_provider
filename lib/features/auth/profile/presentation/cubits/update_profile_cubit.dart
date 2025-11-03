import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora_provider/core/database/user_cache_service.dart';
import 'package:taskora_provider/core/shared/models/user_model.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/features/auth/profile/data/models/update_profile_request_model.dart';
import 'package:taskora_provider/features/auth/profile/data/repositories/profile_repository.dart';
import 'package:taskora_provider/features/auth/profile/presentation/cubits/update_profile_state.dart';

class UpdateProfileCubit extends Cubit<UpdateProfileState> {
  UpdateProfileCubit(this._repository, this._userCubit)
    : super(const UpdateProfileState.initial());

  static UpdateProfileCubit get(BuildContext context) =>
      BlocProvider.of<UpdateProfileCubit>(context);

  final ProfileRepository _repository;
  final UserCubit _userCubit;

  Future<bool> updateProfile(UpdateProfileRequestModel request) async {
    try {
      emit(const UpdateProfileState.loading());

      final response = await _repository.updateProfile(request);

      if (response.success == true && response.data != null) {
        // Convert UserData to UserModel and save to cache
        final userData = response.data!;
        final userModel = UserModel(
          id: userData.id,
          role: userData.role,
          firstName: userData.firstName,
          lastName: userData.lastName,
          avatar: userData.avatar,
          email: userData.email,
          phone: userData.phone,
          address: userData.address,
          otpExpiresAt: userData.otpExpiresAt,
          isActive: userData.status?.toString(), // UserModel expects String?
          createdAt: userData.createdAt,
          updatedAt: userData.updatedAt,
          fcmDeviceToken: userData.fcmDeviceToken,
          status: userData.status,
          areaId: userData.areaId,
          balance: userData.balance,
          location: userData.location != null
              ? {
                  'lat': userData.location!.lat,
                  'long': userData.location!.long,
                }
              : null,
          whatsappNumber: null, // Not in response
        );

        // Save updated user to cache
        await UserCacheService.saveUser(userModel);

        // Update UserCubit to refresh user data
        await _userCubit.updateUser(userModel);

        emit(
          UpdateProfileState.success(
            message: response.message ?? 'Profile updated successfully',
          ),
        );
        logI('Profile updated successfully');
        return true;
      } else {
        emit(
          UpdateProfileState.error(
            message: response.message ?? 'Failed to update profile',
          ),
        );
        logW('Failed to update profile: ${response.message}');
        return false;
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(UpdateProfileState.error(message: errorMessage));
      logE('Error updating profile: $e');
      return false;
    } catch (e) {
      logE('Error updating profile: $e');
      emit(
        UpdateProfileState.error(
          message: 'An error occurred while updating profile',
        ),
      );
      return false;
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data['errors'] is Map<String, dynamic>) {
        final errorsMap = data['errors'] as Map<String, dynamic>;
        final allErrors = errorsMap.values
            .expand((v) => v is List ? v : [v])
            .map((e) => e.toString())
            .toList();
        if (allErrors.isNotEmpty) return allErrors.join('\n');
      }
      if (data['message'] != null) {
        return data['message'].toString();
      }
    }
    if (data is String) return data;
    return 'An error occurred. Please try again.';
  }
}
