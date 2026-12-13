import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_filter_pill.dart';

/// Horizontally scrolling "All Notes" + category pills.
class NoteFilterBar extends StatelessWidget {
  const NoteFilterBar({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  /// Order shown in the kit.
  static const categories = [
    NoteCategory.work,
    NoteCategory.personal,
    NoteCategory.ideas,
    NoteCategory.university,
  ];

  final NoteCategory? selected;
  final ValueChanged<NoteCategory?> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
    child: Row(
      children: [
        NoteFilterPill(
          label: 'All Notes',
          selected: selected == null,
          onTap: () => onSelected(null),
        ),
        for (final category in categories) ...[
          const SizedBox(width: 10),
          NoteFilterPill(
            label: category.label,
            selected: selected == category,
            onTap: () => onSelected(category),
          ),
        ],
      ],
    ),
  );
}
