import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/auth/presentation/login_screen.dart';
import 'package:belgorod_shelter/src/auth/presentation/verify_phone_screen.dart';
import 'package:belgorod_shelter/src/auth/presentation/vk_login_screen.dart';
import 'package:belgorod_shelter/src/auth/presentation/yandex_login_screen.dart';
import 'package:belgorod_shelter/src/core/navigation/guards/authentication_guard.dart';
import 'package:belgorod_shelter/src/core/navigation/guards/onboarding_guard.dart';
import 'package:belgorod_shelter/src/main/presentation/license_screen.dart';
import 'package:belgorod_shelter/src/main/presentation/main_screen.dart';
import 'package:belgorod_shelter/src/main/presentation/rocket_warning_reminder_screen.dart';
import 'package:belgorod_shelter/src/onboarding/presentation/onboarding_screen.dart';
import 'package:flutter/material.dart';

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
          page: YandexLoginRoute.page,
          path: '/login_yandex',
        ),
        AutoRoute(
          page: VkLoginRoute.page,
          path: '/login_vk',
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
        AutoRoute(
          page: RocketWarningReminderRoute.page,
          path: '/rocket_warning_reminder',
        ),
        AutoRoute(
          page: WebResourceRoute.page,
          path: '/web_resource',
        ),
      ];
}
