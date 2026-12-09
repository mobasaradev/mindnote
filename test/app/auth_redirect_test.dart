import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/app/router/auth_redirect.dart';

void main() {
  const loading = AsyncValue<bool>.loading();
  const signedIn = AsyncValue<bool>.data(true);
  const signedOut = AsyncValue<bool>.data(false);

  test('loading sends everything to splash', () {
    expect(
      authRedirect(auth: loading, location: AppRoutes.home),
      AppRoutes.splash,
    );
    expect(authRedirect(auth: loading, location: AppRoutes.splash), isNull);
  });

  test('signed in leaves auth pages for home', () {
    expect(
      authRedirect(auth: signedIn, location: AppRoutes.splash),
      AppRoutes.home,
    );
    expect(
      authRedirect(auth: signedIn, location: AppRoutes.signIn),
      AppRoutes.home,
    );
    expect(authRedirect(auth: signedIn, location: AppRoutes.home), isNull);
  });

  test('signed out is confined to sign-in', () {
    expect(
      authRedirect(auth: signedOut, location: AppRoutes.home),
      AppRoutes.signIn,
    );
    expect(authRedirect(auth: signedOut, location: AppRoutes.signIn), isNull);
  });

  test('auth errors are treated as signed out', () {
    final error = AsyncValue<bool>.error(Exception('x'), StackTrace.empty);
    expect(
      authRedirect(auth: error, location: AppRoutes.home),
      AppRoutes.signIn,
    );
  });
}
