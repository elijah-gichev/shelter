import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/auth/presentation/login_screen.dart';
import 'package:belgorod_shelter/src/auth/presentation/verify_phone_screen.dart';
import 'package:belgorod_shelter/src/onboarding/presentation/onboarding_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(
  replaceInRouteName: 'Page|Screen,Route',
)
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: LoginRoute.page,
          path: '/',
          initial: true,
        ),
        AutoRoute(
          page: VerifyPhoneRoute.page,
          path: '/verify_phone',
        ),
        AutoRoute(
          page: OnboardingRoute.page,
          path: '/onboarding',
          //initial: true,
        ),
      ];
}
