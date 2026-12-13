import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_tag.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';

/// Title with date, duration and urgency below it.
class NoteDetailsHeader extends StatelessWidget {
  const NoteDetailsHeader({required this.note, super.key});

  final NoteDetail note;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final meta = textTheme.bodyMedium!.copyWith(color: AppColors.neutral40);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          note.title,
          style: textTheme.headlineMedium!.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.s12),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SvgPicture.asset(AppAssets.calendar, width: 18, height: 18),
            Text(note.dateLabel, style: meta),
            Text('•', style: meta),
            SvgPicture.asset(AppAssets.clock, width: 18, height: 18),
            Text(note.durationLabel, style: meta),
            if (note.isUrgent) ...[
              Text('•', style: meta),
              AppTag(
                label: 'URGENT',
                color: AppColors.destructive,
                backgroundColor: AppColors.destructive.withValues(alpha: 0.15),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
