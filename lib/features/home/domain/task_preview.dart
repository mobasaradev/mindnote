enum TaskPriority { urgent, medium, low }

/// A task extracted from a note, as shown on home.
final class TaskPreview {
  const TaskPreview({
    required this.id,
    required this.title,
    required this.noteTitle,
    required this.dueLabel,
    required this.priority,
    this.isDone = false,
  });

  final String id;
  final String title;

  /// Title of the note the task came from.
  final String noteTitle;
  final String dueLabel;
  final TaskPriority priority;
  final bool isDone;

  TaskPreview copyWith({bool? isDone}) => TaskPreview(
    id: id,
    title: title,
    noteTitle: noteTitle,
    dueLabel: dueLabel,
    priority: priority,
    isDone: isDone ?? this.isDone,
  );
}
