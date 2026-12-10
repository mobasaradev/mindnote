import 'package:mindnote/features/notes/domain/note_category.dart';

final class CategorySummary {
  const CategorySummary({required this.category, required this.noteCount});

  final NoteCategory category;
  final int noteCount;
}
