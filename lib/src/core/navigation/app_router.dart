import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/auth/presentation/login_screen.dart';
import 'package:belgorod_shelter/src/auth/presentation/verify_phone_screen.dart';
import 'package:belgorod_shelter/src/core/navigation/guards/authentication_guard.dart';
import 'package:belgorod_shelter/src/core/navigation/guards/onboarding_guard.dart';
import 'package:belgorod_shelter/src/main/presentation/main_screen.dart';
import 'package:belgorod_shelter/src/onboarding/presentation/onboarding_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(
  replaceInRouteName: 'Page|Screen,Route',
)
class AppRouter extends _$AppRouter {
  AppRouter({
    required this.authenticationGuard,
    required this.onboardingGuard,
  });

  final AuthenticationGuard authenticationGuard;

  final OnboardingGuard onboardingGuard;

  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: LoginRoute.page,
          path: '/login',
        ),
        AutoRoute(
          page: VerifyPhoneRoute.page,
          path: '/verify_phone',
        ),
        AutoRoute(
          page: MainRoute.page,
          guards: [onboardingGuard, authenticationGuard],
          path: '/',
          initial: true,
        ),
        AutoRoute(
          page: OnboardingRoute.page,
          path: '/onboarding',
        ),
        // AutoRoute(
        //   page: MainRouter.page,
        //   guards: [authenticationGuard],
        //   path: '/',
        //   initial: true,
        //   children: [
        //     AutoRoute(
        //       page: OnboardingRoute.page,
        //       path: 'onboarding',
        //       initial: true,
        //     ),
        //     AutoRoute(
        //       page: MainRoute.page,
        //       path: 'main',
        //     ),
        //   ],
        // ),
      ];
}
