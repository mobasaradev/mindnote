import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/theme/app_text_styles.dart';

/// Small rounded label (Body 2xs, semibold). By default the background is
/// [color] at 10%; pass [backgroundColor] for a solid or neutral fill.
class AppTag extends StatelessWidget {
  const AppTag({
    required this.label,
    required this.color,
    this.backgroundColor,
    super.key,
  });

  final String label;
  final Color color;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: backgroundColor ?? color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(AppRadius.xs),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s8,
        vertical: AppSpacing.s4,
      ),
      child: Text(
        label,
        style: AppTextStyles.body2xs.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
