import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:belgorod_shelter/src/onboarding/domain/states/onboarding_state.dart';
import 'package:flutter/widgets.dart';

class OnboardingGuard extends AutoRouteGuard {
  OnboardingGuard({
    required this.onboardingState,
  });

  @protected
  final OnboardingState onboardingState;

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    if (router.current.name == OnboardingRoute.name) {
      return resolver.next(true);
    }

    if (onboardingState.isFirstLaunch) {
      await resolver.redirect(const OnboardingRoute());
      return resolver.next(false);
    }

    resolver.next(true);
  }
}
