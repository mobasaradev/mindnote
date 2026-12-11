import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_tag.dart';
import 'package:mindnote/features/search/domain/search_result.dart';

/// One search hit: title and date, excerpt and tags.
class SearchResultItem extends StatelessWidget {
  const SearchResultItem({required this.result, super.key});

  final SearchResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                result.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelLarge!.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Text(
              result.dateLabel,
              style: textTheme.bodyMedium!.copyWith(color: AppColors.neutral30),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
          child: Text(
            result.excerpt,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodyMedium!.copyWith(color: AppColors.neutral50),
          ),
        ),
        if (result.tags.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s4),
            child: Wrap(
              spacing: AppSpacing.s8,
              runSpacing: AppSpacing.s4,
              children: [
                for (final tag in result.tags)
                  tag.highlighted
                      ? AppTag(label: tag.label, color: AppColors.brand50)
                      : AppTag(
                          label: tag.label,
                          color: AppColors.neutral50,
                          backgroundColor: AppColors.neutral10,
                        ),
              ],
            ),
          ),
      ],
    );
  }
}
