import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';
import 'package:mindnote/features/notes/presentation/reader_palette.dart';
import 'package:mindnote/features/notes/presentation/widgets/highlighted_text.dart';
import 'package:mindnote/features/notes/presentation/widgets/speaker_avatar.dart';
import 'package:mindnote/features/notes/presentation/widgets/speaker_name_editor.dart';

/// One speaker turn: avatar, name (editable), timestamp and text.
class TranscriptPart extends StatefulWidget {
  const TranscriptPart({
    required this.segment,
    required this.speaker,
    required this.isPrimarySpeaker,
    required this.palette,
    required this.fontSize,
    required this.query,
    required this.onRename,
    super.key,
  });

  final TranscriptSegment segment;
  final Speaker speaker;
  final bool isPrimarySpeaker;
  final ReaderPalette palette;
  final double fontSize;
  final String query;
  final ValueChanged<String> onRename;

  @override
  State<TranscriptPart> createState() => _TranscriptPartState();
}

class _TranscriptPartState extends State<TranscriptPart> {
  bool _editing = false;

  void _rename(String name) {
    widget.onRename(name);
    setState(() => _editing = false);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final nameStyle = textTheme.labelLarge!.copyWith(
      color: widget.palette.speaker,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_editing)
          Padding(
            padding: const EdgeInsets.only(left: 48, bottom: AppSpacing.s4),
            child: SpeakerNameEditor(
              initialName: widget.speaker.name,
              onSubmitted: _rename,
            ),
          ),
        Row(
          children: [
            SpeakerAvatar(
              initials: widget.speaker.initials,
              isPrimary: widget.isPrimarySpeaker,
            ),
            const SizedBox(width: AppSpacing.s6),
            Flexible(child: Text(widget.speaker.name, style: nameStyle)),
            const SizedBox(width: AppSpacing.s6),
            InkResponse(
              onTap: () => setState(() => _editing = !_editing),
              radius: 16,
              child: SvgPicture.asset(
                AppAssets.pencilEditSmall,
                width: 16,
                height: 16,
                semanticsLabel: 'Rename ${widget.speaker.name}',
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Text('• ${widget.segment.timestamp}', style: nameStyle),
          ],
        ),
        const SizedBox(height: AppSpacing.s8),
        HighlightedText(
          text: widget.segment.text,
          query: widget.query,
          style: textTheme.bodyLarge!.copyWith(
            color: widget.palette.body,
            fontSize: widget.fontSize,
            height: 26 / 16,
          ),
        ),
      ],
    );
  }
}
