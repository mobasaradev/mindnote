import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/home/data/home_repository_provider.dart';
import 'package:mindnote/features/home/data/sample_home_repository.dart';
import 'package:mindnote/features/home/domain/home_repository.dart';
import 'package:mindnote/features/home/presentation/controllers/home_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements HomeRepository {}

void main() {
  test('loads the content from the repository', () async {
    final container = ProviderContainer(
      overrides: [
        homeRepositoryProvider.overrideWithValue(const SampleHomeRepository()),
      ],
    );
    addTearDown(container.dispose);

    final content = await container.read(homeControllerProvider.future);

    expect(content.greeting, 'Good Morning, Brian');
    expect(content.recentNotes, isNotEmpty);
    expect(content.tasks, hasLength(3));
    expect(content.categories, hasLength(4));
  });

  test('toggleTask flips only that task', () async {
    final container = ProviderContainer(
      overrides: [
        homeRepositoryProvider.overrideWithValue(const SampleHomeRepository()),
      ],
    );
    addTearDown(container.dispose);
    await container.read(homeControllerProvider.future);

    container.read(homeControllerProvider.notifier).toggleTask('t1');

    final tasks = container.read(homeControllerProvider).value!.tasks;
    expect(tasks.firstWhere((t) => t.id == 't1').isDone, isTrue);
    expect(tasks.firstWhere((t) => t.id == 't2').isDone, isFalse);
    expect(tasks.firstWhere((t) => t.id == 't3').isDone, isTrue);
  });

  test('a repository failure becomes an error state', () async {
    final repository = _MockRepository();
    when(
      () => repository.load(),
    ).thenAnswer((_) async => const Err(DatabaseFailure()));
    final container = ProviderContainer(
      overrides: [homeRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);

    await expectLater(
      container.read(homeControllerProvider.future),
      throwsA(isA<DatabaseFailure>()),
    );
  });
}
