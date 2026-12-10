import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';
import 'package:mindnote/core/theme/app_spacing.dart';

/// White rounded card with a hairline border and soft shadow.
class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    this.borderColor = AppColors.cardBorderBrand,
    this.padding = const EdgeInsets.all(AppSpacing.cardPadding),
    this.shadows = AppShadows.card,
    super.key,
  });

  final Widget child;
  final Color borderColor;
  final EdgeInsetsGeometry padding;
  final List<BoxShadow> shadows;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppRadius.card),
      border: Border.all(color: borderColor),
      boxShadow: shadows,
    ),
    child: Padding(padding: padding, child: child),
  );
}
