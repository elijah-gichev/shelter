import 'dart:async';

import 'package:belgorod_shelter/src/alert/domain/states/alert_state.dart';
import 'package:belgorod_shelter/src/auth/data/storage/token_storage.dart';
import 'package:belgorod_shelter/src/auth/domain/states/auth_state.dart';
import 'package:belgorod_shelter/src/core/client/log.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/di/container.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/fonts.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:belgorod_shelter/src/core/navigation/guards/authentication_guard.dart';
import 'package:belgorod_shelter/src/core/navigation/guards/onboarding_guard.dart';
import 'package:belgorod_shelter/src/main/data/services/connection_service.dart';
import 'package:belgorod_shelter/src/main/data/services/notification_service.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/geo_repository.dart';
import 'package:belgorod_shelter/src/main/domain/states/fill_address_state.dart';
import 'package:belgorod_shelter/src/main/domain/states/settings_state.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
import 'package:belgorod_shelter/src/onboarding/domain/states/onboarding_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class App extends StatefulWidget {
  const App({
    super.key,
  });

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final AppRouter _appRouter = AppRouter(
    authenticationGuard: AuthenticationGuard(
      tokenStorage: I<TokenStorage>(),
    ),
    onboardingGuard: OnboardingGuard(
      onboardingState: I<OnboardingState>(),
    ),
  );

  StreamSubscription<bool>? _tokenStatusSub;

  StreamSubscription<bool>? _hasForegroundNotificationSub;

  @override
  void initState() {
    I<SettingsState>().init();
    I<GeoRepository>().initialize();

    _tokenStatusSub = I<TokenStorage>().tokenStatus.listen((tokenStatus) async {
      if (!tokenStatus) {
        log('Token expired');
        await I<AuthState>().clear();
        await _appRouter.replace(const LoginRoute());
      }
    });

    _hasForegroundNotificationSub = I<NotificationService>().hasForegroundNotificationStream.listen((hasForegraundNotification) async {
      if (hasForegraundNotification) {
        log('updateAlertStatus');
        await I<AlertState>().updateAlertStatus();
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    I<ConnectionService>().close();
    I<TokenStorage>().close();
    I<NotificationService>().close();

    _tokenStatusSub?.cancel();
    _hasForegroundNotificationSub?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        // statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.white,
      ),
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp.router(
            routerConfig: _appRouter.config(),
            restorationScopeId: 'app',
            supportedLocales: AppStrings.supportedLocales,
            localizationsDelegates: AppStrings.localizationsDelegates,
            theme: ThemeData(
              useMaterial3: true,
              fontFamily: FontFamily.golos,
            ).copyWith(
              scaffoldBackgroundColor: AppColors.whiteColor,
              colorScheme: const ColorScheme.light(
                primary: AppColors.greyColor,
              ),
              primaryColor: AppColors.lightBlueColor,
              buttonTheme: ButtonThemeData(
                buttonColor: AppColors.lightBlueColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide.none,
                ),
                height: 45,
                minWidth: 180,
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBlueColor,
                  disabledBackgroundColor: AppColors.greyColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide.none,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                  ),

                  //padding: const EdgeInsets.symmetric(horizontal: StyleConst.kSizePadding24),
                  elevation: 0,
                ),
              ),
            ),
            builder: (context, child) {
              return MultiProvider(
                providers: [
                  Provider.value(
                    value: I<OnboardingState>()..init(),
                  ),
                  Provider.value(
                    value: I<AlertState>(),
                  ),
                  Provider.value(
                    value: I<AuthState>(),
                  ),
                  Provider.value(
                    value: I<SheltersState>(),
                  ),
                  Provider.value(
                    value: I<FillAddressState>(),
                  ),
                  Provider.value(
                    value: I<SettingsState>(),
                  ),
                ],
                child: child,
              );
            },
          );
        },
      ),
    );
  }
}
