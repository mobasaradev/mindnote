import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';
import 'package:mindnote/core/widgets/app_tag.dart';
import 'package:mindnote/features/notes/domain/note_preview.dart';
import 'package:mindnote/features/notes/presentation/note_category_style.dart';

/// 180px-high card for a note: tag, time, title, excerpt, meta. Fixed [width]
/// in horizontal carousels; fills the available width when null (lists).
class NoteCard extends StatelessWidget {
  const NoteCard({required this.note, this.width, this.onTap, super.key});

  final NotePreview note;
  final double? width;

  /// Null leaves the card inert.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = textTheme.bodyMedium!.copyWith(color: AppColors.neutral30);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: width,
        height: 180,
        child: AppCard(
          borderColor: AppColors.neutral10,
          padding: const EdgeInsets.all(21),
          shadows: AppShadows.cardSubtle,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (note.status case final status?)
                        AppTag(label: status.label, color: AppColors.brand50)
                      else
                        AppTag(
                          label: note.category.label,
                          color: note.category.color,
                        ),
                      Text(note.updatedLabel, style: muted),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  Text(
                    note.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  Text(
                    note.excerpt,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium!.copyWith(
                      color: AppColors.neutral50,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  SvgPicture.asset(
                    note.mediaKind == NoteMediaKind.audio
                        ? AppAssets.audioWave
                        : AppAssets.notePages,
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: AppSpacing.s4),
                  Flexible(
                    child: Text(
                      note.metaLabel,
                      overflow: TextOverflow.ellipsis,
                      style: muted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
