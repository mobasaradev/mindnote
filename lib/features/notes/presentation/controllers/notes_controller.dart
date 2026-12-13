import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/data/notes_repository_provider.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';

/// Loads every note for the Notes tab.
class NotesController extends AutoDisposeAsyncNotifier<List<NotePreview>> {
  @override
  Future<List<NotePreview>> build() async {
    final result = await ref.watch(notesRepositoryProvider).loadAll();
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }
}

final notesControllerProvider =
    AutoDisposeAsyncNotifierProvider<NotesController, List<NotePreview>>(
      NotesController.new,
    );
