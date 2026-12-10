import 'package:mindnote/features/notes/domain/note_category.dart';

enum NoteMediaKind { audio, pages }

/// Summary of a note as shown in lists and cards.
final class NotePreview {
  const NotePreview({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.category,
    required this.updatedLabel,
    required this.metaLabel,
    required this.mediaKind,
  });

  final String id;
  final String title;
  final String excerpt;
  final NoteCategory category;

  /// Relative time, e.g. "2h ago".
  final String updatedLabel;

  /// Short detail line, e.g. "45:20 • Audio".
  final String metaLabel;
  final NoteMediaKind mediaKind;
}
