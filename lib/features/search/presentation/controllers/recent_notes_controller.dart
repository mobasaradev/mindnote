import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/search/data/search_repository_provider.dart';

final recentNotesProvider = FutureProvider.autoDispose<List<NotePreview>>((
  ref,
) async {
  final result = await ref.watch(searchRepositoryProvider).recentNotes();
  return switch (result) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };
});
