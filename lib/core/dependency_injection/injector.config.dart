// GENERATED CODE - DO NOT MODIFY BY HAND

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

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    gh.factory<_i275.LanguageCubit>(() => appModule.languageCubit);
    await gh.factoryAsync<_i361.Dio>(
      () => appModule.dio,
      preResolve: true,
    );
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.factory<_i222.AppCubit>(() => appModule.getAppCubit());
    gh.lazySingleton<_i547.LocationService>(
        () => appModule.getLocationService());
    gh.lazySingleton<_i785.ApiClient>(
        () => appModule.getApiClient(gh<_i361.Dio>()));
    return this;
  }
}

class _$AppModule extends _i180.AppModule {}
