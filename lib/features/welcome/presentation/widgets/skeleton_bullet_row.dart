import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/skeleton_bar.dart';

/// A bullet dot followed by skeleton text lines. [lineWidthFactors] has one
/// entry per line.
class SkeletonBulletRow extends StatelessWidget {
  const SkeletonBulletRow({required this.lineWidthFactors, super.key});

  final List<double> lineWidthFactors;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Padding(
        // Aligns the dot with the middle of the first 12px line.
        padding: EdgeInsets.only(top: 3),
        child: SizedBox.square(
          dimension: 6,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.skeleton,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
      const SizedBox(width: AppSpacing.s12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < lineWidthFactors.length; i++) ...[
              if (i > 0) const SizedBox(height: AppSpacing.s8),
              SkeletonBar(widthFactor: lineWidthFactors[i]),
            ],
          ],
        ),
      ),
    ],
  );
}
