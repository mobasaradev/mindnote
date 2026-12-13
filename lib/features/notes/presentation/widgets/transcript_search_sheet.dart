import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_bottom_sheet.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';
import 'package:mindnote/features/notes/presentation/controllers/transcript_search_controller.dart';

Future<void> showTranscriptSearchSheet(BuildContext context) =>
    showAppBottomSheet<void>(
      context,
      builder: (_) => const TranscriptSearchSheet(),
    );

/// Text to find in the transcript; matches are highlighted after Search.
class TranscriptSearchSheet extends ConsumerStatefulWidget {
  const TranscriptSearchSheet({super.key});

  @override
  ConsumerState<TranscriptSearchSheet> createState() =>
      _TranscriptSearchSheetState();
}

class _TranscriptSearchSheetState extends ConsumerState<TranscriptSearchSheet> {
  late final _controller = TextEditingController(
    text: ref.read(transcriptSearchControllerProvider),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search([String? _]) {
    ref
        .read(transcriptSearchControllerProvider.notifier)
        .search(_controller.text);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => AppSheetFrame(
    title: 'Search',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          hint: 'Search text...',
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onSubmitted: _search,
        ),
        const SizedBox(height: AppSpacing.s24),
        AppPrimaryButton(
          label: 'Search',
          leadingAsset: AppAssets.searchWhite,
          showArrow: false,
          onPressed: _search,
        ),
      ],
    ),
  );
}
