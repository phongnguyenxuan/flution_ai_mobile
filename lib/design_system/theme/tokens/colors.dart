import 'package:flutter/material.dart';

/// Design token: Color palette.
///
/// Mirrors the `--color-*` variables of the web app
/// (`flution-frontend/src/index.css`), with names in camelCase. Change the web
/// value first, then copy it here.
class AppColors {
  AppColors._();

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Custom Color Palette
  static const Color primary10 = Color(0xFF92B700);
  static const Color primary50 = Color(0xFFF9FBEF);
  static const Color primary100 = Color(0xFFF1F7D3);
  static const Color primary200 = Color(0xFFE5F1A3);
  static const Color primary300 = Color(0xFFD8EB61);
  static const Color primary400 = Color(0xFFC2D84F);
  static const Color primary500 = Color(0xFFA9C039);
  static const Color primary600 = Color(0xFF8FA82F);
  static const Color primary700 = Color(0xFF748A27);
  static const Color primary800 = Color(0xFF5D6F1E);
  static const Color primary900 = Color(0xFF465316);
  static const Color secondary50 = Color(0xFFF3FBFF);
  static const Color secondary100 = Color(0xFFDEF4FE);
  static const Color secondary200 = Color(0xFFB8E4FC);
  static const Color secondary300 = Color(0xFF80D0F9);
  static const Color secondary400 = Color(0xFF5BBDF0);
  static const Color secondary500 = Color(0xFF40A5D7);
  static const Color secondary600 = Color(0xFF358BB7);
  static const Color secondary700 = Color(0xFF2D7398);
  static const Color secondary800 = Color(0xFF245C7A);
  static const Color secondary900 = Color(0xFF1C455B);
  static const Color neutral100 = Color(0xFFF8FAFC);
  static const Color neutral200 = Color(0xFFE3E8EF);
  static const Color neutral300 = Color(0xFFCDD5DF);
  static const Color neutral400 = Color(0xFF9AA4B2);
  static const Color neutral500 = Color(0xFF697586);
  static const Color neutral600 = Color(0xFF4B5565);
  static const Color neutral700 = Color(0xFF364152);
  static const Color neutral800 = Color(0xFF202939);
  static const Color neutral900 = Color(0xFF121926);

  // Additional Colors
  static const Color blue50 = Color(0xFF71B6E7);
  static const Color blue100 = Color(0xFFEEF5FB);
  static const Color blue200 = Color(0xFFD3E6F5);
  static const Color blue300 = Color(0xFFAFCFE8);
  static const Color blue400 = Color(0xFF8EB5D8);
  static const Color blue500 = Color(0xFF6B9ACB);
  static const Color orange50 = Color(0xFFED8C5B);
  static const Color orange100 = Color(0xFFFFF3E6);
  static const Color orange200 = Color(0xFFFFE0BF);
  static const Color orange300 = Color(0xFFFFBF80);
  static const Color orange400 = Color(0xFFFF9966);
  static const Color orange500 = Color(0xFFFF7A3D);
  static const Color yellow50 = Color(0xFFFFFCF5);
  static const Color yellow100 = Color(0xFFFFF9E8);
  static const Color yellow200 = Color(0xFFFFF0C2);
  static const Color yellow300 = Color(0xFFFFE28D);
  static const Color yellow400 = Color(0xFFFAD76B);
  static const Color yellow500 = Color(0xFFE5C048);
  static const Color red50 = Color(0xFFFEF6F6);
  static const Color red200 = Color(0xFFF9D1D0);
  static const Color red300 = Color(0xFFF2AAAA);
  static const Color red400 = Color(0xFFDF7D7D);
  static const Color red500 = Color(0xFFC85C5C);
  static const Color green50 = Color(0xFFEDF8F0);
  static const Color green200 = Color(0xFFD1EEDA);
  static const Color green300 = Color(0xFFA6DDBD);
  static const Color green400 = Color(0xFF7DC8A5);
  static const Color green500 = Color(0xFF5EB393);
  static const Color moss50 = Color(0xFFE4F0DF);
  static const Color moss200 = Color(0xFFBEDAB3);
  static const Color moss300 = Color(0xFF98B87A);
  static const Color moss400 = Color(0xFF749B5F);
  static const Color moss500 = Color(0xFF4F7F45);
  static const Color purple50 = Color(0xFFF3EFFA);
  static const Color purple200 = Color(0xFFE3DDF5);
  static const Color purple300 = Color(0xFFC9BAE7);
  static const Color purple400 = Color(0xFFAC95D2);
  static const Color purple500 = Color(0xFF9277BC);
  static const Color indigo50 = Color(0xFFEEF2FF);
  static const Color indigo100 = Color(0xFFE0E7FF);
  static const Color indigo400 = Color(0xFF818CF8);
  static const Color indigo500 = Color(0xFF6366F1);
  static const Color indigo600 = Color(0xFF4F46E5);
  static const Color indigo700 = Color(0xFF4338CA);
  static const Color pink50 = Color(0xFFE98996);
  static const Color pink100 = Color(0xFFFDEFF2);
  static const Color pink200 = Color(0xFFF9D8E0);
  static const Color pink300 = Color(0xFFF5B5C8);
  static const Color pink400 = Color(0xFFF08DAF);
  static const Color pink500 = Color(0xFFE76A92);
  static const Color teal50 = Color(0xFFEAF7F6);
  static const Color teal200 = Color(0xFFC9ECEA);
  static const Color teal300 = Color(0xFF9FDAD6);
  static const Color teal400 = Color(0xFF7CC7C2);
  static const Color teal500 = Color(0xFF56B1AD);
  static const Color brown50 = Color(0xFFF5EFE6);
  static const Color brown200 = Color(0xFFEADBCF);
  static const Color brown300 = Color(0xFFD9C7B8);
  static const Color brown400 = Color(0xFFC8B3A1);
  static const Color brown500 = Color(0xFFB79F8A);

