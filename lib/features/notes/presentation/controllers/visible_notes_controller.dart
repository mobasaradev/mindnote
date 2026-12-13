import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/notes/presentation/controllers/note_filter_controller.dart';
import 'package:mindnote/features/notes/presentation/controllers/notes_controller.dart';

/// Notes after applying the selected category filter.
final visibleNotesProvider =
    Provider.autoDispose<AsyncValue<List<NotePreview>>>((ref) {
      final filter = ref.watch(noteFilterControllerProvider);
      return ref
          .watch(notesControllerProvider)
          .whenData(
            (notes) => filter == null
                ? notes
                : [
                    for (final note in notes)
                      if (note.category == filter) note,
                  ],
          );
    });
