// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:taskora_provider/core/dependency_injection/app_module.dart'
    as _i180;
import 'package:taskora_provider/core/service/api_client.dart' as _i785;
import 'package:taskora_provider/core/service/location_service.dart' as _i547;
import 'package:taskora_provider/core/shared/cubits/app_cubit/app_cubit.dart'
    as _i222;
import 'package:taskora_provider/core/shared/cubits/language_cubit/language_cubit.dart'
    as _i275;
import 'package:taskora_provider/core/shared/cubits/user_cubit/user_cubit.dart'
    as _i337;
import 'package:taskora_provider/features/auth/change_password/data/repositories/change_password_repository.dart'
    as _i625;
import 'package:taskora_provider/features/auth/change_password/presentation/cubits/change_password_cubit.dart'
    as _i774;
import 'package:taskora_provider/features/auth/login/data/repositories/login_repository.dart'
    as _i89;
import 'package:taskora_provider/features/auth/login/presentation/cubits/login_cubit.dart'
    as _i332;
import 'package:taskora_provider/features/auth/profile/data/repositories/profile_repository.dart'
    as _i193;
import 'package:taskora_provider/features/auth/profile/presentation/cubits/update_profile_cubit.dart'
    as _i486;
import 'package:taskora_provider/features/auth/register/data/repositories/register_repository.dart'
    as _i45;
import 'package:taskora_provider/features/auth/register/presentation/cubits/register_cubit.dart'
    as _i280;
import 'package:taskora_provider/features/auth/verify_account/data/repositories/resend_otp_repository.dart'
    as _i12;
import 'package:taskora_provider/features/auth/verify_account/data/repositories/verify_account_repository.dart'
    as _i659;
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/resend_otp_cubit.dart'
    as _i959;
import 'package:taskora_provider/features/auth/verify_account/presentation/cubits/verify_account_cubit.dart'
    as _i570;
import 'package:taskora_provider/features/location/data/repositories/location_update_repository.dart'
    as _i76;
import 'package:taskora_provider/features/location/domain/services/location_update_service.dart'
    as _i1063;
import 'package:taskora_provider/features/location/presentation/cubits/add_location/add_location_cubit.dart'
    as _i843;
import 'package:taskora_provider/features/location/presentation/cubits/location_list/location_list_cubit.dart'
    as _i579;
import 'package:taskora_provider/features/main/home/data/repositories/statistics_repository.dart'
    as _i760;
import 'package:taskora_provider/features/main/home/presentation/cubits/statistics_cubit.dart'
    as _i465;
import 'package:taskora_provider/features/main/orders/data/repositories/orders_repository.dart'
    as _i981;
import 'package:taskora_provider/features/main/orders/presentation/cubits/orders_cubit.dart'
    as _i663;
import 'package:taskora_provider/features/main/wallet/data/repositories/wallet_repository.dart'
    as _i667;
import 'package:taskora_provider/features/main/wallet/presentation/cubits/transfer_money_cubit.dart'
    as _i988;
import 'package:taskora_provider/features/main/wallet/presentation/cubits/wallet_cubit.dart'
    as _i907;
import 'package:taskora_provider/features/notifications/data/repositories/fcm_token_repository.dart'
    as _i637;
import 'package:taskora_provider/features/notifications/data/repositories/notifications_repository.dart'
    as _i765;
import 'package:taskora_provider/features/notifications/presentation/cubits/fcm_token_cubit.dart'
    as _i330;
import 'package:taskora_provider/features/notifications/presentation/cubits/notifications_list_cubit.dart'
    as _i850;
import 'package:taskora_provider/features/notifications/presentation/cubits/unread_notifications_cubit.dart'
    as _i386;
import 'package:taskora_provider/features/order_details/data/repositories/order_details_repository.dart'
    as _i89;
import 'package:taskora_provider/features/order_details/presentation/cubits/order_details_cubit.dart'
    as _i677;
import 'package:taskora_provider/features/pages/domain/repositories/pages_repository.dart'
    as _i406;
import 'package:taskora_provider/features/pages/presentation/cubits/about_cubit.dart'
    as _i564;
import 'package:taskora_provider/features/pages/presentation/cubits/contact_us_cubit.dart'
    as _i233;
import 'package:taskora_provider/features/pages/presentation/cubits/faq_cubit.dart'
    as _i411;
import 'package:taskora_provider/features/pages/presentation/cubits/privacy_policy_cubit.dart'
    as _i599;
