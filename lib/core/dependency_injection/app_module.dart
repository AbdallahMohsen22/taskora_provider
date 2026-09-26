import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/service/api_client.dart';
import 'package:taskora_provider/core/service/dio_factory.dart';
import 'package:taskora_provider/core/service/location_service.dart';
import 'package:taskora_provider/core/shared/cubits/app_cubit/app_cubit.dart';
import 'package:taskora_provider/core/shared/cubits/language_cubit/language_cubit.dart';
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora_provider/features/auth/login/presentation/cubits/login_cubit.dart';
import 'package:taskora_provider/features/auth/register/presentation/cubits/register_cubit.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/resend_otp_cubit.dart';
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/verify_account_cubit.dart';
import 'package:taskora_provider/features/location/data/repositories/location_update_repository.dart';
import 'package:taskora_provider/features/location/domain/services/location_update_service.dart';
import 'package:taskora_provider/features/location/presentation/cubits/add_location/add_location_cubit.dart';
import 'package:taskora_provider/features/location/presentation/cubits/location_list/location_list_cubit.dart';
import 'package:taskora_provider/features/main/home/presentation/cubits/statistics_cubit.dart';
import 'package:taskora_provider/features/main/orders/data/repositories/orders_repository.dart';
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora_provider/features/main/wallet/data/repositories/wallet_repository.dart';
import 'package:taskora_provider/features/main/wallet/presentation/cubits/transfer_money_cubit.dart';
import 'package:taskora_provider/features/main/wallet/presentation/cubits/wallet_cubit.dart';
import 'package:taskora_provider/features/notifications/data/repositories/notifications_repository.dart';
import 'package:taskora_provider/features/notifications/presentation/cubits/notifications_list_cubit.dart';
import 'package:taskora_provider/features/notifications/presentation/cubits/unread_notifications_cubit.dart';
import 'package:taskora_provider/features/order_details/data/repositories/order_details_repository.dart';
import 'package:taskora_provider/features/order_details/presentation/cubits/order_details_cubit.dart';
import 'package:taskora_provider/features/auth/profile/data/repositories/profile_repository.dart';
import 'package:taskora_provider/features/auth/profile/presentation/cubits/update_profile_cubit.dart';
import 'package:taskora_provider/features/pages/data/repositories/pages_repository_impl.dart';
import 'package:taskora_provider/features/pages/domain/repositories/pages_repository.dart';
import 'package:taskora_provider/features/pages/presentation/cubits/about_cubit.dart';
import 'package:taskora_provider/features/pages/presentation/cubits/contact_us_cubit.dart';
import 'package:taskora_provider/features/pages/presentation/cubits/faq_cubit.dart';
import 'package:taskora_provider/features/pages/presentation/cubits/privacy_policy_cubit.dart';
import 'package:taskora_provider/features/sliders/presentation/cubits/sliders_cubit.dart';

@module
abstract class AppModule {
  /// Cubits -> useCases -> Repos -> Services

  /// <!------ Location Service ------->
  @lazySingleton
  LocationService getLocationService() => LocationService();

  @injectable
  LocationListCubit get locationListCubit => LocationListCubit();

  @injectable
  AddLocationCubit get addLocationCubit => AddLocationCubit();

  @lazySingleton
  LocationUpdateRepository get locationUpdateRepository =>
      LocationUpdateRepository();

  @lazySingleton
  LocationUpdateService get locationUpdateService => LocationUpdateService();

  /// <!------ Language Cubit ------->
  @injectable
  LanguageCubit get languageCubit => LanguageCubit();

  /// <!------ User Cubit ------->
  @injectable
  UserCubit get userCubit => UserCubit();

  /// <!------ Login Cubit ------->
  @injectable
  LoginCubit get loginCubit => LoginCubit();

  /// <!------ Register Cubit ------->
  @injectable
  RegisterCubit get registerCubit => RegisterCubit();

  /// <!------ Resend OTP Cubit ------->
  @injectable
  ResendOtpCubit get resendOtpCubit => ResendOtpCubit();

  /// <!------ Verify Account Cubit ------->
  @injectable
  VerifyAccountCubit get verifyAccountCubit =>
      VerifyAccountCubit(di<UserCubit>());

  /// <!------ Sliders Cubit ------->
  @injectable
  SlidersCubit get slidersCubit => SlidersCubit();

  /// <!------ Statistics Cubit ------->
  @injectable
  StatisticsCubit get statisticsCubit => StatisticsCubit();

  /// <!------ Orders ------->
  @factoryMethod
  OrdersRepository getOrdersRepository(ApiClient apiClient, Dio dio) =>
      OrdersRepository(apiClient, dio);

  @injectable
  OrdersCubit get ordersCubit => OrdersCubit(di<OrdersRepository>());

  /// <!------ Order Details ------->
  @factoryMethod
  OrderDetailsRepository getOrderDetailsRepository(ApiClient apiClient, Dio dio) =>
      OrderDetailsRepository(apiClient, dio);

  @injectable
  OrderDetailsCubit get orderDetailsCubit =>
      OrderDetailsCubit(di<OrderDetailsRepository>());

  /// <!------ Profile ------->
  @factoryMethod
  ProfileRepository getProfileRepository(Dio dio) =>
      ProfileRepository(dio);

  @injectable
  UpdateProfileCubit get updateProfileCubit => UpdateProfileCubit(
    di<ProfileRepository>(),
    di<UserCubit>(),
  );

  /// <!------ Notifications List ------->
  @factoryMethod
  NotificationsRepository getNotificationsRepository(ApiClient apiClient) =>
      NotificationsRepository(apiClient);

  @injectable
  NotificationsListCubit get notificationsListCubit => NotificationsListCubit(
    di<NotificationsRepository>(),
    di<UnreadNotificationsCubit>(),
  );

  /// Shared singleton so the unread badge stays in sync across the whole
  /// app without depending on the host screen happening to rebuild.
  @lazySingleton
  UnreadNotificationsCubit get unreadNotificationsCubit =>
      UnreadNotificationsCubit(di<NotificationsRepository>());

  /// <!------ Wallet ------->
  @factoryMethod
  WalletRepository getWalletRepository(ApiClient apiClient) =>
      WalletRepository(apiClient);

  /// Shared singleton - see WalletCubit's doc comment for why.
  @lazySingleton
  WalletCubit get walletCubit => WalletCubit(di<WalletRepository>());

  @injectable
  TransferMoneyCubit get transferMoneyCubit =>
      TransferMoneyCubit(di<WalletRepository>());

  /// <!------ Pages ------->
  @lazySingleton
  PagesRepository get pagesRepository => PagesRepositoryImpl();

  @injectable
  AboutCubit get aboutCubit => AboutCubit(pagesRepository);

  @injectable
  PrivacyPolicyCubit get privacyPolicyCubit =>
      PrivacyPolicyCubit(pagesRepository);

  @injectable
  FaqCubit get faqCubit => FaqCubit(pagesRepository);

  @injectable
  ContactUsCubit get contactUsCubit => ContactUsCubit(pagesRepository);

  /// <!------ APP MODULE ------->
  @factoryMethod
  AppCubit getAppCubit() => AppCubit();

  /// <!------ API CLIENT ------->
  @preResolve
  Future<Dio> get dio async => DioFactory.initializeDio();

  @lazySingleton
  ApiClient getApiClient(Dio dio) => ApiClient(dio);

  /// <!------ EXTERNAL ------->
  @preResolve
  Future<SharedPreferences> get prefs async => SharedPreferences.getInstance();
}
