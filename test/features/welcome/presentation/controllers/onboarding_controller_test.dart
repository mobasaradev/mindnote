import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/welcome/data/onboarding_repository.dart';
import 'package:mindnote/features/welcome/presentation/controllers/onboarding_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements OnboardingRepository {}

void main() {
  late _MockRepository repository;

  ProviderContainer container() {
    final c = ProviderContainer(
      overrides: [
        onboardingRepositoryProvider.overrideWithValue(repository),
        splashMinDurationProvider.overrideWithValue(Duration.zero),
      ],
    );
    addTearDown(c.dispose);
    return c;
  }

  setUp(() {
    repository = _MockRepository();
    when(
      () => repository.markCompleted(),
    ).thenAnswer((_) async => const Ok<void>(null));
  });

  test('loads the stored completion flag', () async {
    when(
      () => repository.isCompleted(),
    ).thenAnswer((_) async => const Ok(true));
    expect(await container().read(onboardingControllerProvider.future), isTrue);
  });

  test('falls back to not completed when storage fails', () async {
    when(
      () => repository.isCompleted(),
    ).thenAnswer((_) async => const Err(DatabaseFailure()));
    expect(
      await container().read(onboardingControllerProvider.future),
      isFalse,
    );
  });

  test('complete() persists and updates state', () async {
    when(
      () => repository.isCompleted(),
    ).thenAnswer((_) async => const Ok(false));
    final c = container();
    await c.read(onboardingControllerProvider.future);

    await c.read(onboardingControllerProvider.notifier).complete();

    verify(() => repository.markCompleted()).called(1);
    expect(c.read(onboardingControllerProvider).value, isTrue);
  });

  test('complete() still proceeds when the write fails', () async {
    when(
      () => repository.isCompleted(),
    ).thenAnswer((_) async => const Ok(false));
    when(
      () => repository.markCompleted(),
    ).thenAnswer((_) async => const Err<void>(DatabaseFailure()));
    final c = container();
    await c.read(onboardingControllerProvider.future);

    await c.read(onboardingControllerProvider.notifier).complete();

    expect(c.read(onboardingControllerProvider).value, isTrue);
  });
}
