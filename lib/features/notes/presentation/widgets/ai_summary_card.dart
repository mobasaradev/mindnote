import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';

/// "AI Summary" card with one bullet per key point.
class AiSummaryCard extends StatelessWidget {
  const AiSummaryCard({required this.points, super.key});

  final List<String> points;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      borderColor: AppColors.neutral10,
      padding: const EdgeInsets.all(21),
      shadows: AppShadows.cardSubtle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.brand50,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: SvgPicture.asset(
                    AppAssets.aiSparkles,
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Text(
                'AI Summary',
                style: textTheme.titleSmall!.copyWith(
                  color: AppColors.brand50,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s16),
          for (var i = 0; i < points.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.s16),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Row(
                children: [
                  SvgPicture.asset(AppAssets.dot, width: 6, height: 6),
                  const SizedBox(width: AppSpacing.s12),
                  Expanded(
                    child: Text(
                      points[i],
                      style: textTheme.bodyMedium!.copyWith(
                        color: AppColors.neutral50,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
