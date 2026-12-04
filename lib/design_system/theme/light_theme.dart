import 'package:flution_ai/design_system/theme/theme_builder.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flutter/material.dart';

/// Light theme configuration. Matches the web app.
class AppLightTheme {
  static ThemeData get theme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.primaryForeground,
      primaryContainer: AppColors.accent,
      onPrimaryContainer: AppColors.accentForeground,
      secondary: AppColors.secondary,
      onSecondary: AppColors.secondaryForeground,
      secondaryContainer: AppColors.surfaceSecondaryLighter,
      onSecondaryContainer: AppColors.secondary900,
      tertiary: AppColors.exam,
      onTertiary: AppColors.white,
      tertiaryContainer: AppColors.examTint,
      onTertiaryContainer: AppColors.exam,
      error: AppColors.destructive,
      onError: AppColors.destructiveForeground,
      errorContainer: AppColors.red50,
      onErrorContainer: AppColors.textError,
      surface: AppColors.surface,
      onSurface: AppColors.textDark,
      onSurfaceVariant: AppColors.mutedForeground,
      surfaceContainerLowest: AppColors.surfaceLighter,
      surfaceContainerLow: AppColors.surfaceLighter,
      surfaceContainer: AppColors.surfaceDarker,
      surfaceContainerHigh: AppColors.surfaceSunken,
      surfaceContainerHighest: AppColors.muted,
      outline: AppColors.borderDark,
      outlineVariant: AppColors.borderDefault,
      shadow: AppColors.black,
      scrim: AppColors.black,
      inverseSurface: AppColors.neutral900,
      onInverseSurface: AppColors.white,
      inversePrimary: AppColors.surfacePrimary,
      surfaceTint: Colors.transparent,
    );

    return buildAppTheme(
      colorScheme: colorScheme,
      colors: AppColorsExtension.light(),
    );
  }
}
