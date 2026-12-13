import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_bottom_sheet.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/presentation/controllers/note_detail_controller.dart';
import 'package:mindnote/features/notes/presentation/widgets/add_category_sheet.dart';
import 'package:mindnote/features/notes/presentation/widgets/add_category_tile.dart';
import 'package:mindnote/features/notes/presentation/widgets/category_option_tile.dart';

Future<void> showCategorySheet(
  BuildContext context, {
  required String noteId,
}) => showAppBottomSheet<void>(
  context,
  builder: (_) => CategorySheet(noteId: noteId),
);

/// Pick one category for a note. Edits a draft; Save applies it.
class CategorySheet extends ConsumerStatefulWidget {
  const CategorySheet({required this.noteId, super.key});

  final String noteId;

  @override
  ConsumerState<CategorySheet> createState() => _CategorySheetState();
}

class _CategorySheetState extends ConsumerState<CategorySheet> {
  /// Order shown in the kit.
  static const _options = [
    NoteCategory.work,
    NoteCategory.ideas,
    NoteCategory.university,
    NoteCategory.personal,
  ];

  late NoteCategory _selected = ref
      .read(noteDetailControllerProvider(widget.noteId))
      .requireValue
      .category;

  void _save() {
    ref
        .read(noteDetailControllerProvider(widget.noteId).notifier)
        .setCategory(_selected);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => AppSheetFrame(
    title: 'Category',
    actionLabel: 'Save',
    onAction: _save,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final category in _options) ...[
          CategoryOptionTile(
            category: category,
            selected: _selected == category,
            onTap: () => setState(() => _selected = category),
          ),
          const SizedBox(height: AppSpacing.s24),
        ],
        AddCategoryTile(onTap: () => showAddCategorySheet(context)),
      ],
    ),
  );
}
