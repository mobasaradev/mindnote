import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/app.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/auth/presentation/controllers/auth_loading_controller.dart';
import 'package:mindnote/features/welcome/data/onboarding_repository.dart';
import 'package:mindnote/features/welcome/presentation/controllers/onboarding_controller.dart';
import 'package:mocktail/mocktail.dart';

class MockOnboardingRepository extends Mock implements OnboardingRepository {}

/// Pumps the whole app (router included) on a phone-sized screen, with the
/// onboarding flag faked. Returns the mock so tests can verify writes.
Future<MockOnboardingRepository> pumpRouterApp(
  WidgetTester tester, {
  required bool completed,
  Duration splash = Duration.zero,
  Duration authLoading = const Duration(seconds: 1),
}) async {
  // 393x852 logical pixels.
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final repository = MockOnboardingRepository();
  when(() => repository.isCompleted()).thenAnswer((_) async => Ok(completed));
  when(
    () => repository.markCompleted(),
  ).thenAnswer((_) async => const Ok<void>(null));

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        onboardingRepositoryProvider.overrideWithValue(repository),
        splashMinDurationProvider.overrideWithValue(splash),
        authLoadingDurationProvider.overrideWithValue(authLoading),
      ],
      child: const MindNoteApp(),
    ),
  );
  return repository;
}
