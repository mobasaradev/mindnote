import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// Top row of the welcome flow with a trailing "Skip". Keeps its height when
/// Skip is hidden so the layout does not jump on the last page.
class WelcomeTopBar extends StatelessWidget {
  const WelcomeTopBar({
    required this.showSkip,
    required this.onSkip,
    super.key,
  });

  final bool showSkip;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: Align(
      alignment: Alignment.centerRight,
      child: showSkip
          ? TextButton(
              onPressed: onSkip,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.neutral50,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s20,
                  vertical: AppSpacing.s8,
                ),
                textStyle: Theme.of(context).textTheme.bodySmall,
              ),
              child: const Text('Skip'),
            )
          : null,
    ),
  );
}
