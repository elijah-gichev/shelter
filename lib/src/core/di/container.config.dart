// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../auth/domain/auth_state.dart' as _i693;
import '../../onboarding/data/storage/launch_storage.dart' as _i715;
import '../../onboarding/domain/states/onboarding_state.dart' as _i108;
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
    gh.singleton<_i693.AuthState>(() => _i693.AuthState());
    gh.singleton<_i715.LaunchStorage>(
        () => _i715.LaunchStorage(gh<_i460.SharedPreferences>()));
    gh.singleton<_i108.OnboardingState>(
        () => _i108.OnboardingState(gh<_i715.LaunchStorage>()));
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
