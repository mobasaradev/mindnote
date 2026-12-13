import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_bottom_sheet.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/notes/presentation/controllers/note_detail_controller.dart';
import 'package:mindnote/features/notes/presentation/widgets/note_label_chip.dart';

Future<void> showManageTagsSheet(
  BuildContext context, {
  required String noteId,
}) => showAppBottomSheet<void>(
  context,
  builder: (_) => ManageTagsSheet(noteId: noteId),
);

/// Remove current tags, add suggested ones or type new ones. Edits a draft;
/// Save applies it.
class ManageTagsSheet extends ConsumerStatefulWidget {
  const ManageTagsSheet({required this.noteId, super.key});

  final String noteId;

  @override
  ConsumerState<ManageTagsSheet> createState() => _ManageTagsSheetState();
}

class _ManageTagsSheetState extends ConsumerState<ManageTagsSheet> {
  final _input = TextEditingController();
  late final List<String> _suggested = ref
      .read(noteDetailControllerProvider(widget.noteId))
      .requireValue
      .suggestedTags;
  late List<String> _tags = [
    ...ref.read(noteDetailControllerProvider(widget.noteId)).requireValue.tags,
  ];

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _add(String tag) {
    final value = tag.trim().toUpperCase();
    if (value.isEmpty || _tags.contains(value)) return;
    setState(() => _tags = [..._tags, value]);
  }

  void _addTyped(String text) {
    text.split(',').forEach(_add);
    _input.clear();
  }

  void _save() {
    // Include a tag that was typed but not submitted yet.
    _addTyped(_input.text);
    ref
        .read(noteDetailControllerProvider(widget.noteId).notifier)
        .setTags(_tags);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final available = [
      for (final tag in _suggested)
        if (!_tags.contains(tag)) tag,
    ];
    return AppSheetFrame(
      title: 'Manage Tags',
      actionLabel: 'Save',
      onAction: _save,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeading(title: 'TAGS', muted: true),
          const SizedBox(height: AppSpacing.s12),
          Wrap(
            spacing: AppSpacing.s10,
            runSpacing: AppSpacing.s10,
            children: [
              for (final tag in _tags)
                NoteLabelChip(
                  label: tag,
                  color: AppColors.neutral50,
                  background: AppColors.neutral10,
                  trailingAsset: AppAssets.tagRemove,
                  onTap: () => setState(() => _tags.remove(tag)),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),
          const SectionHeading(title: 'SUGGESTED TAGS', muted: true),
          const SizedBox(height: AppSpacing.s12),
          Wrap(
            spacing: AppSpacing.s10,
            runSpacing: AppSpacing.s10,
            children: [
              for (final tag in available)
                NoteLabelChip(
                  label: tag,
                  color: AppColors.neutral50,
                  background: AppColors.neutral10,
                  trailingAsset: AppAssets.tagAdd,
                  onTap: () => _add(tag),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),
          const SectionHeading(title: 'ADD NEW', muted: true),
          const SizedBox(height: AppSpacing.s12),
          AppTextField(
            hint: 'Add tags, comma separated',
            controller: _input,
            textInputAction: TextInputAction.done,
            onSubmitted: _addTyped,
          ),
        ],
      ),
    );
  }
}
