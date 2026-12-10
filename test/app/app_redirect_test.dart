import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/app/router/app_redirect.dart';
import 'package:mindnote/app/router/app_routes.dart';

void main() {
  const loading = AsyncValue<bool>.loading();
  const done = AsyncValue<bool>.data(true);
  const notDone = AsyncValue<bool>.data(false);

  test('loading keeps everything on splash', () {
    expect(
      appRedirect(onboarding: loading, location: AppRoutes.home),
      AppRoutes.splash,
    );
    expect(
      appRedirect(onboarding: loading, location: AppRoutes.splash),
      isNull,
    );
  });

  test('first launch is sent to welcome', () {
    expect(
      appRedirect(onboarding: notDone, location: AppRoutes.splash),
      AppRoutes.welcome,
    );
    expect(
      appRedirect(onboarding: notDone, location: AppRoutes.home),
      AppRoutes.welcome,
    );
    expect(
      appRedirect(onboarding: notDone, location: AppRoutes.welcome),
      isNull,
    );
  });

  test('returning user skips splash and welcome and lands on login', () {
    expect(
      appRedirect(onboarding: done, location: AppRoutes.splash),
      AppRoutes.login,
    );
    expect(
      appRedirect(onboarding: done, location: AppRoutes.welcome),
      AppRoutes.login,
    );
    expect(appRedirect(onboarding: done, location: AppRoutes.login), isNull);
    expect(appRedirect(onboarding: done, location: AppRoutes.signUp), isNull);
  });

  test('a storage error is treated as not completed', () {
    final error = AsyncValue<bool>.error(Exception('x'), StackTrace.empty);
    expect(
      appRedirect(onboarding: error, location: AppRoutes.splash),
      AppRoutes.welcome,
    );
  });
}
