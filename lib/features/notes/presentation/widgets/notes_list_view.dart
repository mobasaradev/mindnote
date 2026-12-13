import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_card.dart';

/// Vertical list of full-width note cards. Bottom padding leaves room for the
/// assistant button that overlaps the tab bar.
class NotesListView extends StatelessWidget {
  const NotesListView({required this.notes, super.key});

  final List<NotePreview> notes;

  @override
  Widget build(BuildContext context) => ListView.separated(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.screenPadding,
      AppSpacing.s24,
      AppSpacing.screenPadding,
      AppSpacing.s48 + AppSpacing.s16,
    ),
    itemCount: notes.length,
    separatorBuilder: (context, index) =>
        const SizedBox(height: AppSpacing.s12),
    itemBuilder: (context, index) => NoteCard(
      note: notes[index],
      onTap: () => context.push(AppRoutes.noteDetailsFor(notes[index].id)),
    ),
  );
}
