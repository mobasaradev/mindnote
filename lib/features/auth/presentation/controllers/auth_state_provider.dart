import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/auth/data/auth_repository_provider.dart';

/// Whether a user is currently signed in.
final authStateProvider = StreamProvider<bool>(
  (ref) => ref.watch(authRepositoryProvider).watchSignedIn(),
);
