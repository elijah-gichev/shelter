// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

abstract class _$AppRouter extends RootStackRouter {
  // ignore: unused_element
  _$AppRouter({super.navigatorKey});

  @override
  final Map<String, PageFactory> pagesMap = {
    LicenseRoute.name: (routeData) {
      final args = routeData.argsAs<LicenseRouteArgs>();
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: LicenseScreen(
          url: args.url,
          key: args.key,
        ),
      );
    },
    LoginRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const LoginScreen(),
      );
    },
    MainRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const MainScreen(),
      );
    },
    OnboardingRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const OnboardingScreen(),
      );
    },
    RocketWarningReminderRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const RocketWarningReminderScreen(),
      );
    },
    VerifyPhoneRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const VerifyPhoneScreen(),
      );
    },
    VkLoginRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const VkLoginScreen(),
      );
    },
    YandexLoginRoute.name: (routeData) {
      return AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const YandexLoginScreen(),
      );
    },
  };
}

/// generated route for
/// [LicenseScreen]
class LicenseRoute extends PageRouteInfo<LicenseRouteArgs> {
  LicenseRoute({
    required String url,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          LicenseRoute.name,
          args: LicenseRouteArgs(
            url: url,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'LicenseRoute';

  static const PageInfo<LicenseRouteArgs> page =
      PageInfo<LicenseRouteArgs>(name);
}

class LicenseRouteArgs {
  const LicenseRouteArgs({
    required this.url,
    this.key,
  });

  final String url;

  final Key? key;

  @override
  String toString() {
    return 'LicenseRouteArgs{url: $url, key: $key}';
  }
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [MainScreen]
class MainRoute extends PageRouteInfo<void> {
  const MainRoute({List<PageRouteInfo>? children})
      : super(
          MainRoute.name,
          initialChildren: children,
        );

  static const String name = 'MainRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [OnboardingScreen]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
      : super(
          OnboardingRoute.name,
          initialChildren: children,
        );

  static const String name = 'OnboardingRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [RocketWarningReminderScreen]
class RocketWarningReminderRoute extends PageRouteInfo<void> {
  const RocketWarningReminderRoute({List<PageRouteInfo>? children})
      : super(
          RocketWarningReminderRoute.name,
          initialChildren: children,
        );

  static const String name = 'RocketWarningReminderRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [VerifyPhoneScreen]
class VerifyPhoneRoute extends PageRouteInfo<void> {
  const VerifyPhoneRoute({List<PageRouteInfo>? children})
      : super(
          VerifyPhoneRoute.name,
          initialChildren: children,
        );

  static const String name = 'VerifyPhoneRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [VkLoginScreen]
class VkLoginRoute extends PageRouteInfo<void> {
  const VkLoginRoute({List<PageRouteInfo>? children})
      : super(
          VkLoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'VkLoginRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}

/// generated route for
/// [YandexLoginScreen]
class YandexLoginRoute extends PageRouteInfo<void> {
  const YandexLoginRoute({List<PageRouteInfo>? children})
      : super(
          YandexLoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'YandexLoginRoute';

  static const PageInfo<void> page = PageInfo<void>(name);
}
