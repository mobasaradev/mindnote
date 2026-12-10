import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';

/// White background with the kit's soft brand glow (a blurred 600px circle at
/// the center). Used behind welcome and splash screens.
class AppBackdrop extends StatelessWidget {
  const AppBackdrop({required this.child, this.background, super.key});

  final Widget child;

  /// Optional layer drawn between the white base and the glow.
  final Widget? background;

  static const double _glowSize = 600;
  static const double _glowBlurSigma = 30;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.white,
    child: Stack(
      fit: StackFit.expand,
      children: [
        ?background,
        ExcludeSemantics(
          child: RepaintBoundary(
            child: OverflowBox(
              minWidth: _glowSize,
              maxWidth: _glowSize,
              minHeight: _glowSize,
              maxHeight: _glowSize,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                  sigmaX: _glowBlurSigma,
                  sigmaY: _glowBlurSigma,
                ),
                child: const SizedBox(
                  width: _glowSize,
                  height: _glowSize,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.brandGlow,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    ),
  );
}
