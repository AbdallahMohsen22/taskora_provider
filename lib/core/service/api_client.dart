import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/features/auth/login/data/model/login_request_model.dart';
import 'package:taskora_provider/features/auth/login/data/model/login_response_model.dart';
import 'package:taskora_provider/features/auth/register/data/models/register_request_model.dart';
import 'package:taskora_provider/features/auth/register/data/models/register_response_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/resend_otp_request_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/resend_otp_response_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/verify_account_request_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/verify_account_response_model.dart';
import 'package:taskora_provider/features/location/data/models/location_updated_request_body.dart';
import 'package:taskora_provider/features/location/data/models/location_updated_response_model.dart';
import 'package:taskora_provider/features/notifications/data/models/update_fcm_token_request_model.dart';
import 'package:taskora_provider/features/notifications/data/models/update_fcm_token_response_model.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  /// Auth
  @POST(ApiConstants.registerEndPoint)
  Future<RegisterResponseModel> register(
      @Body() RegisterRequestModel registerRequestModel,
      );

  @POST(ApiConstants.loginEndPoint)
  Future<LoginResponseModel> login(
      @Body() LoginRequestModel loginRequestModel,
      );

  @POST(ApiConstants.resendCodeEndPoint)
  Future<ResendOtpResponseModel> resendOtp(
      @Body() ResendOtpRequestModel resendOtpRequestModel,
      );

  @POST(ApiConstants.verifyAccountEndPoint)
  Future<VerifyAccountResponseModel> verifyAccount(
      @Body() VerifyAccountRequestModel verifyAccountRequestModel,
      );

  @PATCH(ApiConstants.updateFcmTokenEndPoint)
  Future<UpdateFcmTokenResponseModel> updateFcmToken(
      @Body() UpdateFcmTokenRequestModel body,
      );

  /// Location
  @PATCH(ApiConstants.updateLocationEndPoint)
  Future<LocationUpdatedResponseModel> updateLocation(
      @Body() LocationUpdatedRequestBody locationUpdatedRequestBody,
      );
}
