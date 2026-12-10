import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';

/// 18px round checkbox: an empty ring, or the kit's filled check circle.
class AppCircleCheckbox extends StatelessWidget {
  const AppCircleCheckbox({required this.checked, this.onChanged, super.key});

  final bool checked;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
    checked: checked,
    child: InkResponse(
      onTap: onChanged == null ? null : () => onChanged!(!checked),
      radius: 16,
      child: SizedBox.square(
        dimension: 18,
        child: checked
            ? SvgPicture.asset(AppAssets.circleChecked)
            : const DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.fromBorderSide(
                    BorderSide(color: AppColors.neutral10),
                  ),
                ),
              ),
      ),
    ),
  );
}