  // Border Colors
  static const Color borderDefault = Color(0xFFEEF2F6);
  static const Color borderPrimary = Color(0xFFA9C039);
  static const Color borderPrimaryLighter = Color(0xFFE5F1A3);
  static const Color borderSecondary = Color(0xFF40A5D7);
  static const Color borderDark = Color(0xFFE3E8EF);
  static const Color borderError = Color(0xFFF2AAAA);
  static const Color borderDarkest = Color(0xFF697586);
  static const Color dark = Color(0xFF0A0A0B);

  // Text Colors
  static const Color textPrimary = Color(0xFF5D6F1E);
  static const Color textSecondary = Color(0xFF358BB7);
  static const Color textError = Color(0xFFC85C5C);
  static const Color textSubtle = Color(0xFF4B5565);
  static const Color textDark = Color(0xFF000000);
  static const Color textSubtlest = Color(0xFF697586);
  static const Color textPrimaryDarker = Color(0xFF465316);
  static const Color textSecondaryDarker = Color(0xFF1C455B);
  static const Color textDisabled = Color(0xFF9AA4B2);
  static const Color textWarning = Color(0xFFDFB220);
  static const Color textOrange = Color(0xFFFC6000);
  static const Color textSuccess = Color(0xFF427A00);
  static const Color textWarm = Color(0xFFA54A1C);
  static const Color textCool = Color(0xFF2457C5);
  static const Color textPurple = Color(0xFF5A3EA6);

  // Surface Colors
  static const Color surface = Color(0xFFF8FAFC);
  static const Color surfaceLighter = Color(0xFFFFFFFF);
  static const Color surfacePrimary = Color(0xFFD8EB61);
  static const Color surfaceSecondary = Color(0xFF80D0F9);
  static const Color surfaceDarkest = Color(0xFFCDD5DF);
  static const Color surfaceCritical = Color(0xFFD14545);
  static const Color surfacePrimaryLighter = Color(0xFFF1F7D3);
  static const Color surfaceSecondaryLighter = Color(0xFFDEF4FE);
  static const Color surfaceDarker = Color(0xFFF2F5F8);
  static const Color surfaceLive = secondary500;
  static const Color surfaceLiveLighter = secondary50;
  static const Color surfaceCriticalLighter = Color(0xFFFF8A7A);
  static const Color surfaceDisabled = Color(0xFFE3E8EF);
  static const Color surfaceWarm = Color(0xFFFFF0E6);
  static const Color surfaceCool = Color(0xFFE8F0FF);
  static const Color surfaceGreen = Color(0xFFE6F5EC);
  static const Color surfacePurple = Color(0xFFF0EAFF);

