import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// "—— OR ——" separator between the form and social sign-in options.
class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.s32),
    child: Row(
      children: [
        const Expanded(child: Divider(color: AppColors.neutral20)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Text(
            'OR',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: AppColors.neutral40),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.neutral20)),
      ],
    ),
  );
}
