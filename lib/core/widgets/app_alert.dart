import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Dark confirmation bar with a success tick, message and close icon.
class AppAlert extends StatelessWidget {
  const AppAlert({required this.message, this.onClose, super.key});

  final String message;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.neutral80,
      borderRadius: BorderRadius.circular(AppRadius.alert),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s16,
        vertical: AppSpacing.s12,
      ),
      child: Row(
        children: [
          SvgPicture.asset(AppAssets.tickSquare, width: 20, height: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: AppColors.white),
            ),
          ),
          InkResponse(
            onTap: onClose,
            radius: 16,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s4),
              child: SvgPicture.asset(
                AppAssets.closeSmall,
                width: 7,
                height: 7,
                semanticsLabel: 'Dismiss',
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
