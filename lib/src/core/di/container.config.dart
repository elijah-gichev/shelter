// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auth_api/auth_api.dart' as _i56;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:messages_api/messages_api.dart' as _i1;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:shelters_api/shelters_api.dart' as _i332;

import '../../auth/data/storage/token_storage.dart' as _i612;
import '../../auth/domain/repositories/auth_repository.dart' as _i937;
import '../../auth/domain/states/auth_state.dart' as _i210;
import '../../main/data/database/database.dart' as _i817;
import '../../main/data/storage/notifications_storage.dart' as _i868;
import '../../main/data/storage/shelters_storage.dart' as _i591;
import '../../main/domain/repositories/geo_repository.dart' as _i849;
import '../../main/domain/repositories/shelters_repository.dart' as _i717;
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
    gh.singleton<_i817.AppDatabase>(() => _i817.AppDatabase());
    gh.singleton<_i849.GeoRepository>(() => _i849.GeoRepository());
    gh.lazySingleton<_i59.DioClient>(() => registerModule.dioClient);
    gh.singleton<_i591.SheltersStorage>(
        () => _i591.SheltersStorage(gh<_i817.AppDatabase>()));
    gh.singleton<_i717.SheltersRepository>(
        () => _i717.SheltersRepository(gh<_i332.PoiControllerApi>()));
    gh.singleton<_i715.LaunchStorage>(
        () => _i715.LaunchStorage(gh<_i460.SharedPreferences>()));
    gh.singleton<_i937.AuthRepository>(() => _i937.AuthRepository(
          gh<_i56.AuthControllerApi>(),
          gh<_i1.MessageControllerApi>(),
        ));
    gh.singleton<_i612.TokenStorage>(
        () => _i612.TokenStorage(prefs: gh<_i460.SharedPreferences>()));
    gh.singleton<_i868.NotificationsStorage>(
        () => _i868.NotificationsStorage(prefs: gh<_i460.SharedPreferences>()));
    gh.singleton<_i108.OnboardingState>(
        () => _i108.OnboardingState(gh<_i715.LaunchStorage>()));
    gh.singleton<_i210.AuthState>(() => _i210.AuthState(
          authRepository: gh<_i937.AuthRepository>(),
          tokenStorage: gh<_i612.TokenStorage>(),
        ));
    gh.singleton<_i1026.SettingsState>(() => _i1026.SettingsState(
        notificationsStorage: gh<_i868.NotificationsStorage>()));
    gh.singleton<_i5.SheltersState>(() => _i5.SheltersState(
          gh<_i717.SheltersRepository>(),
          gh<_i849.GeoRepository>(),
          gh<_i591.SheltersStorage>(),
          gh<_i1026.SettingsState>(),
        ));
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
