import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/auth/data/storage/token_storage.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:flutter/widgets.dart';

class AuthenticationGuard extends AutoRouteGuard {
  AuthenticationGuard({
    required this.tokenStorage,
  });

  @protected
  final TokenStorage tokenStorage;

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    if (router.current.name == LoginRoute.name) {
      return resolver.next(true);
    }

    if (!tokenStorage.isTokenStored) {
      await resolver.redirect(const LoginRoute());
      return resolver.next(false);
    }

    resolver.next(true);
  }
}
