import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/app/router/app_routes.dart';

/// Pure redirect rule so it can be unit tested without a router.
/// [onboarding] is whether the welcome flow has been completed.
/// Returns the path to redirect to, or null to stay on [location].
///
/// Once welcome is done the user lands on login. When auth is functional this
/// is where signed-in users will be sent to home instead.
String? appRedirect({
  required AsyncValue<bool> onboarding,
  required String location,
}) {
  if (onboarding.isLoading && !onboarding.hasValue) {
    return location == AppRoutes.splash ? null : AppRoutes.splash;
  }
  // An error reading the flag is treated as "not completed".
  final completed = onboarding.valueOrNull ?? false;
  if (completed) {
    final onEntryPage =
        location == AppRoutes.splash || location == AppRoutes.welcome;
    return onEntryPage ? AppRoutes.login : null;
  }
  return location == AppRoutes.welcome ? null : AppRoutes.welcome;
}
