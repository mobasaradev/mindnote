import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';
import 'package:mindnote/core/widgets/app_slider.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';

/// Audio player card. Playback is not built yet: the play button is inert and
/// the slider is fixed.
class NotePlayerCard extends StatelessWidget {
  const NotePlayerCard({required this.note, super.key});

  final NoteDetail note;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      borderColor: AppColors.neutral10,
      padding: const EdgeInsets.all(21),
      shadows: AppShadows.cardSubtle,
      child: Column(
        children: [
          Row(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.neutral10,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.s12),
                  child: SvgPicture.asset(
                    AppAssets.audioWavePlayer,
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      note.recordingTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall!.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      note.playbackLabel,
                      style: textTheme.bodyMedium!.copyWith(
                        color: AppColors.neutral30,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s12),
              // TODO(playback): play and pause.
              Semantics(
                button: true,
                label: 'Play recording',
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                    boxShadow: AppShadows.primaryButton,
                  ),
                  child: SizedBox.square(
                    dimension: 42,
                    child: Center(
                      child: SvgPicture.asset(
                        AppAssets.play,
                        width: 18,
                        height: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s16),
          AppSlider(
            value: note.progress,
            startLabel: note.elapsedLabel,
            endLabel: note.remainingLabel,
            semanticLabel: 'Playback position',
          ),
        ],
      ),
    );
  }
}
