import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/data/note_details_repository_provider.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';

/// Loads one note and holds edits (task ticks, category, tags, speaker names)
/// while its screens are open. Edits are not persisted yet.
class NoteDetailController
    extends AutoDisposeFamilyAsyncNotifier<NoteDetail, String> {
  @override
  Future<NoteDetail> build(String arg) async {
    final result = await ref.watch(noteDetailsRepositoryProvider).load(arg);
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }

  void toggleTask(String id) => _update(
    (note) => note.copyWith(
      tasks: [
        for (final task in note.tasks)
          if (task.id == id) task.copyWith(isDone: !task.isDone) else task,
      ],
    ),
  );

  void setCategory(NoteCategory category) =>
      _update((note) => note.copyWith(category: category));

  void setTags(List<String> tags) =>
      _update((note) => note.copyWith(tags: List.unmodifiable(tags)));

  void renameSpeaker(String id, String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    _update(
      (note) => note.copyWith(
        speakers: [
          for (final speaker in note.speakers)
            if (speaker.id == id) speaker.copyWith(name: trimmed) else speaker,
        ],
      ),
    );
  }

  void _update(NoteDetail Function(NoteDetail note) change) {
    final note = state.value;
    if (note == null) return;
    state = AsyncData(change(note));
  }
}

final noteDetailControllerProvider = AsyncNotifierProvider.autoDispose
    .family<NoteDetailController, NoteDetail, String>(NoteDetailController.new);
