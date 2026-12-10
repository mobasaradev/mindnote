import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';

/// 24px task marker: an empty ring, or a filled accent circle with a check.
class TaskCheckCircle extends StatelessWidget {
  const TaskCheckCircle({this.checked = false, super.key});

  final bool checked;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 24,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: checked ? AppColors.accent : null,
        shape: BoxShape.circle,
        border: checked
            ? null
            : Border.all(color: AppColors.skeleton, width: 2),
      ),
      child: checked
          ? Center(
              child: SvgPicture.asset(AppAssets.check, width: 14, height: 14),
            )
          : null,
    ),
  );
}
