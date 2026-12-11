import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Selectable pill in the filter sheet. With [showCheckbox] it shows a
/// checkbox (multi-select); without, the whole pill turns brand-colored when
/// [selected] (single-select).
class FilterToggle extends StatelessWidget {
  const FilterToggle({
    required this.label,
    required this.selected,
    required this.onTap,
    this.showCheckbox = false,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool showCheckbox;

  @override
  Widget build(BuildContext context) {
    final filled = selected && !showCheckbox;
    final background = filled ? AppColors.brand50 : AppColors.neutral5;
    final border = filled ? AppColors.brand50 : AppColors.neutral10;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          side: BorderSide(color: border),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: AppSpacing.s8,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showCheckbox) ...[
                    _Box(checked: selected),
                    const SizedBox(width: AppSpacing.s8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: filled ? AppColors.white : AppColors.neutral60,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.checked});

  final bool checked;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 18,
    child: checked
        ? SvgPicture.asset(AppAssets.checkboxChecked)
        : DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppRadius.checkbox),
              border: Border.all(color: AppColors.neutral10),
            ),
          ),
  );
}
