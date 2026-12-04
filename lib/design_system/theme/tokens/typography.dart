import 'package:flutter/material.dart';

/// Design token: Typography.
///
/// The web app renders everything in Lexend, and exam questions in Fraunces.
/// Sizes and line heights are the web's `text-*` utilities.
class AppTypography {
  AppTypography._();

  // Font families, bundled from `assets/fonts` (see `pubspec.yaml`). Fraunces
  // ships in SemiBold only, the one weight the web's question style uses.
  static const String primaryFontFamily = 'Lexend';
  static const String serifFontFamily = 'Fraunces';
  static const List<String> serifFontFamilyFallback = ['Georgia', 'serif'];

  // Weights available on web
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;

  static TextStyle _style(
    double size,
    double lineHeight, [
    FontWeight weight = regular,
  ]) {
    return TextStyle(
      fontFamily: primaryFontFamily,
      fontSize: size,
      fontWeight: weight,
      height: lineHeight / size,
      leadingDistribution: TextLeadingDistribution.even,
      letterSpacing: 0,
    );
  }

  // Web scale
  static final TextStyle textXs = _style(12, 16);
  static final TextStyle textSm = _style(12, 18);
  static final TextStyle textMd = _style(14, 20);
  static final TextStyle textBase = _style(16, 24);
  static final TextStyle textLg = _style(16, 22);
  static final TextStyle textXl = _style(17, 24);
  static final TextStyle text2xl = _style(20, 28);
  static final TextStyle text3xl = _style(24, 32);
  static final TextStyle text4xl = _style(30, 36);
  static final TextStyle text5xl = _style(48, 48);
  static final TextStyle text6xl = _style(60, 60);
  static final TextStyle h1 = _style(28, 36, bold);
  static final TextStyle h2 = _style(22, 30, semibold);
  static final TextStyle h3 = _style(18, 26, semibold);
  static final TextStyle h4 = _style(15, 21, semibold);

  // Material 3 roles mapped onto the web scale
  static final TextStyle displayLarge = text6xl.copyWith(fontWeight: bold);
  static final TextStyle displayMedium = text5xl.copyWith(fontWeight: bold);
  static final TextStyle displaySmall = text4xl.copyWith(fontWeight: bold);
  static final TextStyle headlineLarge = h1;
  static final TextStyle headlineMedium = text3xl.copyWith(
    fontWeight: semibold,
  );
  static final TextStyle headlineSmall = h2;
  static final TextStyle titleLarge = h3;
  static final TextStyle titleMedium = textLg.copyWith(fontWeight: semibold);
  static final TextStyle titleSmall = textMd.copyWith(fontWeight: semibold);
  static final TextStyle bodyLarge = textLg;
  static final TextStyle bodyMedium = textMd;
  static final TextStyle bodySmall = textSm;
  static final TextStyle labelLarge = textMd.copyWith(fontWeight: medium);
  static final TextStyle labelMedium = textXs.copyWith(fontWeight: medium);
  static final TextStyle labelSmall = textXs.copyWith(fontWeight: medium);

  // Specific use cases
  static final TextStyle button = labelLarge;
  static final TextStyle caption = textXs;

  /// Eyebrow label above a section (`SectionLabel` on web).
  static final TextStyle overline = textXs.copyWith(fontWeight: semibold);
  static final TextStyle error = textSm;
  static final TextStyle helper = textXs;
  static final TextStyle input = textLg;

  static TextStyle _question(double size, double height) {
    return TextStyle(
      fontFamily: serifFontFamily,
      fontFamilyFallback: serifFontFamilyFallback,
      fontSize: size,
      fontWeight: semibold,
      height: height,
      leadingDistribution: TextLeadingDistribution.even,
      letterSpacing: size * -0.012,
    );
  }

  // Exam questions (`QuestionText` on web)
  static final TextStyle questionMedium = _question(16, 1.375);
  static final TextStyle questionLarge = _question(20, 1.25);
  static final TextStyle questionExtraLarge = _question(27.2, 1.16);

  /// Create a TextTheme with all styles
  static TextTheme createTextTheme() {
    return TextTheme(
      displayLarge: displayLarge,
      displayMedium: displayMedium,
      displaySmall: displaySmall,
      headlineLarge: headlineLarge,
      headlineMedium: headlineMedium,
      headlineSmall: headlineSmall,
      titleLarge: titleLarge,
      titleMedium: titleMedium,
      titleSmall: titleSmall,
      bodyLarge: bodyLarge,
      bodyMedium: bodyMedium,
      bodySmall: bodySmall,
      labelLarge: labelLarge,
      labelMedium: labelMedium,
      labelSmall: labelSmall,
    );
  }
}
