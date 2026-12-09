import 'package:mindnote/features/auth/domain/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final SupabaseClient _client;

  @override
  bool get isSignedIn => _client.auth.currentSession != null;

  @override
  Stream<bool> watchSignedIn() => _watch().distinct();

  Stream<bool> _watch() async* {
    yield isSignedIn;
    yield* _client.auth.onAuthStateChange.map((state) => state.session != null);
  }
}
