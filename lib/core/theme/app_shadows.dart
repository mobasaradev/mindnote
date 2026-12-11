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

  /// Subtle shadow for list and grid cards (0 1 2, black 5%).
  static const List<BoxShadow> cardSubtle = [
    BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2),
  ];

  /// Shadow cast upward by the bottom bar (0 -2 2, black 5%).
  static const List<BoxShadow> bottomBar = [
    BoxShadow(color: Color(0x0D000000), offset: Offset(0, -2), blurRadius: 2),
  ];

  /// Glow under the assistant button (0 4 6.5, brand 70%).
  static const List<BoxShadow> assistant = [
    BoxShadow(
      color: AppColors.assistantShadow,
      offset: Offset(0, 4),
      blurRadius: 6.5,
    ),
  ];

  /// Glow under the red pause button (0 4 6.5, red 30%).
  static const List<BoxShadow> destructiveButton = [
    BoxShadow(
      color: AppColors.destructiveShadow,
      offset: Offset(0, 4),
      blurRadius: 6.5,
    ),
  ];

  /// Glow under the recording orb (0 10 7.5 and 0 4 3, blue 30%).
  static const List<BoxShadow> recordingOrb = [
    BoxShadow(
      color: AppColors.recordingGlow,
      offset: Offset(0, 10),
      blurRadius: 7.5,
    ),
    BoxShadow(
      color: AppColors.recordingGlow,
      offset: Offset(0, 4),
      blurRadius: 3,
    ),
  ];

  /// Shadow of dialogs (0 5 14, black 50%).
  static const List<BoxShadow> dialog = [
    BoxShadow(color: Color(0x80000000), offset: Offset(0, 5), blurRadius: 14),
  ];
}
