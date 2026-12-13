import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';
import 'package:mindnote/features/notes/presentation/widgets/read_transcript_button.dart';
import 'package:mindnote/features/notes/presentation/widgets/speaker_avatar.dart';

/// "Full Transcript" heading with the first lines of the transcript and a
/// button that opens the reader.
class TranscriptPreviewCard extends StatelessWidget {
  const TranscriptPreviewCard({
    required this.note,
    required this.onRead,
    super.key,
  });

  final NoteDetail note;
  final VoidCallback onRead;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final first = note.segments.first;
    final speaker = note.speakerOf(first);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeading(title: 'Full Transcript'),
        const SizedBox(height: AppSpacing.s12),
        AppCard(
          borderColor: AppColors.neutral10,
          padding: const EdgeInsets.all(21),
          shadows: AppShadows.cardSubtle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SpeakerAvatar(
                    initials: speaker.initials,
                    isPrimary: note.speakers.first.id == speaker.id,
                  ),
                  const SizedBox(width: AppSpacing.s12),
                  Flexible(
                    child: Text(
                      '${speaker.name} • ${first.timestamp}',
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelLarge!.copyWith(
                        color: AppColors.neutral50,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s8),
              Text(
                first.text,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium!.copyWith(
                  color: AppColors.neutral50,
                ),
              ),
              const SizedBox(height: AppSpacing.s16),
              ReadTranscriptButton(onPressed: onRead),
            ],
          ),
        ),
      ],
    );
  }
}
