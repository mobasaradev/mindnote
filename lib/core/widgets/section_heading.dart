import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';

/// Section title with an optional trailing text action (kit "SectionHeading").
/// [muted] is the small gray style used on search screens; the default is the
/// bold style used on home.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    required this.title,
    this.actionLabel,
    this.onAction,
    this.muted = false,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final titleStyle = muted
        ? textTheme.bodyMedium!.copyWith(
            color: AppColors.neutral40,
            fontWeight: FontWeight.w600,
          )
        : textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w700);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Semantics(header: true, child: Text(title, style: titleStyle)),
        ),
        if (actionLabel != null)
          InkWell(
            onTap: onAction,
            child: Text(
              actionLabel!,
              style: textTheme.bodySmall!.copyWith(
                color: AppColors.brand50,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }
}
