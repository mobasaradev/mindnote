import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/welcome/data/onboarding_repository.dart';

/// Minimum time the splash stays up at launch, so it never just flashes.
final splashMinDurationProvider = Provider<Duration>(
  (ref) => const Duration(milliseconds: 1500),
);

/// Whether the welcome flow has been completed. Loading means the splash is
/// still showing; the router waits on this before choosing a destination.
class OnboardingController extends AsyncNotifier<bool> {
  @override
  Future<bool> build() async {
    final repository = ref.watch(onboardingRepositoryProvider);
    final minSplash = Future<void>.delayed(
      ref.watch(splashMinDurationProvider),
    );
    final result = await repository.isCompleted();
    await minSplash;
    // If storage can't be read, showing the welcome flow again is the safe
    // fallback. The failure has already been logged.
    return result.fold((_) => false, (completed) => completed);
  }

  /// Marks the flow done and lets the router move on. A failed write is
  /// logged by the repository; the user still proceeds this session.
  Future<void> complete() async {
    await ref.read(onboardingRepositoryProvider).markCompleted();
    state = const AsyncData(true);
  }
}

final onboardingControllerProvider =
    AsyncNotifierProvider<OnboardingController, bool>(OnboardingController.new);
