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
    super.key,
  });

  final Widget child;
  final Color borderColor;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppRadius.card),
      border: Border.all(color: borderColor),
      boxShadow: AppShadows.card,
    ),
    child: Padding(padding: padding, child: child),
  );
}
