import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_text_styles.dart';
import 'package:mindnote/core/theme/app_theme.dart';

void main() {
  final theme = AppTheme.light;

  test('color scheme uses the kit brand and neutral tokens', () {
    expect(theme.colorScheme.primary, AppColors.brand50);
    expect(theme.colorScheme.error, AppColors.destructive);
    expect(theme.colorScheme.onSurface, AppColors.neutral70);
    expect(theme.scaffoldBackgroundColor, AppColors.screenBackground);
  });

  test('text theme matches the kit type scale', () {
    // Heading xs: 26 / 32, -1.3% tracking, bold.
    final headline = theme.textTheme.headlineSmall!;
    expect(headline.fontSize, 26);
    expect(headline.height! * headline.fontSize!, closeTo(32, 0.001));
    expect(headline.letterSpacing, closeTo(-0.338, 0.001));
    expect(headline.fontWeight, FontWeight.w700);

    // Body xl: 20 / 28, -1% tracking.
    final title = theme.textTheme.titleMedium!;
    expect(title.fontSize, 20);
    expect(title.height! * title.fontSize!, closeTo(28, 0.001));
    expect(title.letterSpacing, closeTo(-0.2, 0.001));
  });

  test('every text style uses the bundled font', () {
    expect(theme.textTheme.bodyMedium!.fontFamily, AppTextStyles.fontFamily);
    expect(theme.textTheme.labelSmall!.fontFamily, AppTextStyles.fontFamily);
  });

  test('primary gradient runs brand light to dark', () {
    expect(AppColors.primaryGradient.colors.first, const Color(0xFF7B6BFF));
    expect(AppColors.primaryGradient.colors.last, AppColors.brand60);
  });
}
