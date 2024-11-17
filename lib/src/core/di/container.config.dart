// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:alert_api/alert_api.dart' as _i835;
import 'package:auth_api/auth_api.dart' as _i56;
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:messages_api/messages_api.dart' as _i1;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:shelters_api/shelters_api.dart' as _i332;
import 'package:yandex_geocoder/yandex_geocoder.dart' as _i611;

import '../../alert/domain/repositories/alert_repository.dart' as _i68;
import '../../alert/domain/states/alert_state.dart' as _i784;
import '../../auth/data/storage/token_storage.dart' as _i612;
import '../../auth/domain/repositories/auth_repository.dart' as _i937;
import '../../auth/domain/states/auth_state.dart' as _i210;
import '../../main/data/database/database.dart' as _i817;
import '../../main/data/services/connection_service.dart' as _i215;
import '../../main/data/services/notification_service.dart' as _i278;
import '../../main/data/storage/fcm_storage.dart' as _i899;
import '../../main/data/storage/settings_storage.dart' as _i744;
import '../../main/data/storage/shelters_storage.dart' as _i591;
import '../../main/domain/repositories/config_repository.dart' as _i1027;
import '../../main/domain/repositories/geo_repository.dart' as _i849;
import '../../main/domain/repositories/shelters_repository.dart' as _i717;
import '../../main/domain/states/fill_address_state.dart' as _i435;
import '../../main/domain/states/settings_state.dart' as _i1026;
import '../../main/domain/states/shelters_state.dart' as _i5;
import '../../onboarding/data/storage/launch_storage.dart' as _i715;
import '../../onboarding/domain/states/onboarding_state.dart' as _i108;
import '../client/dio_client.dart' as _i59;
import 'register_module.dart' as _i291;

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
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.factory<_i56.AuthControllerApi>(() => registerModule.authApi);
    gh.factory<_i332.PoiControllerApi>(() => registerModule.sheltersApi);
    gh.factory<_i1.MessageControllerApi>(() => registerModule.messagesApi);
    gh.factory<_i835.EventControllerApi>(() => registerModule.alertApi);
    gh.singleton<_i817.AppDatabase>(() => _i817.AppDatabase());
    gh.singleton<_i278.NotificationService>(() => _i278.NotificationService());
    gh.lazySingleton<_i895.Connectivity>(() => registerModule.connectivity);
    gh.lazySingleton<_i59.DioClient>(() => registerModule.dioClient);
    gh.lazySingleton<_i611.YandexGeocoder>(() => registerModule.geocoder);
    gh.singleton<_i215.ConnectionService>(
        () => _i215.ConnectionService(gh<_i895.Connectivity>()));
    gh.singleton<_i1027.ConfigRepository>(
        () => _i1027.ConfigRepository(gh<_i56.AuthControllerApi>()));
    gh.singleton<_i591.SheltersStorage>(
        () => _i591.SheltersStorage(gh<_i817.AppDatabase>()));
    gh.singleton<_i68.AlertRepository>(
        () => _i68.AlertRepository(gh<_i835.EventControllerApi>()));
    gh.singleton<_i717.SheltersRepository>(
        () => _i717.SheltersRepository(gh<_i332.PoiControllerApi>()));
    gh.singleton<_i849.GeoRepository>(
        () => _i849.GeoRepository(gh<_i611.YandexGeocoder>()));
    gh.singleton<_i784.AlertState>(
        () => _i784.AlertState(alertRepository: gh<_i68.AlertRepository>()));
    gh.singleton<_i715.LaunchStorage>(
        () => _i715.LaunchStorage(gh<_i460.SharedPreferences>()));
    gh.singleton<_i937.AuthRepository>(() => _i937.AuthRepository(
          gh<_i56.AuthControllerApi>(),
          gh<_i1.MessageControllerApi>(),
        ));
    gh.singleton<_i612.TokenStorage>(
        () => _i612.TokenStorage(prefs: gh<_i460.SharedPreferences>()));
    gh.singleton<_i899.FcmStorage>(
        () => _i899.FcmStorage(prefs: gh<_i460.SharedPreferences>()));
    gh.singleton<_i744.SettingsStorage>(
        () => _i744.SettingsStorage(prefs: gh<_i460.SharedPreferences>()));
    gh.singleton<_i108.OnboardingState>(
        () => _i108.OnboardingState(gh<_i715.LaunchStorage>()));
    gh.singleton<_i5.SheltersState>(() => _i5.SheltersState(
          gh<_i717.SheltersRepository>(),
          gh<_i849.GeoRepository>(),
          gh<_i591.SheltersStorage>(),
          gh<_i744.SettingsStorage>(),
          gh<_i215.ConnectionService>(),
        ));
    gh.singleton<_i210.AuthState>(() => _i210.AuthState(
          authRepository: gh<_i937.AuthRepository>(),
          tokenStorage: gh<_i612.TokenStorage>(),
          settingsStorage: gh<_i744.SettingsStorage>(),
          fcmStorage: gh<_i899.FcmStorage>(),
        ));
    gh.singleton<_i1026.SettingsState>(() => _i1026.SettingsState(
          settingsStorage: gh<_i744.SettingsStorage>(),
          fcmStorage: gh<_i899.FcmStorage>(),
          tokenStorage: gh<_i612.TokenStorage>(),
          connectionService: gh<_i215.ConnectionService>(),
          configRepository: gh<_i1027.ConfigRepository>(),
          authRepository: gh<_i937.AuthRepository>(),
          notificationService: gh<_i278.NotificationService>(),
        ));
    gh.singleton<_i435.FillAddressState>(
        () => _i435.FillAddressState(geoRepository: gh<_i849.GeoRepository>()));
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
