import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/app/router/app_routes.dart';

/// Pure redirect rule so it can be unit tested without a router.
/// Returns the path to redirect to, or null to stay on [location].
String? authRedirect({
  required AsyncValue<bool> auth,
  required String location,
}) {
  if (auth.isLoading && !auth.hasValue) {
    return location == AppRoutes.splash ? null : AppRoutes.splash;
  }
  final signedIn = auth.valueOrNull ?? false;
  if (signedIn) {
    final onAuthPage =
        location == AppRoutes.splash || location == AppRoutes.signIn;
    return onAuthPage ? AppRoutes.home : null;
  }
  return location == AppRoutes.signIn ? null : AppRoutes.signIn;
}
