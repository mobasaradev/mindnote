import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/search/presentation/controllers/recent_notes_controller.dart';
import 'package:mindnote/features/search/presentation/widgets/note_list_item.dart';

/// "Recent Notes" suggestions. Hidden while loading, on error, or when empty:
/// they are a convenience, not the point of the screen.
class RecentNotesSection extends ConsumerWidget {
  const RecentNotesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(recentNotesProvider).value ?? const [];
    if (notes.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeading(title: 'Recent Notes', muted: true),
        const SizedBox(height: AppSpacing.s16),
        for (var i = 0; i < notes.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSpacing.s12),
          NoteListItem(note: notes[i]),
        ],
      ],
    );
  }
}
