import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_shadows.dart';

/// The kit's input surface: white, hairline border, soft shadow. When
/// [focused] the border turns brand-colored and gains a glow.
class AppFieldFrame extends StatelessWidget {
  const AppFieldFrame({
    required this.child,
    this.focused = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    super.key,
  });

  final Widget child;
  final bool focused;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppRadius.field),
      border: Border.all(
        color: focused ? AppColors.brand50 : AppColors.neutral10,
      ),
      boxShadow: focused ? AppShadows.inputActive : AppShadows.input,
    ),
    child: Padding(padding: padding, child: child),
  );
}
