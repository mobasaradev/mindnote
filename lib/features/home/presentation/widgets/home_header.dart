import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Date, greeting and settings shortcut at the top of home.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.dateLabel,
    required this.greeting,
    this.onSettings,
    super.key,
  });

  final String dateLabel;
  final String greeting;

  /// Null leaves the button inert (settings not built yet).
  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dateLabel,
                  style: textTheme.bodyMedium!.copyWith(
                    color: AppColors.neutral40,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  greeting,
                  style: textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s12),
          InkResponse(
            onTap: onSettings,
            radius: 24,
            child: SvgPicture.asset(
              AppAssets.settings,
              width: 24,
              height: 24,
              semanticsLabel: 'Settings',
            ),
          ),
        ],
      ),
    );
  }
}
