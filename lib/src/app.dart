import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/di/container.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/fonts.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:belgorod_shelter/src/onboarding/domain/states/onboarding_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class App extends StatefulWidget {
  const App({
    super.key,
  });

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final AppRouter _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
      ),
      child: MaterialApp.router(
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
        ),
        builder: (context, child) {
          return MultiProvider(
            providers: [
              Provider<OnboardingState>.value(
                value: I<OnboardingState>(),
              ),
            ],
            child: child,
          );
        },
      ),
    );
  }
}
