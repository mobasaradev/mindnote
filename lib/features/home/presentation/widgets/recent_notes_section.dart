import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_card.dart';

/// "Recent Notes": a heading and a horizontally scrolling row of note cards.
class RecentNotesSection extends StatelessWidget {
  const RecentNotesSection({required this.notes, super.key});

  final List<NotePreview> notes;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
        child: SectionHeading(title: 'Recent Notes', actionLabel: 'View all'),
      ),
      const SizedBox(height: AppSpacing.s16),
      SizedBox(
        height: 180,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPadding,
          ),
          itemCount: notes.length,
          separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s24),
          itemBuilder: (context, index) => NoteCard(
            note: notes[index],
            width: 280,
            onTap: () =>
                context.push(AppRoutes.noteDetailsFor(notes[index].id)),
          ),
        ),
      ),
    ],
  );
}