  // Icon Colors
  static const Color iconDark = Color(0xFF0A0A0B);
  static const Color iconSubtlest = Color(0xFF9AA4B2);
  static const Color iconPrimary = Color(0xFF8FA82F);
  static const Color iconError = Color(0xFFC85C5C);
  static const Color iconSecondaryDarker = Color(0xFF1C455B);
  static const Color iconSubtle = Color(0xFF697586);
  static const Color iconWarm = Color(0xFFE8713A);
  static const Color iconCool = Color(0xFF3B6FD8);
  static const Color iconGreen = Color(0xFF3DAA6D);
  static const Color iconPurple = Color(0xFF7C5DC7);

  // Shadcn/ui CSS Variables - Light Mode
  static const Color background = surface;
  static const Color foreground = textDark;
  static const Color card = surfaceLighter;
  static const Color cardForeground = textDark;
  static const Color popover = surfaceLighter;
  static const Color popoverForeground = textDark;
  static const Color primary = surfacePrimary;
  static const Color primaryForeground = neutral900;
  static const Color secondary = secondary500;
  static const Color secondaryForeground = surfaceLighter;
  static const Color muted = neutral200;
  static const Color mutedForeground = textSubtlest;
  static const Color accent = primary100;
  static const Color accentForeground = textPrimary;
  static const Color destructive = red500;
  static const Color destructiveForeground = surfaceLighter;
  static const Color border = borderDefault;
  static const Color input = borderDefault;
  static const Color ring = brand;

  // Chart colors using your existing palette
  static const Color chart1 = primary500;
  static const Color chart2 = secondary500;
  static const Color chart3 = blue500;
  static const Color chart4 = orange500;
  static const Color chart5 = green500;
  static const Color radarGradientStart = Color(0xFFC3F349);
  static const Color radarGradientEnd = Color(0xFF96D5FF);

  // Home page chart line colors
  static const Color chartSpeaking = Color(0xFFCEE259);
  static const Color chartWriting = Color(0xFF64C2F2);

  // Sidebar colors
  static const Color sidebar = surfaceLighter;
  static const Color sidebarForeground = textDark;
  static const Color sidebarPrimary = primary500;
  static const Color sidebarPrimaryForeground = surfaceLighter;
  static const Color sidebarAccent = primary100;
  static const Color sidebarAccentForeground = textPrimary;
  static const Color sidebarBorder = borderDefault;
  static const Color sidebarRing = primary200;
  static const Color coachWarnText = Color(0xFFC2570A);
  static const Color coachWarnFill = Color(0xFFFF7A3D);

  // Focus / weakest criterion only; never for skills, tags or scores
  static const Color attention = Color(0xFFC2410C);
  static const Color attentionTint = Color(0xFFFFF1E6);

  // Brand
  static const Color brand = Color(0xFF5D6F1E);

  // Exam family (mock test, forecast, duels); from/to are hero-banner gradient stops only
  static const Color exam = Color(0xFF6D3FD1);
  static const Color examTint = Color(0xFFF3EFFE);
  static const Color examFrom = Color(0xFF5B3FD6);
  static const Color examTo = Color(0xFF7B52E8);

  // Skills: fg for icons/labels, tint for icon tiles and chips
  static const Color skillSpeaking = Color(0xFFA8481A);
  static const Color skillSpeakingTint = Color(0xFFFFF0E6);
  static const Color skillWriting = Color(0xFF2457C5);
  static const Color skillWritingTint = Color(0xFFE8F0FF);
  static const Color skillListening = Color(0xFF1F7A75);
  static const Color skillListeningTint = Color(0xFFEAF7F6);
  static const Color surfaceSunken = Color(0xFFEEF2F6);

