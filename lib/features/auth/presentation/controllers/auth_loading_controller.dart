import 'package:flutter_riverpod/flutter_riverpod.dart';

/// How long the "setting up your account" screen stays before moving on.
/// Stand-in until sign-up is real and the screen waits for it instead.
final authLoadingDurationProvider = Provider<Duration>(
  (ref) => const Duration(milliseconds: 1500),
);
