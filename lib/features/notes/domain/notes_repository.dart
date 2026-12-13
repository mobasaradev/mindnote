import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';

abstract interface class NotesRepository {
  /// All notes, newest first.
  Future<Result<List<NotePreview>>> loadAll();
}
