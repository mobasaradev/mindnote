import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/features/auth/data/supabase_auth_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _MockClient extends Mock implements SupabaseClient {}

class _MockAuth extends Mock implements GoTrueClient {}

Session _session() => Session(
  accessToken: 'token',
  tokenType: 'bearer',
  user: const User(
    id: '1',
    appMetadata: {},
    userMetadata: {},
    aud: 'authenticated',
    createdAt: '2026-01-01T00:00:00Z',
  ),
);

void main() {
  late _MockClient client;
  late _MockAuth auth;

  setUp(() {
    client = _MockClient();
    auth = _MockAuth();
    when(() => client.auth).thenReturn(auth);
  });

  test('isSignedIn reflects the current session', () {
    when(() => auth.currentSession).thenReturn(null);
    expect(SupabaseAuthRepository(client).isSignedIn, isFalse);

    when(() => auth.currentSession).thenReturn(_session());
    expect(SupabaseAuthRepository(client).isSignedIn, isTrue);
  });

  test('watchSignedIn emits current state then distinct changes', () {
    when(() => auth.currentSession).thenReturn(null);
    when(() => auth.onAuthStateChange).thenAnswer(
      (_) => Stream.fromIterable([
        AuthState(AuthChangeEvent.initialSession, null),
        AuthState(AuthChangeEvent.signedIn, _session()),
        AuthState(AuthChangeEvent.signedOut, null),
      ]),
    );

    expect(
      SupabaseAuthRepository(client).watchSignedIn(),
      emitsInOrder([false, true, false, emitsDone]),
    );
  });
}
