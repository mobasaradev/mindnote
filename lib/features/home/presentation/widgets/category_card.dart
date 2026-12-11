import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_card.dart';
import 'package:mindnote/features/home/domain/category_summary.dart';
import 'package:mindnote/features/notes/presentation/note_category_style.dart';

/// Folder-style card: tinted icon tile, category name and note count.
class CategoryCard extends StatelessWidget {
  const CategoryCard({required this.summary, super.key});

  final CategorySummary summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final category = summary.category;
    return AppCard(
      borderColor: AppColors.neutral10,
      padding: const EdgeInsets.all(21),
      shadows: AppShadows.cardSubtle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: category.tint,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: SvgPicture.asset(
                category.iconAsset,
                width: 24,
                height: 24,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            category.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            '${summary.noteCount} notes',
            style: textTheme.bodySmall!.copyWith(
              color: AppColors.neutral50,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
