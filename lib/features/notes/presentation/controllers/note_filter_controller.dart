import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';

/// The category chosen in the Notes filter row; null means "All Notes".
class NoteFilterController extends AutoDisposeNotifier<NoteCategory?> {
  @override
  NoteCategory? build() => null;

  void select(NoteCategory? category) => state = category;
}

final noteFilterControllerProvider =
    AutoDisposeNotifierProvider<NoteFilterController, NoteCategory?>(
      NoteFilterController.new,
    );
