import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/app/router/auth_redirect.dart';
import 'package:mindnote/features/auth/presentation/auth_state_provider.dart';
import 'package:mindnote/features/auth/presentation/sign_in_screen.dart';
import 'package:mindnote/features/home/presentation/home_screen.dart';
import 'package:mindnote/features/splash/presentation/splash_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  // Re-run redirect whenever auth state changes.
  final refresh = ValueNotifier<int>(0);
  ref.listen(authStateProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) => authRedirect(
      auth: ref.read(authStateProvider),
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => const SignInScreen(),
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
