import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';

abstract final class AppShadows {
  /// Soft card shadow (0 1 10, black 5%).
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 10),
  ];

  /// Glow under the primary button (0 4 20, brand 45%).
  static const List<BoxShadow> primaryButton = [
    BoxShadow(
      color: AppColors.brandShadow,
      offset: Offset(0, 4),
      blurRadius: 20,
    ),
  ];

  /// Resting text field shadow (0 1 3, black 5%).
  static const List<BoxShadow> input = [
    BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 3),
  ];

  /// Focused text field ring (0 1 8, brand 25%).
  static const List<BoxShadow> inputActive = [
    BoxShadow(
      color: AppColors.inputShadowActive,
      offset: Offset(0, 1),
      blurRadius: 8,
    ),
  ];

  /// Glow under the outline button (0 2 12, brand 15%).
  static const List<BoxShadow> outlineButton = [
    BoxShadow(
      color: AppColors.outlineShadow,
      offset: Offset(0, 2),
      blurRadius: 12,
    ),
  ];
}
