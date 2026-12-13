import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mindnote/app/router/app_redirect.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/features/auth/presentation/auth_loading_screen.dart';
import 'package:mindnote/features/auth/presentation/forgot_password_screen.dart';
import 'package:mindnote/features/auth/presentation/login_email_screen.dart';
import 'package:mindnote/features/auth/presentation/login_screen.dart';
import 'package:mindnote/features/auth/presentation/new_password_screen.dart';
import 'package:mindnote/features/auth/presentation/sign_up_screen.dart';
import 'package:mindnote/features/auth/presentation/verify_code_screen.dart';
import 'package:mindnote/features/home/presentation/home_screen.dart';
import 'package:mindnote/features/notes/presentation/note_details_screen.dart';
import 'package:mindnote/features/notes/presentation/notes_screen.dart';
import 'package:mindnote/features/notes/presentation/transcript_screen.dart';
import 'package:mindnote/features/search/presentation/search_screen.dart';
import 'package:mindnote/features/session/presentation/session_live_screen.dart';
import 'package:mindnote/features/session/presentation/session_processing_screen.dart';
import 'package:mindnote/features/splash/presentation/splash_screen.dart';
import 'package:mindnote/features/welcome/presentation/controllers/onboarding_controller.dart';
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
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.loginEmail,
        builder: (context, state) => const LoginEmailScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: AppRoutes.authLoading,
        builder: (context, state) => const AuthLoadingScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.verifyCode,
        builder: (context, state) => const VerifyCodeScreen(),
      ),
      GoRoute(
        path: AppRoutes.newPassword,
        builder: (context, state) => const NewPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.notes,
        builder: (context, state) => const NotesScreen(),
      ),
      GoRoute(
        path: AppRoutes.noteDetails,
        builder: (context, state) =>
            NoteDetailsScreen(noteId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.noteTranscript,
        builder: (context, state) =>
            TranscriptScreen(noteId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.sessionLive,
        builder: (context, state) => const SessionLiveScreen(),
      ),
      GoRoute(
        path: AppRoutes.sessionProcessing,
        builder: (context, state) => const SessionProcessingScreen(),
      ),
      GoRoute(
        path: AppRoutes.search,
        builder: (context, state) => const SearchScreen(),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
