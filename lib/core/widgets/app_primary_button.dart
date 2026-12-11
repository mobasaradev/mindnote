import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// The kit's primary call-to-action: brand gradient, glow, label and arrow.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    required this.label,
    required this.onPressed,
    this.showArrow = true,
    this.leadingAsset,
    this.compact = false,
    super.key,
  });

  final String label;

  /// Null leaves the button inert (screens not wired up yet).
  final VoidCallback? onPressed;
  final bool showArrow;
  final String? leadingAsset;

  /// The kit's small size: smaller radius, padding and text.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final textStyle = (compact ? textTheme.labelLarge! : textTheme.titleMedium!)
        .copyWith(color: AppColors.white, fontWeight: FontWeight.w600);
    final radius = BorderRadius.circular(compact ? AppRadius.sm : AppRadius.md);
    final iconSize = compact ? 18.0 : 24.0;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: AppShadows.primaryButton,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: radius,
          ),
          child: InkWell(
            onTap: onPressed,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 22,
                vertical: compact ? 10 : 15,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (leadingAsset != null) ...[
                    SvgPicture.asset(
                      leadingAsset!,
                      width: iconSize,
                      height: iconSize,
                    ),
                    const SizedBox(width: AppSpacing.s8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      style: textStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (showArrow) ...[
                    const SizedBox(width: AppSpacing.s8),
                    SvgPicture.asset(
                      AppAssets.arrowRight,
                      width: iconSize,
                      height: iconSize,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
