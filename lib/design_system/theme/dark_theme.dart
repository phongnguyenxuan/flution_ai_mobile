import 'package:flution_ai/design_system/theme/theme_builder.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flutter/material.dart';

/// Dark theme configuration.
///
/// The web app is light only, so this is derived from the web palette
/// (neutral scale for surfaces, same brand accents).
class AppDarkTheme {
  static ThemeData get theme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.surfacePrimary,
      onPrimary: AppColors.neutral900,
      primaryContainer: AppColors.primary900,
      onPrimaryContainer: AppColors.primary100,
      secondary: AppColors.secondary500,
      onSecondary: AppColors.neutral900,
      secondaryContainer: AppColors.secondary900,
      onSecondaryContainer: AppColors.secondary100,
      tertiary: AppColors.darkExam,
      onTertiary: AppColors.neutral900,
      tertiaryContainer: AppColors.darkTintExam,
      onTertiaryContainer: AppColors.darkExam,
      error: AppColors.red400,
      onError: AppColors.neutral900,
      errorContainer: AppColors.darkTintSeverityHigh,
      onErrorContainer: AppColors.red300,
      surface: AppColors.neutral900,
      onSurface: AppColors.neutral100,
      onSurfaceVariant: AppColors.neutral400,
      surfaceContainerLowest: AppColors.neutral900,
      surfaceContainerLow: AppColors.neutral800,
      surfaceContainer: AppColors.neutral800,
      surfaceContainerHigh: AppColors.neutral700,
      surfaceContainerHighest: AppColors.neutral700,
      outline: AppColors.neutral600,
      outlineVariant: AppColors.neutral700,
      shadow: AppColors.black,
      scrim: AppColors.black,
      inverseSurface: AppColors.neutral100,
      onInverseSurface: AppColors.neutral900,
      inversePrimary: AppColors.primary700,
      surfaceTint: Colors.transparent,
    );

    return buildAppTheme(
      colorScheme: colorScheme,
      colors: AppColorsExtension.dark(),
    );
  }
}
