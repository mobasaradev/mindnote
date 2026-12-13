import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/notes/presentation/note_category_style.dart';

/// Selectable row in the category sheet: icon tile, name, description, radio.
class CategoryOptionTile extends StatelessWidget {
  const CategoryOptionTile({
    required this.category,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final NoteCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final radius = BorderRadius.circular(AppRadius.card);
    return Semantics(
      button: true,
      selected: selected,
      label: category.label,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: AppShadows.cardSubtle,
        ),
        child: Material(
          color: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: const BorderSide(color: AppColors.neutral10),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.s16),
                child: Row(
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: category.tint,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: SizedBox.square(
                        dimension: 40,
                        child: Center(
                          child: SvgPicture.asset(
                            category.iconAsset,
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            category.label,
                            style: textTheme.labelLarge!.copyWith(
                              color: AppColors.neutral70,
                            ),
                          ),
                          Text(
                            category.description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyMedium!.copyWith(
                              color: AppColors.neutral50,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    if (selected)
                      SvgPicture.asset(
                        AppAssets.radioSelected,
                        width: 18,
                        height: 18,
                      )
                    else
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          border: Border.fromBorderSide(
                            BorderSide(color: AppColors.neutral10),
                          ),
                        ),
                        child: SizedBox.square(dimension: 18),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
