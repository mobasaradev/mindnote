import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/notes/domain/notes_repository.dart';

/// Fixed sample notes so the UI can be built before notes are stored.
/// Replace with a Drift-backed repository when notes exist.
class SampleNotesRepository implements NotesRepository {
  const SampleNotesRepository();

  @override
  Future<Result<List<NotePreview>>> loadAll() async => const Ok([
    NotePreview(
      id: 'n1',
      title: 'Q3 Marketing Strategy',
      excerpt:
          'Discussed budget allocation for social media ads and influencer. '
          'Comparing with previous quarter, the budget cut',
      category: NoteCategory.work,
      updatedLabel: '2h ago',
      metaLabel: '45:20 • Audio',
      mediaKind: NoteMediaKind.audio,
    ),
    NotePreview(
      id: 'n2',
      title: 'UX Design Lecture',
      excerpt:
          'Key principles of accessibility and color contrast. Modern design '
          'and UX shape the product',
      category: NoteCategory.university,
      updatedLabel: 'Yesterday',
      metaLabel: '12 pages • Audio',
      mediaKind: NoteMediaKind.pages,
    ),
    NotePreview(
      id: 'n3',
      title: 'Product Sync',
      excerpt:
          'We discussed the new roadmap and the upcoming Q4 goals. Key '
          'stakeholders agreed to provide',
      category: NoteCategory.work,
      updatedLabel: 'Oct 5',
      metaLabel: '12 pages • Audio',
      mediaKind: NoteMediaKind.pages,
    ),
    NotePreview(
      id: 'n4',
      title: 'UX Design Lecture',
      excerpt: 'Key principles of accessibility and color contrast. Professor',
      category: NoteCategory.university,
      updatedLabel: '2h ago',
      metaLabel: '12 pages • Audio',
      mediaKind: NoteMediaKind.pages,
      status: NoteStatus.summaryReady,
    ),
  ]);
}
