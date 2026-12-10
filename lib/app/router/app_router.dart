import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mindnote/app/router/app_redirect.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/features/home/presentation/home_screen.dart';
import 'package:mindnote/features/splash/presentation/splash_screen.dart';
import 'package:mindnote/features/welcome/presentation/onboarding_controller.dart';
import 'package:mindnote/features/welcome/presentation/welcome_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  // Re-run redirect whenever the onboarding state changes.
  final refresh = ValueNotifier<int>(0);
  ref.listen(onboardingControllerProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) => appRedirect(
      onboarding: ref.read(onboardingControllerProvider),
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
