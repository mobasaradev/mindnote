import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/skeleton_bar.dart';
import 'package:mindnote/features/welcome/presentation/widgets/task_check_circle.dart';

/// A task marker followed by skeleton text lines. [dimmed] fades the lines
/// (used for completed tasks).
class SkeletonTaskRow extends StatelessWidget {
  const SkeletonTaskRow({
    required this.lineWidthFactors,
    this.checked = false,
    this.dimmed = false,
    super.key,
  });

  final List<double> lineWidthFactors;
  final bool checked;
  final bool dimmed;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TaskCheckCircle(checked: checked),
      const SizedBox(width: AppSpacing.s16),
      Expanded(
        child: Opacity(
          opacity: dimmed ? 0.4 : 1,
          child: ConstrainedBox(
            // A single line is vertically centered against the 24px marker.
            constraints: const BoxConstraints(minHeight: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < lineWidthFactors.length; i++) ...[
                  if (i > 0) const SizedBox(height: AppSpacing.s8),
                  SkeletonBar(widthFactor: lineWidthFactors[i]),
                ],
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
