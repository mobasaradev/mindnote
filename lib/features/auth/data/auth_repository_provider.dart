import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/auth/data/supabase_auth_repository.dart';
import 'package:mindnote/features/auth/domain/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Only read after `Supabase.initialize` has run in bootstrap.
final supabaseClientProvider = Provider<SupabaseClient>(
  (ref) => Supabase.instance.client,
);

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => SupabaseAuthRepository(ref.watch(supabaseClientProvider)),
);
