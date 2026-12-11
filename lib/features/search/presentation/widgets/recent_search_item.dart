import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// One past search: clock icon, phrase and a remove button.
class RecentSearchItem extends StatelessWidget {
  const RecentSearchItem({
    required this.phrase,
    required this.onTap,
    required this.onRemove,
    super.key,
  });

  final String phrase;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s16),
      child: Row(
        children: [
          SvgPicture.asset(AppAssets.clock, width: 24, height: 24),
          const SizedBox(width: AppSpacing.s16),
          Expanded(
            child: Text(
              phrase,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          InkResponse(
            onTap: onRemove,
            radius: 18,
            child: SvgPicture.asset(
              AppAssets.cancel,
              width: 22,
              height: 22,
              semanticsLabel: 'Remove $phrase',
            ),
          ),
        ],
      ),
    ),
  );
}
