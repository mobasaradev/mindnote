import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_progress_bar.dart';

/// Current step, a progress bar and its stage and percentage.
class ProcessingProgress extends StatelessWidget {
  const ProcessingProgress({
    required this.step,
    required this.stage,
    required this.progress,
    super.key,
  });

  final String step;
  final String stage;

  /// 0 to 1.
  final double progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final muted = textTheme.bodyMedium!.copyWith(
      color: AppColors.neutral30,
      fontWeight: FontWeight.w600,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppAssets.refresh, width: 24, height: 24),
            const SizedBox(width: AppSpacing.s4),
            Flexible(
              child: Text(
                step,
                style: textTheme.labelLarge!.copyWith(color: AppColors.brand50),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s16),
        AppProgressBar(value: progress),
        const SizedBox(height: AppSpacing.s4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(stage, style: muted),
            Text('${(progress * 100).round()}%', style: muted),
          ],
        ),
      ],
    );
  }
}
