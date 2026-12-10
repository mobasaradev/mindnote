import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// The kit's list item: a card with a leading icon tile and a title.
class AppListItem extends StatelessWidget {
  const AppListItem({required this.iconAsset, required this.title, super.key});

  final String iconAsset;
  final String title;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppRadius.card),
      boxShadow: AppShadows.card,
    ),
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: Row(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.neutral10,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: SizedBox.square(
              dimension: 40,
              child: Center(
                child: SvgPicture.asset(iconAsset, width: 24, height: 24),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.s16),
          Expanded(
            child: Text(title, style: Theme.of(context).textTheme.labelLarge),
          ),
        ],
      ),
    ),
  );
}
