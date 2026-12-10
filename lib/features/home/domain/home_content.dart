import 'package:mindnote/features/home/domain/category_summary.dart';
import 'package:mindnote/features/home/domain/task_preview.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';

/// Everything the home screen shows.
final class HomeContent {
  const HomeContent({
    required this.dateLabel,
    required this.greeting,
    required this.recentNotes,
    required this.tasks,
    required this.categories,
  });

  final String dateLabel;
  final String greeting;
  final List<NotePreview> recentNotes;
  final List<TaskPreview> tasks;
  final List<CategorySummary> categories;

  bool get isEmpty =>
      recentNotes.isEmpty && tasks.isEmpty && categories.isEmpty;

  HomeContent copyWith({List<TaskPreview>? tasks}) => HomeContent(
    dateLabel: dateLabel,
    greeting: greeting,
    recentNotes: recentNotes,
    tasks: tasks ?? this.tasks,
    categories: categories,
  );
}
