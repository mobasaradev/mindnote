import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_radius.dart';
import 'package:mindnote/core/theme/app_text_styles.dart';

abstract final class AppTheme {
  // The core roles use the constructor's public parameters; the container,
  // outline and surface roles are set through copyWith so this file also
  // analyzes cleanly in editors running an older Dart analysis server.
  static final ColorScheme _colorScheme =
      const ColorScheme.light(
        primary: AppColors.brand50,
        onPrimary: AppColors.white,
        secondary: AppColors.brand60,
        onSecondary: AppColors.white,
        error: AppColors.destructive,
        onError: AppColors.white,
        surface: AppColors.white,
        onSurface: AppColors.neutral70,
      ).copyWith(
        primaryContainer: AppColors.brand10,
        onPrimaryContainer: AppColors.brand90,
        secondaryContainer: AppColors.brand5,
        onSecondaryContainer: AppColors.brand90,
        tertiary: AppColors.accent,
        onTertiary: AppColors.white,
        onSurfaceVariant: AppColors.neutral50,
        surfaceContainerLowest: AppColors.white,
        surfaceContainerLow: AppColors.screenBackground,
        surfaceContainer: AppColors.neutral5,
        surfaceContainerHigh: AppColors.neutral10,
        surfaceContainerHighest: AppColors.neutral10,
        outline: AppColors.neutral30,
        outlineVariant: AppColors.neutral10,
        inverseSurface: AppColors.neutral80,
        onInverseSurface: AppColors.white,
        inversePrimary: AppColors.brand20,
      );

  static ThemeData get light {
    final textTheme = AppTextStyles.textTheme.apply(
      bodyColor: _colorScheme.onSurface,
      displayColor: _colorScheme.onSurface,
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: _colorScheme,
      scaffoldBackgroundColor: AppColors.screenBackground,
      fontFamily: AppTextStyles.fontFamily,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: AppColors.screenBackground,
        foregroundColor: _colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: textTheme.titleMedium,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.neutral10,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: shape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: shape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: shape,
          textStyle: textTheme.labelLarge,
        ),
      ),
    );
  }
}
