import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/search/domain/search_filters.dart';
import 'package:mindnote/features/search/domain/search_repository.dart';
import 'package:mindnote/features/search/domain/search_result.dart';

/// Fixed sample content so the UI can be built before notes are stored.
/// A result matches when any word of the query appears in its title or
/// excerpt; filters are ignored. Replace with a Drift-backed repository.
class SampleSearchRepository implements SearchRepository {
  const SampleSearchRepository();

  static const _results = [
    SearchResult(
      id: 'r1',
      title: 'Project Alpha: Initial Briefing',
      dateLabel: 'Oct 12',
      excerpt:
          'Discussed the core objectives for Project Alpha. Key stakeholders '
          'agreed on the Q4 timeline and budget adjustment.',
      tags: [ResultTag('Work', highlighted: true), ResultTag('Meeting')],
    ),
    SearchResult(
      id: 'r2',
      title: 'Brainstorming: Alpha Features',
      dateLabel: 'Oct 10',
      excerpt:
          'List of potential features for the Alpha release including user '
          'authentication and real-time profile syncing',
      tags: [ResultTag('Work', highlighted: true), ResultTag('Draft')],
    ),
    SearchResult(
      id: 'r3',
      title: 'Alpha Team Sync',
      dateLabel: 'Oct 08',
      excerpt:
          'Weekly sync regarding the progress of Project Alpha. Sarah '
          'highlighted the blockers in the frontend performance.',
      tags: [ResultTag('Work', highlighted: true)],
    ),
    SearchResult(
      id: 'r4',
      title: 'Meeting with Alpha Partners',
      dateLabel: 'Sept 28',
      excerpt:
          'External meeting showcase the progress on Alpha modules. Feedback '
          'was generally positive and we can move to the next phase.',
      tags: [ResultTag('External')],
    ),
  ];

  @override
  Future<Result<List<String>>> recentSearches() async => const Ok([
    'Q3 strategy alignment',
    'biology lecture 4 notes',
    'brainstorming session on UX',
  ]);

  @override
  Future<Result<List<NotePreview>>> recentNotes() async => const Ok([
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
      updatedLabel: '2h ago',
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
      updatedLabel: '1d ago',
      metaLabel: '30:10 • Audio',
      mediaKind: NoteMediaKind.audio,
    ),
  ]);

  @override
  Future<Result<List<SearchResult>>> search(
    String query,
    SearchFilters filters,
  ) async {
    final terms = query
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((term) => term.isNotEmpty)
        .toList();
    return Ok([
      for (final result in _results)
        if (terms.any(
          (term) =>
              result.title.toLowerCase().contains(term) ||
              result.excerpt.toLowerCase().contains(term),
        ))
          result,
    ]);
  }
}