  // Marked-transcript severity and correction accents
  static const Color severityLow = Color(0xFFA8935F);
  static const Color severityMedium = Color(0xFFE0890B);
  static const Color severityHigh = Color(0xFFC2410C);
  static const Color severityLowText = Color(0xFF75622D);
  static const Color severityMediumText = Color(0xFF9A5A00);
  static const Color severityHighText = Color(0xFFB03A0A);
  static const Color severityLowTint = Color(0xFFF2EFE7);
  static const Color severityMediumTint = Color(0xFFFAEDDA);
  static const Color severityHighTint = Color(0xFFF6E3DB);
  static const Color correction = Color(0xFF3F7D12);
  static const Color correctionDark = Color(0xFF7CC934);

  // Fluency pace meter
  static const Color meterLow = Color(0xFFDC2626);
  static const Color meterMid = Color(0xFFF59E0B);
  static const Color meterOk = Color(0xFF22C55E);

  // AI voice waveform
  static const Color waveformBlue = Color(0xFF4285F4);
  static const Color waveformCoral = Color(0xFFF28B82);
  static const Color waveformAmber = Color(0xFFFBBC04);

  // Dark test-room hero gradients
  static const Color heroForestFrom = Color(0xFF1A1D12);
  static const Color heroForestTo = Color(0xFF2C3119);
  static const Color heroWineFrom = Color(0xFF2A1212);
  static const Color heroWineTo = Color(0xFF3A1A1A);

  // Onboarding goal icon gradients
  static const Color goalBlueFrom = Color(0xFF60A5FA);
  static const Color goalBlueTo = Color(0xFF3B82F6);
  static const Color goalGreenFrom = Color(0xFF4ADE80);
  static const Color goalGreenTo = Color(0xFF22C55E);
  static const Color goalVioletFrom = Color(0xFFA78BFA);
  static const Color goalVioletTo = Color(0xFF8B5CF6);
  static const Color goalOrangeFrom = Color(0xFFFB923C);
  static const Color goalOrangeTo = Color(0xFFF97316);

  // Activity heatmap low levels
  static const Color heat0 = Color(0xFFEDF0E8);
  static const Color heat1 = Color(0xFFD8E79C);
  static const Color heat2 = Color(0xFFBCD566);

  // Brand gradients (`--gradient-*`)
  static const Color gradientBrandStart = Color(0xFFB4DFFF);
  static const Color gradientBrandEnd = surfacePrimary;

  static const LinearGradient gradientBrand = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [gradientBrandStart, gradientBrandEnd],
  );

  static const LinearGradient gradientBrandHorizontal = LinearGradient(
    colors: [gradientBrandStart, gradientBrandEnd],
  );

  // `--gradient-subtle`: primary50 @ 40% -> surface -> secondary50 @ 30%
  static const LinearGradient gradientSubtle = LinearGradient(
    colors: [Color(0x66F9FBEF), surface, Color(0x4DF3FBFF)],
  );

  // Dark only. The web app has no dark theme, so these are derived from the
  // palette above and are not web tokens. Tints are the accent at 20% over
  // neutral800.
  static const Color darkTintWarm = Color(0xFF483739);
  static const Color darkTintCool = Color(0xFF253759);
  static const Color darkTintGreen = Color(0xFF264343);
  static const Color darkTintPurple = Color(0xFF323355);
  static const Color darkTintExam = Color(0xFF2F2D57);
  static const Color darkTintSpeaking = Color(0xFF483739);
  static const Color darkTintWriting = Color(0xFF253759);
  static const Color darkTintListening = Color(0xFF2B4450);
  static const Color darkTintAttention = Color(0xFF402E30);
  static const Color darkTintSeverityLow = Color(0xFF3B3E41);
  static const Color darkTintSeverityMedium = Color(0xFF463C30);
  static const Color darkTintSeverityHigh = Color(0xFF402E30);
  static const Color darkExam = Color(0xFFA78BFA);
  static const Color darkSeverityLowText = Color(0xFFD6C48F);
  static const Color darkSeverityMediumText = Color(0xFFF5B547);
  static const Color darkSeverityHighText = Color(0xFFFF9A6B);
}
