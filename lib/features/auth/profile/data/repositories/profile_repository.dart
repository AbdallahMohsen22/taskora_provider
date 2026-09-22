import 'package:dio/dio.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/features/auth/profile/data/models/update_profile_request_model.dart';
import 'package:taskora_provider/features/auth/profile/data/models/update_profile_response_model.dart';

class ProfileRepository {
  const ProfileRepository(this._dio);

  final Dio _dio;

  Future<UpdateProfileResponseModel> updateProfile(
    UpdateProfileRequestModel request,
  ) async {
    // Create FormData for multipart/form-data request
    final formDataMap = request.toFormData();
    final formData = FormData.fromMap(formDataMap);

    // Add avatar file if provided
    if (request.avatar != null) {
      final file = request.avatar!;
      final fileName = file.path.split('/').last;

      formData.files.add(
        MapEntry(
          'avatar',
          await MultipartFile.fromFile(
            file.path,
            filename: fileName,
          ),
        ),
      );
    }

    // Make the request directly using Dio since we need multipart/form-data
    final response = await _dio.post(
      ApiConstants.updateProfileEndPoint,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
      ),
    );

    return UpdateProfileResponseModel.fromJson(response.data);
  }

  Future<void> deleteAccount() async {
    await _dio.post(
      ApiConstants.deleteAccountEndPoint,
      data: FormData.fromMap({'_method': 'delete'}),
      options: Options(contentType: 'multipart/form-data'),
    );
  }
}



