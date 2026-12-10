import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Sparkle icon tile with a bold accent title, heading the kit's cards.
class IllustrationCardHeader extends StatelessWidget {
  const IllustrationCardHeader({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s6),
          child: SvgPicture.asset(AppAssets.sparkle, width: 16, height: 16),
        ),
      ),
      const SizedBox(width: AppSpacing.s8),
      Text(
        title,
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          color: AppColors.accent,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}
