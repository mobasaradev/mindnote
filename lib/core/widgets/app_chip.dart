import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Small status chip: tinted background, optional leading icon, bold label.
class AppChip extends StatelessWidget {
  const AppChip({
    required this.label,
    required this.color,
    this.leadingAsset,
    super.key,
  });

  final String label;

  /// Label color; the background is this color at 15%.
  final Color color;
  final String? leadingAsset;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.15),
      borderRadius: BorderRadius.circular(AppRadius.xs),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: AppSpacing.s6,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leadingAsset != null) ...[
            SvgPicture.asset(leadingAsset!, width: 16, height: 16),
            const SizedBox(width: AppSpacing.s6),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    ),
  );
}
