import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';

/// 18px checkbox with a trailing label (kit "CheckboxLabel").
class AppCheckboxLabel extends StatelessWidget {
  const AppCheckboxLabel({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
    checked: value,
    label: label,
    child: InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(AppRadius.checkbox),
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: value ? AppColors.brand50 : AppColors.white,
                borderRadius: BorderRadius.circular(AppRadius.checkbox),
                border: Border.all(
                  color: value ? AppColors.brand50 : AppColors.neutral10,
                ),
              ),
              child: value
                  ? Center(
                      child: SvgPicture.asset(
                        AppAssets.check,
                        width: 12,
                        height: 12,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppColors.neutral50,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
