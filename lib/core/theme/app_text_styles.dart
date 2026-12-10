import 'package:material_ui/material_ui.dart';

/// Typography from the kit (Figma "Design System > Typography").
///
/// The kit uses SF Pro Text, which Apple's license restricts to Apple
/// platforms, so the app bundles Inter (SIL OFL) for identical results on
/// every platform. Sizes, line heights and tracking match the kit exactly.
///
/// Material slot mapping (default weight in brackets):
/// - display L/M/S = Heading 2xl/xl/lg (72/60/48) [bold]
/// - headline L/M/S = Heading md/sm/xs (36/30/26) [bold]
/// - title L/M/S = Body 2xl/xl/lg (24/20/18) [medium]
/// - body L/M/S = Body md/sm/xs (16/14/12) [regular]
/// - label L/M/S = Body md/sm/xs (16/14/12) [semibold]
///
/// For another weight of the same size, use
/// `style.copyWith(fontWeight: FontWeight.w700)`; size, line height and
/// tracking are kept.
abstract final class AppTextStyles {
  static const String fontFamily = 'Inter';

  /// [trackingPercent] is the kit's letter spacing as a percentage of size.
  static TextStyle _style(
    double size,
    double lineHeight,
    double trackingPercent,
    FontWeight weight,
  ) => TextStyle(
    fontFamily: fontFamily,
    fontSize: size,
    height: lineHeight / size,
    letterSpacing: size * trackingPercent / 100,
    fontWeight: weight,
    leadingDistribution: TextLeadingDistribution.even,
  );

  /// Body 2xs (11/16, -0.5%), used for tags, badges and masked dots. It has
  /// no Material slot; change the weight with `copyWith(fontWeight:)`.
  static TextStyle get body2xs => _style(11, 16, -0.5, FontWeight.w400);

  static TextTheme get textTheme => TextTheme(
    displayLarge: _style(72, 80, -2, FontWeight.w700),
    displayMedium: _style(60, 68, -1.8, FontWeight.w700),
    displaySmall: _style(48, 56, -1.6, FontWeight.w700),
    headlineLarge: _style(36, 44, -1.4, FontWeight.w700),
    headlineMedium: _style(30, 38, -1.3, FontWeight.w700),
    headlineSmall: _style(26, 32, -1.3, FontWeight.w700),
    titleLarge: _style(24, 32, -1.2, FontWeight.w500),
    titleMedium: _style(20, 28, -1, FontWeight.w500),
    titleSmall: _style(18, 24, -0.8, FontWeight.w500),
    bodyLarge: _style(16, 26, -0.7, FontWeight.w400),
    bodyMedium: _style(14, 20, -0.6, FontWeight.w400),
    bodySmall: _style(12, 16, -0.5, FontWeight.w400),
    labelLarge: _style(16, 22, -0.7, FontWeight.w600),
    labelMedium: _style(14, 20, -0.6, FontWeight.w600),
    labelSmall: _style(12, 16, -0.5, FontWeight.w600),
  );
}
