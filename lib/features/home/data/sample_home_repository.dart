import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/home/domain/category_summary.dart';
import 'package:mindnote/features/home/domain/home_content.dart';
import 'package:mindnote/features/home/domain/home_repository.dart';
import 'package:mindnote/features/home/domain/task_preview.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';

/// Fixed sample content so the UI can be built before notes are stored.
/// Replace with a Drift-backed repository when notes exist.
class SampleHomeRepository implements HomeRepository {
  const SampleHomeRepository();

  @override
  Future<Result<HomeContent>> load() async => const Ok(
    HomeContent(
      dateLabel: 'Monday , 12 Oct',
      greeting: 'Good Morning, Brian',
      recentNotes: [
        NotePreview(
          id: 'n1',
          title: 'Q3 Marketing Strategy',
          excerpt:
              'Discussed budget allocation for social media ads and '
              'influencer. Comparing with previous quarter, the budget cut',
          category: NoteCategory.work,
          updatedLabel: '2h ago',
          metaLabel: '45:20 • Audio',
          mediaKind: NoteMediaKind.audio,
        ),
        NotePreview(
          id: 'n2',
          title: 'UX Design Lecture',
          excerpt:
              'Key principles of accessibility and color contrast. Modern '
              'design and UX shape the product',
          category: NoteCategory.university,
          updatedLabel: '2h ago',
          metaLabel: '12 pages • Audio',
          mediaKind: NoteMediaKind.pages,
        ),
      ],
      tasks: [
        TaskPreview(
          id: 't1',
          title: 'Update Q4 hiring projection for engineering',
          noteTitle: 'Executive Sync',
          dueLabel: 'Due Today',
          priority: TaskPriority.urgent,
        ),
        TaskPreview(
          id: 't2',
          title: 'Review user interview transcript from Monday',
          noteTitle: 'Research Debrief',
          dueLabel: 'Due Today',
          priority: TaskPriority.medium,
        ),
        TaskPreview(
          id: 't3',
          title: 'Send follow-up deck to investors',
          noteTitle: 'Fundraising Prep',
          dueLabel: 'Due Today',
          priority: TaskPriority.low,
          isDone: true,
        ),
      ],
      categories: [
        CategorySummary(category: NoteCategory.work, noteCount: 12),
        CategorySummary(category: NoteCategory.university, noteCount: 24),
        CategorySummary(category: NoteCategory.ideas, noteCount: 8),
        CategorySummary(category: NoteCategory.personal, noteCount: 156),
      ],
    ),
  );
}
