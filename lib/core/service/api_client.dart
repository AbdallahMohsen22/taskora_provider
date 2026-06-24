import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taskora_provider/core/constants/api_constants.dart';
import 'package:taskora_provider/features/auth/login/data/model/login_request_model.dart';
import 'package:taskora_provider/features/auth/login/data/model/login_response_model.dart';
import 'package:taskora_provider/features/auth/profile/data/models/update_profile_request_model.dart';
import 'package:taskora_provider/features/auth/profile/data/models/update_profile_response_model.dart';
import 'package:taskora_provider/features/auth/register/data/models/register_request_model.dart';
import 'package:taskora_provider/features/auth/register/data/models/register_response_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/resend_otp_request_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/resend_otp_response_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/verify_account_request_model.dart';
import 'package:taskora_provider/features/auth/verify_account/data/models/verify_account_response_model.dart';
import 'package:taskora_provider/features/location/data/models/location_updated_request_body.dart';
import 'package:taskora_provider/features/location/data/models/location_updated_response_model.dart';
import 'package:taskora_provider/features/main/home/data/statistics_response_model.dart';
import 'package:taskora_provider/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora_provider/features/main/orders/data/models/schedule_order_response_model.dart';
import 'package:taskora_provider/features/notifications/data/models/update_fcm_token_request_model.dart';
import 'package:taskora_provider/features/notifications/data/models/update_fcm_token_response_model.dart';
import 'package:taskora_provider/features/order_details/data/models/change_status_response_model.dart';
import 'package:taskora_provider/features/order_details/data/models/order_details_response_model.dart';
import 'package:taskora_provider/features/order_details/data/models/set_price_request_model.dart';
import 'package:taskora_provider/features/order_details/data/models/set_price_response_model.dart';
import 'package:taskora_provider/features/pages/data/models/about_response_model.dart';
import 'package:taskora_provider/features/pages/data/models/contact_us_response_model.dart';
import 'package:taskora_provider/features/pages/data/models/faq_response_model.dart';
import 'package:taskora_provider/features/pages/data/models/privacy_policy_response_model.dart';
import 'package:taskora_provider/features/sliders/data/models/sliders_response_model.dart';

import 'package:taskora_provider/features/auth/change_password/data/models/change_password_request_model.dart';
import 'package:taskora_provider/features/auth/change_password/data/models/change_password_response_model.dart';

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

  @POST(ApiConstants.updateProfileEndPoint)
  Future<UpdateProfileResponseModel> updateProfile(
    @Body() UpdateProfileRequestModel updateProfileRequestModel,
  );

  @PATCH(ApiConstants.updateFcmTokenEndPoint)
  Future<UpdateFcmTokenResponseModel> updateFcmToken(
    @Body() UpdateFcmTokenRequestModel body,
  );

  @PATCH(ApiConstants.changePasswordEndPoint)
  Future<ChangePasswordResponseModel> changePassword(
    @Body() ChangePasswordRequestModel changePasswordRequestModel,
  );

  /// Location
  @PATCH(ApiConstants.updateLocationEndPoint)
  Future<LocationUpdatedResponseModel> updateLocation(
    @Body() LocationUpdatedRequestBody locationUpdatedRequestBody,
  );

  /// Pages
  @GET(ApiConstants.aboutEndPoint)
  Future<AboutResponseModel> getAboutApp();

  @GET(ApiConstants.privacyPolicyEndPoint)
  Future<PrivacyPolicyResponseModel> getPrivacyPolicy();

  @GET(ApiConstants.faqsEndPoint)
  Future<FaqResponseModel> getFaqsQuestionAndAnswers();

  @GET(ApiConstants.contactUsEndPoint)
  Future<ContactUsResponseModel> getContactUs();

  /// Statistics
  @GET(ApiConstants.statisticsEndPoint)
  Future<StatisticsResponseModel> getStatistics();

  @GET(ApiConstants.slidersEndPoint)
  Future<SlidersResponseModel> getSliders();

  @GET(ApiConstants.getAllOrdersEndPoint)
  Future<GetAllOrdersResponseModel> getAllOrders(
    @Query("page") int? page,
  );

  /// Orders - Schedule
  @POST(ApiConstants.scheduleOrderEndPoint)
  Future<ScheduleOrderResponseModel> scheduleOrder(
    @Body() Map<String, dynamic> dates,
  );

  @GET(ApiConstants.orderDetailsEndPoint)
  Future<OrderDetailsResponseModel> orderDetails(
    @Path("orderId") int orderId,
  );

  @POST(ApiConstants.setPriceEndPoint)
  Future<SetPriceResponseModel> setPrice(
    @Path("orderId") int orderId,
    @Body() SetPriceRequestModel setPriceRequestModel,
  );

  @PATCH(ApiConstants.changeStatusEndPoint)           /// orderStatus >>> (pending, accepted, cancelled, completed, technician_inspected, price_set)
  Future<ChangeStatusResponseModel> changeStatus(
      @Path("orderId") int orderId,
      @Path("orderStatus") String orderStatus,
  );
}