import 'package:taskora_provider/features/sliders/data/repositories/sliders_repository.dart'
    as _i16;
import 'package:taskora_provider/features/sliders/presentation/cubits/sliders_cubit.dart'
    as _i755;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.factory<_i579.LocationListCubit>(() => appModule.locationListCubit);
    gh.factory<_i843.AddLocationCubit>(() => appModule.addLocationCubit);
    gh.factory<_i275.LanguageCubit>(() => appModule.languageCubit);
    gh.factory<_i337.UserCubit>(() => appModule.userCubit);
    gh.factory<_i332.LoginCubit>(() => appModule.loginCubit);
    gh.factory<_i280.RegisterCubit>(() => appModule.registerCubit);
    gh.factory<_i959.ResendOtpCubit>(() => appModule.resendOtpCubit);
    gh.factory<_i570.VerifyAccountCubit>(() => appModule.verifyAccountCubit);
    gh.factory<_i755.SlidersCubit>(() => appModule.slidersCubit);
    gh.factory<_i465.StatisticsCubit>(() => appModule.statisticsCubit);
    gh.factory<_i663.OrdersCubit>(() => appModule.ordersCubit);
    gh.factory<_i677.OrderDetailsCubit>(() => appModule.orderDetailsCubit);
    gh.factory<_i486.UpdateProfileCubit>(() => appModule.updateProfileCubit);
    gh.factory<_i850.NotificationsListCubit>(
      () => appModule.notificationsListCubit,
    );
    gh.factory<_i988.TransferMoneyCubit>(() => appModule.transferMoneyCubit);
    gh.factory<_i564.AboutCubit>(() => appModule.aboutCubit);
    gh.factory<_i599.PrivacyPolicyCubit>(() => appModule.privacyPolicyCubit);
    gh.factory<_i411.FaqCubit>(() => appModule.faqCubit);
    gh.factory<_i233.ContactUsCubit>(() => appModule.contactUsCubit);
    await gh.factoryAsync<_i361.Dio>(() => appModule.dio, preResolve: true);
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.factory<_i222.AppCubit>(() => appModule.getAppCubit());
    gh.factory<_i774.ChangePasswordCubit>(() => _i774.ChangePasswordCubit());
    gh.lazySingleton<_i76.LocationUpdateRepository>(
      () => appModule.locationUpdateRepository,
    );
    gh.lazySingleton<_i1063.LocationUpdateService>(
      () => appModule.locationUpdateService,
    );
    gh.lazySingleton<_i386.UnreadNotificationsCubit>(
      () => appModule.unreadNotificationsCubit,
    );
    gh.lazySingleton<_i907.WalletCubit>(() => appModule.walletCubit);
    gh.lazySingleton<_i406.PagesRepository>(() => appModule.pagesRepository);
    gh.lazySingleton<_i547.LocationService>(
      () => appModule.getLocationService(),
    );
    gh.lazySingleton<_i785.ApiClient>(
      () => appModule.getApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i193.ProfileRepository>(
      () => appModule.getProfileRepository(gh<_i361.Dio>()),
    );
    gh.factory<_i765.NotificationsRepository>(
      () => appModule.getNotificationsRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i667.WalletRepository>(
      () => appModule.getWalletRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i981.OrdersRepository>(
      () =>
          appModule.getOrdersRepository(gh<_i785.ApiClient>(), gh<_i361.Dio>()),
    );
    gh.factory<_i89.OrderDetailsRepository>(
      () => appModule.getOrderDetailsRepository(
        gh<_i785.ApiClient>(),
        gh<_i361.Dio>(),
      ),
    );
    gh.factory<_i625.ChangePasswordRepository>(
      () => _i625.ChangePasswordRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i89.LoginRepository>(
      () => _i89.LoginRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i45.RegisterRepository>(
      () => _i45.RegisterRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i12.ResendOtpRepository>(
      () => _i12.ResendOtpRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i659.VerifyAccountRepository>(
      () => _i659.VerifyAccountRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i760.StatisticsRepository>(
      () => _i760.StatisticsRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i637.FcmTokenRepository>(
      () => _i637.FcmTokenRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i16.SlidersRepository>(
      () => _i16.SlidersRepository(gh<_i785.ApiClient>()),
    );
    gh.factory<_i330.FcmTokenCubit>(
      () => _i330.FcmTokenCubit(gh<_i637.FcmTokenRepository>()),
    );
    return this;
  }
}

class _$AppModule extends _i180.AppModule {}
