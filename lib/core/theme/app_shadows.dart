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
}
