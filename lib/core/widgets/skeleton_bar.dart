import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';

/// Placeholder text line used in the kit's illustrations and loading states.
/// [widthFactor] is the fraction of the available width.
class SkeletonBar extends StatelessWidget {
  const SkeletonBar({this.widthFactor = 1, super.key});

  final double widthFactor;

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
    widthFactor: widthFactor,
    alignment: Alignment.centerLeft,
    child: const SizedBox(
      height: 12,
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.skeleton,
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.xs)),
        ),
      ),
    ),
  );
}
