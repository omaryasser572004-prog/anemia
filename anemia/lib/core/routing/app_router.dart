import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

final class AppRouter {
  AppRouter._();

  static GoRouter createRouter({
    required bool hasSeenOnboarding,
    required bool isAuthenticated,
  }) {
    final initialLocation = !hasSeenOnboarding
        ? const OnboardingPageRoute().location
        : (!isAuthenticated
              ? const LoginPageRoute().location
              : const MainShellPageRoute().location);

    return GoRouter(
      initialLocation: initialLocation,
      routes: $appRoutes,
      errorBuilder: (context, state) => Scaffold(
        body: Center(
          child: Text(
            context.tr.shared.pageNotFound(uri: state.uri.toString()),
          ),
        ),
      ),
    );
  }
}
