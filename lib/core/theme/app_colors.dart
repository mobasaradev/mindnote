import 'package:material_ui/material_ui.dart';

/// Color tokens from the Mind Note UI kit (Figma "Design System > Colors").
/// Names mirror the Figma variables. Widgets must use these (or
/// `Theme.of(context).colorScheme`) instead of literal colors.
///
/// The kit is light-only for now. If a dark theme is added, convert these to a
/// `ThemeExtension`.
abstract final class AppColors {
  // Brand
  static const Color brand5 = Color(0xFFF7F7FF);
  static const Color brand10 = Color(0xFFEBEBFF);
  static const Color brand20 = Color(0xFFB8B8FF);
  static const Color brand30 = Color(0xFF9494FF);
  static const Color brand40 = Color(0xFF7B7BFF);
  static const Color brand50 = Color(0xFF6565FF);
  static const Color brand60 = Color(0xFF4D4DCC);
  static const Color brand70 = Color(0xFF4545CB);
  static const Color brand80 = Color(0xFF3B3BC7);
  static const Color brand90 = Color(0xFF282895);
  static const Color brand95 = Color(0xFF19195F);

  // Neutral
  static const Color white = Color(0xFFFFFFFF);
  static const Color neutral5 = Color(0xFFF4F5F8);
  static const Color neutral10 = Color(0xFFE8EAF0);
  static const Color neutral20 = Color(0xFFCDD1DC);
  static const Color neutral30 = Color(0xFFA8AEBF);
  static const Color neutral40 = Color(0xFF7E8599);
  static const Color neutral50 = Color(0xFF5A6175);
  static const Color neutral60 = Color(0xFF424857);
  static const Color neutral70 = Color(0xFF2E3340);
  static const Color neutral80 = Color(0xFF1E2330);
  static const Color neutral90 = Color(0xFF121720);
  static const Color neutral95 = Color(0xFF0D1018);
  static const Color black = Color(0xFF000000);

  // Semantic
  static const Color success = Color(0xFF65D549);
  static const Color warning = Color(0xFFFFD143);
  static const Color destructive = Color(0xFFFF6565);
  static const Color info = Color(0xFF53D5FF);

  /// Text on a Semantic/Warning fill (darker amber for contrast).
  static const Color onWarning = Color(0xFF8C6B04);

  // Additional
  static const Color additional1 = Color(0xFFFA7A18);
  static const Color additional2 = Color(0xFFDE8705);
  static const Color additional3 = Color(0xFF135BEC);
  static const Color additional4 = Color(0xFFC319E1);

  // Surfaces
  static const Color screenBackground = Color(0xFFF6F6F8);

  // Illustration accents used by the kit's cards but not defined as variables.
  static const Color accent = Color(0xFF5D5FEF);
  static const Color skeleton = Color(0xFFE2E8F0);
  static const Color cardBorderBrand = Color(0xFFE0E7FF);
  static const Color cardBorderSubtle = Color(0xFFF1F5F9);
  static const Color dividerSubtle = Color(0xFFF8FAFC);

  /// Soft brand glow behind onboarding content (Brand/50 at 10%).
  static const Color brandGlow = Color(0x1A6565FF);

  /// Brand/50 at 45%, used for the primary button shadow.
  static const Color brandShadow = Color(0x736565FF);

  /// Primary gradient from the kit (153.4deg: #7B6BFF, #6565FF 45%, #4D4DCC).
  /// The alignments reproduce that angle for a wide button (about 345x58).
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment(-0.27, -3.18),
    end: Alignment(0.27, 3.18),
    colors: [Color(0xFF7B6BFF), brand50, brand60],
    stops: [0, 0.45, 1],
  );

  /// Focus ring of text fields (Brand/50 at 25%).
  static const Color inputShadowActive = Color(0x406565FF);

  /// Border of the outline button (Brand/30 at 45%).
  static const Color outlineBorder = Color(0x739494FF);

  /// Glow under the outline button (Brand/50 at 15%).
  static const Color outlineShadow = Color(0x266565FF);

  /// Tinted fill of the outline button (153.6deg, 12% / 8% / 12%).
  static const LinearGradient outlineGradient = LinearGradient(
    begin: Alignment(-0.27, -3.18),
    end: Alignment(0.27, 3.18),
    colors: [Color(0x1F7B6BFF), Color(0x146565FF), Color(0x1F4D4DCC)],
    stops: [0, 0.5, 1],
  );

  /// Dimmed backdrop behind bottom sheets (black at 70%).
  static const Color scrim = Color(0xB3000000);

  /// Glow under the assistant button (Brand/50 at 70%).
  static const Color assistantShadow = Color(0xB36565FF);

  /// Assistant button gradient (108.6deg across a square).
  static const LinearGradient assistantGradient = LinearGradient(
    begin: Alignment(-1.2, -0.4),
    end: Alignment(1.2, 0.4),
    colors: [Color(0xFF7B6BFF), brand50, brand60],
    stops: [0, 0.45, 1],
  );

  /// Destructive gradient from the kit (#FF6B6B, #FF4040 45%, #D93232), for
  /// round buttons (about 105.8deg across a square).
  static const LinearGradient destructiveGradient = LinearGradient(
    begin: Alignment(-1.19, -0.34),
    end: Alignment(1.19, 0.34),
    colors: [Color(0xFFFF6B6B), destructiveStrong, Color(0xFFD93232)],
    stops: [0, 0.45, 1],
  );

  /// Mid stop of the destructive gradient, used for destructive text actions.
  static const Color destructiveStrong = Color(0xFFFF4040);

  /// Glow under destructive round buttons (about 30% red).
  static const Color destructiveShadow = Color(0x4DE73737);

  /// Recording orb: rings and glow use Additional/3 (#135BEC).
  static const Color recordingRing = Color(0x1A135BEC);
  static const Color recordingRingInner = Color(0x33135BEC);
  static const Color recordingGlow = Color(0x4D135BEC);
  static const LinearGradient recordingCore = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3068EA), Color(0xFF2852B8)],
  );

  // Transcript reader: sepia theme and speaker avatar.
  static const Color sepiaHeader = Color(0xFFFBF9F2);
  static const Color sepiaBorder = Color(0xFFDFD5BD);
  static const Color sepiaPaper = Color(0xFFF4ECD8);
  static const Color sepiaMuted = Color(0xFF7C7567);
  static const Color sepiaText = Color(0xFF403A2E);
  static const Color sepiaScrollbar = Color(0xFFD5CDB8);
  static const Color speakerOrange = Color(0xFFEC5B13);
}
