class ApiConstants {
  ApiConstants._();

  // Token consts
  static const String accessTokenKey = "accessToken";
  static const String refreshTokenKey = "";

  // API headers
  static const String applicationJson = "application/json";
  static const apiTimeOut = 60000;

  // API endpoints
  static const apiBaseUrl = "https://taskora-sa.com/api/";
  static const imageUrl = "https://taskora-sa.com/";

  /// Auth
  static const registerEndPoint = "v2/auth/register";
  static const loginEndPoint = "v2/auth/login";
  static const resendCodeEndPoint = "v2/auth/resend-code";
  static const verifyAccountEndPoint = "v2/auth/check-otp";
  static const updateFcmTokenEndPoint = "v2/auth/update-fcm-token";
  static const updateProfileEndPoint = "v1/profile/update";
  static const changePasswordEndPoint = "v1/profile/change-password";

  /// Location
  static const updateLocationEndPoint = "v1/profile/update-location";

  /// Pages
  static const aboutEndPoint = "v1/pages/about";
  static const privacyPolicyEndPoint = "v1/pages/privacy-policy";
  static const faqsEndPoint = "v1/pages/faqs";
  static const contactUsEndPoint = "v1/pages/app-setting";

  /// Home (statistics)
  static const statisticsEndPoint = "v1/technicians/statistics";
  static const slidersEndPoint = "v1/sliders";

  /// Orders
  static const getAllOrdersEndPoint = "v1/technicians/orders";
  static const scheduleOrderEndPoint = "v1/subscriptions/orders/schedule";
  static const orderDetailsEndPoint = "v1/orders/{orderId}";
  static const setPriceEndPoint = "v1/technicians/orders/{orderId}/set-price";
  static const changeStatusEndPoint = "v1/technicians/orders/{orderId}/change-status/{orderStatus}"; /// pending, accepted, cancelled, completed, technician_inspected, price_set

}
