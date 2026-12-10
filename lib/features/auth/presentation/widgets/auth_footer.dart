import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// "Prompt  Action" line, e.g. "Don't have an account? Sign Up".
class AuthFooter extends StatelessWidget {
  const AuthFooter({
    required this.prompt,
    required this.actionLabel,
    required this.onAction,
    super.key,
  });

  final String prompt;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium!;
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.s4,
      children: [
        Text(prompt, style: style.copyWith(color: AppColors.neutral40)),
        InkWell(
          onTap: onAction,
          child: Text(
            actionLabel,
            style: style.copyWith(
              color: AppColors.brand50,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
