import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/theme/app_text_styles.dart';
import 'package:mindnote/core/widgets/app_bottom_sheet.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_slider.dart';
import 'package:mindnote/core/widgets/filter_toggle.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/notes/domain/reader_settings.dart';
import 'package:mindnote/features/notes/presentation/controllers/transcript_reader_controller.dart';

Future<void> showReaderSettingsSheet(BuildContext context) =>
    showAppBottomSheet<void>(
      context,
      builder: (_) => const ReaderSettingsSheet(),
    );

/// Font size and theme of the transcript reader. Edits a draft; Confirm
/// applies it.
class ReaderSettingsSheet extends ConsumerStatefulWidget {
  const ReaderSettingsSheet({super.key});

  @override
  ConsumerState<ReaderSettingsSheet> createState() =>
      _ReaderSettingsSheetState();
}

class _ReaderSettingsSheetState extends ConsumerState<ReaderSettingsSheet> {
  late ReaderSettings _draft = ref.read(transcriptReaderControllerProvider);

  void _confirm() {
    ref.read(transcriptReaderControllerProvider.notifier).apply(_draft);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => AppSheetFrame(
    title: 'Settings',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeading(title: 'FONT SIZE', muted: true),
        const SizedBox(height: AppSpacing.s12),
        AppSlider(
          value: _draft.textSize,
          onChanged: (value) =>
              setState(() => _draft = _draft.copyWith(textSize: value)),
          startLabel: 'aA',
          endLabel: 'aA',
          startStyle: AppTextStyles.body2xs.copyWith(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).textTheme.bodyMedium!.color,
          ),
          semanticLabel: 'Font size',
        ),
        const SizedBox(height: AppSpacing.s24),
        const SectionHeading(title: 'THEME', muted: true),
        const SizedBox(height: AppSpacing.s12),
        Row(
          children: [
            for (final theme in ReaderTheme.values) ...[
              if (theme != ReaderTheme.values.first)
                const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: FilterToggle(
                  label: theme.label,
                  showCheckbox: true,
                  selected: _draft.theme == theme,
                  onTap: () =>
                      setState(() => _draft = _draft.copyWith(theme: theme)),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.s24),
        AppPrimaryButton(
          label: 'Confirm',
          leadingAsset: AppAssets.tickWhite,
          showArrow: false,
          onPressed: _confirm,
        ),
      ],
    ),
  );
}
