import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/data/note_details_repository_provider.dart';
import 'package:mindnote/features/notes/data/sample_note_details_repository.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';
import 'package:mindnote/features/notes/domain/note_details_repository.dart';
import 'package:mindnote/features/notes/presentation/controllers/note_detail_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements NoteDetailsRepository {}

Future<ProviderContainer> _loaded() async {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  // Keep the autoDispose provider alive while the test runs.
  container.listen(noteDetailControllerProvider('n1'), (_, _) {});
  await container.read(noteDetailControllerProvider('n1').future);
  return container;
}

void main() {
  test('loads the note for the given id', () async {
    final container = await _loaded();
    final note = container
        .read(noteDetailControllerProvider('n1'))
        .requireValue;
    expect(note.id, 'n1');
    expect(note.title, 'Meeting with Product Team');
  });

  test('toggleTask flips only that task', () async {
    final container = await _loaded();
    final notifier = container.read(noteDetailControllerProvider('n1').notifier)
      ..toggleTask('t1')
      ..toggleTask('t2');
    final tasks = container
        .read(noteDetailControllerProvider('n1'))
        .requireValue
        .tasks;
    expect(tasks.map((t) => t.isDone), [true, false, false]);
    expect(notifier, isNotNull);
  });

  test('setCategory and setTags update the note', () async {
    final container = await _loaded();
    container.read(noteDetailControllerProvider('n1').notifier)
      ..setCategory(NoteCategory.ideas)
      ..setTags(['A', 'B']);
    final note = container
        .read(noteDetailControllerProvider('n1'))
        .requireValue;
    expect(note.category, NoteCategory.ideas);
    expect(note.tags, ['A', 'B']);
  });

  test('renameSpeaker trims the name and ignores blank names', () async {
    final container = await _loaded();
    final notifier = container.read(noteDetailControllerProvider('n1').notifier)
      ..renameSpeaker('sp2', '  David  ');
    expect(
      container
          .read(noteDetailControllerProvider('n1'))
          .requireValue
          .speakers
          .last
          .name,
      'David',
    );

    notifier.renameSpeaker('sp2', '   ');
    expect(
      container
          .read(noteDetailControllerProvider('n1'))
          .requireValue
          .speakers
          .last
          .name,
      'David',
    );
  });

  test('a repository failure becomes an error state', () async {
    final repository = _MockRepository();
    when(
      () => repository.load(any()),
    ).thenAnswer((_) async => const Err(UnknownFailure()));
    final container = ProviderContainer(
      overrides: [noteDetailsRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);
    container.listen(noteDetailControllerProvider('n1'), (_, _) {});

    await expectLater(
      container.read(noteDetailControllerProvider('n1').future),
      throwsA(isA<UnknownFailure>()),
    );
  });

  test(
    'sample repository returns every segment with a known speaker',
    () async {
      final result = await const SampleNoteDetailsRepository().load('x');
      final note = (result as Ok<NoteDetail>).value;
      for (final segment in note.segments) {
        expect(note.speakerOf(segment).id, segment.speakerId);
      }
    },
  );
}
