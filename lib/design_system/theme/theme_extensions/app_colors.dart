import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flutter/material.dart';

/// Theme extension for the web's semantic colors.
/// Access via: `Theme.of(context).extension<AppColorsExtension>()!`
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  // Surfaces
  final Color surface;
  final Color surfaceLighter;
  final Color surfaceDarker;
  final Color surfaceSunken;
  final Color surfaceDarkest;
  final Color surfaceDisabled;
  final Color surfacePrimary;
  final Color onSurfacePrimary;
  final Color surfacePrimaryLighter;
  final Color surfaceSecondary;
  final Color surfaceSecondaryLighter;
  final Color surfaceLive;
  final Color surfaceLiveLighter;
  final Color surfaceCritical;
  final Color surfaceCriticalLighter;
  final Color surfaceWarm;
  final Color surfaceCool;
  final Color surfaceGreen;
  final Color surfacePurple;

  // Text
  final Color textDefault;
  final Color textSubtle;
  final Color textSubtlest;
  final Color textDisabled;
  final Color textPrimary;
  final Color textPrimaryDarker;
  final Color textSecondary;
  final Color textSecondaryDarker;
  final Color textError;
  final Color textWarning;
  final Color textOrange;
  final Color textSuccess;
  final Color textWarm;
  final Color textCool;
  final Color textPurple;

  // Borders
  final Color borderDefault;
  final Color border;
  final Color borderDarkest;
  final Color borderPrimary;
  final Color borderPrimaryLighter;
  final Color borderSecondary;
  final Color borderError;
  final Color divider;

  // Icons
  final Color iconDefault;
  final Color iconSubtle;
  final Color iconSubtlest;
  final Color iconPrimary;
  final Color iconError;
  final Color iconSecondaryDarker;
  final Color iconWarm;
  final Color iconCool;
  final Color iconGreen;
  final Color iconPurple;

  // Brand, exam family and skills
  final Color brand;
  final Color onBrand;
  final Color exam;
  final Color onExam;
  final Color examTint;
  final Color skillSpeaking;
  final Color skillSpeakingTint;
  final Color skillWriting;
  final Color skillWritingTint;
  final Color skillListening;
  final Color skillListeningTint;
  final Color attention;
  final Color attentionTint;
  final Color coachWarnText;
  final Color coachWarnFill;

  // Transcript severity and correction
  final Color severityLow;
  final Color severityMedium;
  final Color severityHigh;
  final Color severityLowText;
  final Color severityMediumText;
  final Color severityHighText;
  final Color severityLowTint;
  final Color severityMediumTint;
  final Color severityHighTint;
  final Color correction;

  // Charts and activity heatmap
  final Color chart1;
  final Color chart2;
  final Color chart3;
  final Color chart4;
  final Color chart5;
  final Color chartSpeaking;
  final Color chartWriting;
  final Color heat0;
  final Color heat1;
  final Color heat2;

  // Status
  final Color success;
  final Color successContainer;
  final Color onSuccess;
  final Color onSuccessContainer;
  final Color warning;
  final Color warningContainer;
  final Color onWarning;
  final Color onWarningContainer;
  final Color info;
  final Color infoContainer;
  final Color onInfo;
  final Color onInfoContainer;

  // Material helpers
  final Color neutral;
  final Color neutralVariant;
  final Color cardBackground;
  final Color dialogBackground;
  final Color bottomSheetBackground;

  const AppColorsExtension({
    required this.surface,
    required this.surfaceLighter,
    required this.surfaceDarker,
    required this.surfaceSunken,
    required this.surfaceDarkest,
    required this.surfaceDisabled,
    required this.surfacePrimary,
    required this.onSurfacePrimary,
    required this.surfacePrimaryLighter,
    required this.surfaceSecondary,
    required this.surfaceSecondaryLighter,
    required this.surfaceLive,
    required this.surfaceLiveLighter,
    required this.surfaceCritical,
    required this.surfaceCriticalLighter,
    required this.surfaceWarm,
    required this.surfaceCool,
    required this.surfaceGreen,
    required this.surfacePurple,
    required this.textDefault,
    required this.textSubtle,
    required this.textSubtlest,
    required this.textDisabled,
    required this.textPrimary,
    required this.textPrimaryDarker,
    required this.textSecondary,
    required this.textSecondaryDarker,
    required this.textError,
    required this.textWarning,
    required this.textOrange,
    required this.textSuccess,
    required this.textWarm,
    required this.textCool,
    required this.textPurple,
    required this.borderDefault,
    required this.border,
    required this.borderDarkest,
    required this.borderPrimary,
    required this.borderPrimaryLighter,
    required this.borderSecondary,
    required this.borderError,
    required this.divider,
    required this.iconDefault,
    required this.iconSubtle,
    required this.iconSubtlest,
    required this.iconPrimary,
    required this.iconError,
    required this.iconSecondaryDarker,
    required this.iconWarm,
    required this.iconCool,
    required this.iconGreen,
    required this.iconPurple,
    required this.brand,
    required this.onBrand,
    required this.exam,
    required this.onExam,
    required this.examTint,
    required this.skillSpeaking,
    required this.skillSpeakingTint,
    required this.skillWriting,
    required this.skillWritingTint,
    required this.skillListening,
    required this.skillListeningTint,
    required this.attention,
    required this.attentionTint,
    required this.coachWarnText,
    required this.coachWarnFill,
    required this.severityLow,
    required this.severityMedium,
    required this.severityHigh,
    required this.severityLowText,
    required this.severityMediumText,
    required this.severityHighText,
    required this.severityLowTint,
    required this.severityMediumTint,
    required this.severityHighTint,
    required this.correction,
    required this.chart1,
    required this.chart2,
    required this.chart3,
    required this.chart4,
    required this.chart5,
    required this.chartSpeaking,
    required this.chartWriting,
    required this.heat0,
    required this.heat1,
    required this.heat2,
    required this.success,
    required this.successContainer,
    required this.onSuccess,
    required this.onSuccessContainer,
    required this.warning,
    required this.warningContainer,
    required this.onWarning,
    required this.onWarningContainer,
    required this.info,
    required this.infoContainer,
    required this.onInfo,
    required this.onInfoContainer,
    required this.neutral,
    required this.neutralVariant,
    required this.cardBackground,
    required this.dialogBackground,
    required this.bottomSheetBackground,
  });

  /// Light theme colors, same values as the web app.
  static AppColorsExtension light() {
    return const AppColorsExtension(
      surface: AppColors.surface,
      surfaceLighter: AppColors.surfaceLighter,
      surfaceDarker: AppColors.surfaceDarker,
      surfaceSunken: AppColors.surfaceSunken,
      surfaceDarkest: AppColors.surfaceDarkest,
      surfaceDisabled: AppColors.surfaceDisabled,
      surfacePrimary: AppColors.surfacePrimary,
      onSurfacePrimary: AppColors.neutral900,
      surfacePrimaryLighter: AppColors.surfacePrimaryLighter,
      surfaceSecondary: AppColors.surfaceSecondary,
      surfaceSecondaryLighter: AppColors.surfaceSecondaryLighter,
      surfaceLive: AppColors.surfaceLive,
      surfaceLiveLighter: AppColors.surfaceLiveLighter,
      surfaceCritical: AppColors.surfaceCritical,
      surfaceCriticalLighter: AppColors.surfaceCriticalLighter,
      surfaceWarm: AppColors.surfaceWarm,
      surfaceCool: AppColors.surfaceCool,
      surfaceGreen: AppColors.surfaceGreen,
      surfacePurple: AppColors.surfacePurple,
      textDefault: AppColors.textDark,
      textSubtle: AppColors.textSubtle,
      textSubtlest: AppColors.textSubtlest,
      textDisabled: AppColors.textDisabled,
      textPrimary: AppColors.textPrimary,
      textPrimaryDarker: AppColors.textPrimaryDarker,
      textSecondary: AppColors.textSecondary,
      textSecondaryDarker: AppColors.textSecondaryDarker,
      textError: AppColors.textError,
      textWarning: AppColors.textWarning,
      textOrange: AppColors.textOrange,
      textSuccess: AppColors.textSuccess,
      textWarm: AppColors.textWarm,
      textCool: AppColors.textCool,
      textPurple: AppColors.textPurple,
      borderDefault: AppColors.borderDefault,
      border: AppColors.borderDark,
      borderDarkest: AppColors.borderDarkest,
      borderPrimary: AppColors.borderPrimary,
      borderPrimaryLighter: AppColors.borderPrimaryLighter,
      borderSecondary: AppColors.borderSecondary,
      borderError: AppColors.borderError,
      divider: AppColors.borderDefault,
      iconDefault: AppColors.iconDark,
      iconSubtle: AppColors.iconSubtle,
      iconSubtlest: AppColors.iconSubtlest,
      iconPrimary: AppColors.iconPrimary,
      iconError: AppColors.iconError,
      iconSecondaryDarker: AppColors.iconSecondaryDarker,
      iconWarm: AppColors.iconWarm,
      iconCool: AppColors.iconCool,
      iconGreen: AppColors.iconGreen,
      iconPurple: AppColors.iconPurple,
      brand: AppColors.brand,
      onBrand: AppColors.white,
      exam: AppColors.exam,
      onExam: AppColors.white,
      examTint: AppColors.examTint,
      skillSpeaking: AppColors.skillSpeaking,
      skillSpeakingTint: AppColors.skillSpeakingTint,
      skillWriting: AppColors.skillWriting,
      skillWritingTint: AppColors.skillWritingTint,
      skillListening: AppColors.skillListening,
      skillListeningTint: AppColors.skillListeningTint,
      attention: AppColors.attention,
      attentionTint: AppColors.attentionTint,
      coachWarnText: AppColors.coachWarnText,
      coachWarnFill: AppColors.coachWarnFill,
      severityLow: AppColors.severityLow,
      severityMedium: AppColors.severityMedium,
      severityHigh: AppColors.severityHigh,
      severityLowText: AppColors.severityLowText,
      severityMediumText: AppColors.severityMediumText,
      severityHighText: AppColors.severityHighText,
      severityLowTint: AppColors.severityLowTint,
      severityMediumTint: AppColors.severityMediumTint,
      severityHighTint: AppColors.severityHighTint,
      correction: AppColors.correction,
      chart1: AppColors.chart1,
      chart2: AppColors.chart2,
      chart3: AppColors.chart3,
      chart4: AppColors.chart4,
      chart5: AppColors.chart5,
      chartSpeaking: AppColors.chartSpeaking,
      chartWriting: AppColors.chartWriting,
      heat0: AppColors.heat0,
      heat1: AppColors.heat1,
      heat2: AppColors.heat2,
      success: AppColors.textSuccess,
      successContainer: AppColors.surfaceGreen,
      onSuccess: AppColors.white,
      onSuccessContainer: AppColors.textSuccess,
      warning: AppColors.textWarning,
      warningContainer: AppColors.yellow100,
      onWarning: AppColors.neutral900,
      onWarningContainer: AppColors.severityMediumText,
      info: AppColors.textCool,
      infoContainer: AppColors.surfaceCool,
      onInfo: AppColors.white,
      onInfoContainer: AppColors.textCool,
      neutral: AppColors.neutral500,
      neutralVariant: AppColors.neutral200,
      cardBackground: AppColors.card,
      dialogBackground: AppColors.background,
      bottomSheetBackground: AppColors.background,
    );
  }

  /// Dark theme colors. Derived: the web app has no dark theme.
  static AppColorsExtension dark() {
    return const AppColorsExtension(
      surface: AppColors.neutral900,
      surfaceLighter: AppColors.neutral800,
      surfaceDarker: AppColors.neutral700,
      surfaceSunken: AppColors.neutral700,
      surfaceDarkest: AppColors.neutral600,
      surfaceDisabled: AppColors.neutral700,
      surfacePrimary: AppColors.surfacePrimary,
      onSurfacePrimary: AppColors.neutral900,
      surfacePrimaryLighter: AppColors.primary900,
      surfaceSecondary: AppColors.surfaceSecondary,
      surfaceSecondaryLighter: AppColors.secondary900,
      surfaceLive: AppColors.surfaceLive,
      surfaceLiveLighter: AppColors.secondary900,
      surfaceCritical: AppColors.surfaceCritical,
      surfaceCriticalLighter: AppColors.surfaceCriticalLighter,
      surfaceWarm: AppColors.darkTintWarm,
      surfaceCool: AppColors.darkTintCool,
      surfaceGreen: AppColors.darkTintGreen,
      surfacePurple: AppColors.darkTintPurple,
      textDefault: AppColors.neutral100,
      textSubtle: AppColors.neutral300,
      textSubtlest: AppColors.neutral400,
      textDisabled: AppColors.neutral500,
      textPrimary: AppColors.primary300,
      textPrimaryDarker: AppColors.primary100,
      textSecondary: AppColors.secondary300,
      textSecondaryDarker: AppColors.secondary100,
      textError: AppColors.red300,
      textWarning: AppColors.yellow400,
      textOrange: AppColors.orange400,
      textSuccess: AppColors.green300,
      textWarm: AppColors.orange300,
      textCool: AppColors.blue300,
      textPurple: AppColors.purple300,
      borderDefault: AppColors.neutral700,
      border: AppColors.neutral600,
      borderDarkest: AppColors.neutral400,
      borderPrimary: AppColors.borderPrimary,
      borderPrimaryLighter: AppColors.primary800,
      borderSecondary: AppColors.borderSecondary,
      borderError: AppColors.red500,
      divider: AppColors.neutral700,
      iconDefault: AppColors.neutral100,
      iconSubtle: AppColors.neutral400,
      iconSubtlest: AppColors.neutral500,
      iconPrimary: AppColors.primary400,
      iconError: AppColors.red400,
      iconSecondaryDarker: AppColors.secondary200,
      iconWarm: AppColors.orange400,
      iconCool: AppColors.blue400,
      iconGreen: AppColors.green400,
      iconPurple: AppColors.purple400,
      brand: AppColors.primary300,
      onBrand: AppColors.neutral900,
      exam: AppColors.darkExam,
      onExam: AppColors.neutral900,
      examTint: AppColors.darkTintExam,
      skillSpeaking: AppColors.orange300,
      skillSpeakingTint: AppColors.darkTintSpeaking,
      skillWriting: AppColors.blue300,
      skillWritingTint: AppColors.darkTintWriting,
      skillListening: AppColors.teal300,
      skillListeningTint: AppColors.darkTintListening,
      attention: AppColors.orange400,
      attentionTint: AppColors.darkTintAttention,
      coachWarnText: AppColors.orange300,
      coachWarnFill: AppColors.coachWarnFill,
      severityLow: AppColors.severityLow,
      severityMedium: AppColors.severityMedium,
      severityHigh: AppColors.severityHigh,
      severityLowText: AppColors.darkSeverityLowText,
      severityMediumText: AppColors.darkSeverityMediumText,
      severityHighText: AppColors.darkSeverityHighText,
      severityLowTint: AppColors.darkTintSeverityLow,
      severityMediumTint: AppColors.darkTintSeverityMedium,
      severityHighTint: AppColors.darkTintSeverityHigh,
      correction: AppColors.correctionDark,
      chart1: AppColors.chart1,
      chart2: AppColors.chart2,
      chart3: AppColors.chart3,
      chart4: AppColors.chart4,
      chart5: AppColors.chart5,
      chartSpeaking: AppColors.chartSpeaking,
      chartWriting: AppColors.chartWriting,
      heat0: AppColors.neutral700,
      heat1: AppColors.primary900,
      heat2: AppColors.primary700,
      success: AppColors.green300,
      successContainer: AppColors.darkTintGreen,
      onSuccess: AppColors.neutral900,
      onSuccessContainer: AppColors.green300,
      warning: AppColors.yellow400,
      warningContainer: AppColors.darkTintSeverityMedium,
      onWarning: AppColors.neutral900,
      onWarningContainer: AppColors.darkSeverityMediumText,
      info: AppColors.blue300,
      infoContainer: AppColors.darkTintCool,
      onInfo: AppColors.neutral900,
      onInfoContainer: AppColors.blue300,
      neutral: AppColors.neutral400,
      neutralVariant: AppColors.neutral700,
      cardBackground: AppColors.neutral800,
      dialogBackground: AppColors.neutral800,
      bottomSheetBackground: AppColors.neutral800,
    );
  }

  @override
  AppColorsExtension copyWith({
    Color? surface,
    Color? surfaceLighter,
    Color? surfaceDarker,
    Color? surfaceSunken,
    Color? surfaceDarkest,
    Color? surfaceDisabled,
    Color? surfacePrimary,
    Color? onSurfacePrimary,
    Color? surfacePrimaryLighter,
    Color? surfaceSecondary,
    Color? surfaceSecondaryLighter,
    Color? surfaceLive,
    Color? surfaceLiveLighter,
    Color? surfaceCritical,
    Color? surfaceCriticalLighter,
    Color? surfaceWarm,
    Color? surfaceCool,
    Color? surfaceGreen,
    Color? surfacePurple,
    Color? textDefault,
    Color? textSubtle,
    Color? textSubtlest,
    Color? textDisabled,
    Color? textPrimary,
    Color? textPrimaryDarker,
    Color? textSecondary,
    Color? textSecondaryDarker,
    Color? textError,
    Color? textWarning,
    Color? textOrange,
    Color? textSuccess,
    Color? textWarm,
    Color? textCool,
    Color? textPurple,
    Color? borderDefault,
    Color? border,
    Color? borderDarkest,
    Color? borderPrimary,
    Color? borderPrimaryLighter,
    Color? borderSecondary,
    Color? borderError,
    Color? divider,
    Color? iconDefault,
    Color? iconSubtle,
    Color? iconSubtlest,
    Color? iconPrimary,
    Color? iconError,
    Color? iconSecondaryDarker,
    Color? iconWarm,
    Color? iconCool,
    Color? iconGreen,
    Color? iconPurple,
    Color? brand,
    Color? onBrand,
    Color? exam,
    Color? onExam,
    Color? examTint,
    Color? skillSpeaking,
    Color? skillSpeakingTint,
    Color? skillWriting,
    Color? skillWritingTint,
    Color? skillListening,
    Color? skillListeningTint,
    Color? attention,
    Color? attentionTint,
    Color? coachWarnText,
    Color? coachWarnFill,
    Color? severityLow,
    Color? severityMedium,
    Color? severityHigh,
    Color? severityLowText,
    Color? severityMediumText,
    Color? severityHighText,
    Color? severityLowTint,
    Color? severityMediumTint,
    Color? severityHighTint,
    Color? correction,
    Color? chart1,
    Color? chart2,
    Color? chart3,
    Color? chart4,
    Color? chart5,
    Color? chartSpeaking,
    Color? chartWriting,
    Color? heat0,
    Color? heat1,
    Color? heat2,
    Color? success,
    Color? successContainer,
    Color? onSuccess,
    Color? onSuccessContainer,
    Color? warning,
    Color? warningContainer,
    Color? onWarning,
    Color? onWarningContainer,
    Color? info,
    Color? infoContainer,
    Color? onInfo,
    Color? onInfoContainer,
    Color? neutral,
    Color? neutralVariant,
    Color? cardBackground,
    Color? dialogBackground,
    Color? bottomSheetBackground,
  }) {
    return AppColorsExtension(
      surface: surface ?? this.surface,
      surfaceLighter: surfaceLighter ?? this.surfaceLighter,
      surfaceDarker: surfaceDarker ?? this.surfaceDarker,
      surfaceSunken: surfaceSunken ?? this.surfaceSunken,
      surfaceDarkest: surfaceDarkest ?? this.surfaceDarkest,
      surfaceDisabled: surfaceDisabled ?? this.surfaceDisabled,
      surfacePrimary: surfacePrimary ?? this.surfacePrimary,
      onSurfacePrimary: onSurfacePrimary ?? this.onSurfacePrimary,
      surfacePrimaryLighter:
          surfacePrimaryLighter ?? this.surfacePrimaryLighter,
      surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
      surfaceSecondaryLighter:
          surfaceSecondaryLighter ?? this.surfaceSecondaryLighter,
      surfaceLive: surfaceLive ?? this.surfaceLive,
      surfaceLiveLighter: surfaceLiveLighter ?? this.surfaceLiveLighter,
      surfaceCritical: surfaceCritical ?? this.surfaceCritical,
      surfaceCriticalLighter:
          surfaceCriticalLighter ?? this.surfaceCriticalLighter,
      surfaceWarm: surfaceWarm ?? this.surfaceWarm,
      surfaceCool: surfaceCool ?? this.surfaceCool,
      surfaceGreen: surfaceGreen ?? this.surfaceGreen,
      surfacePurple: surfacePurple ?? this.surfacePurple,
      textDefault: textDefault ?? this.textDefault,
      textSubtle: textSubtle ?? this.textSubtle,
      textSubtlest: textSubtlest ?? this.textSubtlest,
      textDisabled: textDisabled ?? this.textDisabled,
      textPrimary: textPrimary ?? this.textPrimary,
      textPrimaryDarker: textPrimaryDarker ?? this.textPrimaryDarker,
      textSecondary: textSecondary ?? this.textSecondary,
      textSecondaryDarker: textSecondaryDarker ?? this.textSecondaryDarker,
      textError: textError ?? this.textError,
      textWarning: textWarning ?? this.textWarning,
      textOrange: textOrange ?? this.textOrange,
      textSuccess: textSuccess ?? this.textSuccess,
      textWarm: textWarm ?? this.textWarm,
      textCool: textCool ?? this.textCool,
      textPurple: textPurple ?? this.textPurple,
      borderDefault: borderDefault ?? this.borderDefault,
      border: border ?? this.border,
      borderDarkest: borderDarkest ?? this.borderDarkest,
      borderPrimary: borderPrimary ?? this.borderPrimary,
      borderPrimaryLighter: borderPrimaryLighter ?? this.borderPrimaryLighter,
      borderSecondary: borderSecondary ?? this.borderSecondary,
      borderError: borderError ?? this.borderError,
      divider: divider ?? this.divider,
      iconDefault: iconDefault ?? this.iconDefault,
      iconSubtle: iconSubtle ?? this.iconSubtle,
      iconSubtlest: iconSubtlest ?? this.iconSubtlest,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconError: iconError ?? this.iconError,
      iconSecondaryDarker: iconSecondaryDarker ?? this.iconSecondaryDarker,
      iconWarm: iconWarm ?? this.iconWarm,
      iconCool: iconCool ?? this.iconCool,
      iconGreen: iconGreen ?? this.iconGreen,
      iconPurple: iconPurple ?? this.iconPurple,
      brand: brand ?? this.brand,
      onBrand: onBrand ?? this.onBrand,
      exam: exam ?? this.exam,
      onExam: onExam ?? this.onExam,
      examTint: examTint ?? this.examTint,
      skillSpeaking: skillSpeaking ?? this.skillSpeaking,
      skillSpeakingTint: skillSpeakingTint ?? this.skillSpeakingTint,
      skillWriting: skillWriting ?? this.skillWriting,
      skillWritingTint: skillWritingTint ?? this.skillWritingTint,
      skillListening: skillListening ?? this.skillListening,
      skillListeningTint: skillListeningTint ?? this.skillListeningTint,
      attention: attention ?? this.attention,
      attentionTint: attentionTint ?? this.attentionTint,
      coachWarnText: coachWarnText ?? this.coachWarnText,
      coachWarnFill: coachWarnFill ?? this.coachWarnFill,
      severityLow: severityLow ?? this.severityLow,
      severityMedium: severityMedium ?? this.severityMedium,
      severityHigh: severityHigh ?? this.severityHigh,
      severityLowText: severityLowText ?? this.severityLowText,
      severityMediumText: severityMediumText ?? this.severityMediumText,
      severityHighText: severityHighText ?? this.severityHighText,
      severityLowTint: severityLowTint ?? this.severityLowTint,
      severityMediumTint: severityMediumTint ?? this.severityMediumTint,
      severityHighTint: severityHighTint ?? this.severityHighTint,
      correction: correction ?? this.correction,
      chart1: chart1 ?? this.chart1,
      chart2: chart2 ?? this.chart2,
      chart3: chart3 ?? this.chart3,
      chart4: chart4 ?? this.chart4,
      chart5: chart5 ?? this.chart5,
      chartSpeaking: chartSpeaking ?? this.chartSpeaking,
      chartWriting: chartWriting ?? this.chartWriting,
      heat0: heat0 ?? this.heat0,
      heat1: heat1 ?? this.heat1,
      heat2: heat2 ?? this.heat2,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      onSuccess: onSuccess ?? this.onSuccess,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarning: onWarning ?? this.onWarning,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfo: onInfo ?? this.onInfo,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
      neutral: neutral ?? this.neutral,
      neutralVariant: neutralVariant ?? this.neutralVariant,
      cardBackground: cardBackground ?? this.cardBackground,
      dialogBackground: dialogBackground ?? this.dialogBackground,
      bottomSheetBackground:
          bottomSheetBackground ?? this.bottomSheetBackground,
    );
  }

  @override
  AppColorsExtension lerp(AppColorsExtension? other, double t) {
    if (other is! AppColorsExtension) return this;

    return AppColorsExtension(
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceLighter: Color.lerp(surfaceLighter, other.surfaceLighter, t)!,
      surfaceDarker: Color.lerp(surfaceDarker, other.surfaceDarker, t)!,
      surfaceSunken: Color.lerp(surfaceSunken, other.surfaceSunken, t)!,
      surfaceDarkest: Color.lerp(surfaceDarkest, other.surfaceDarkest, t)!,
      surfaceDisabled: Color.lerp(surfaceDisabled, other.surfaceDisabled, t)!,
      surfacePrimary: Color.lerp(surfacePrimary, other.surfacePrimary, t)!,
      onSurfacePrimary:
          Color.lerp(onSurfacePrimary, other.onSurfacePrimary, t)!,
      surfacePrimaryLighter:
          Color.lerp(surfacePrimaryLighter, other.surfacePrimaryLighter, t)!,
      surfaceSecondary:
          Color.lerp(surfaceSecondary, other.surfaceSecondary, t)!,
      surfaceSecondaryLighter:
          Color.lerp(
            surfaceSecondaryLighter,
            other.surfaceSecondaryLighter,
            t,
          )!,
      surfaceLive: Color.lerp(surfaceLive, other.surfaceLive, t)!,
      surfaceLiveLighter:
          Color.lerp(surfaceLiveLighter, other.surfaceLiveLighter, t)!,
      surfaceCritical: Color.lerp(surfaceCritical, other.surfaceCritical, t)!,
      surfaceCriticalLighter:
          Color.lerp(surfaceCriticalLighter, other.surfaceCriticalLighter, t)!,
      surfaceWarm: Color.lerp(surfaceWarm, other.surfaceWarm, t)!,
      surfaceCool: Color.lerp(surfaceCool, other.surfaceCool, t)!,
      surfaceGreen: Color.lerp(surfaceGreen, other.surfaceGreen, t)!,
      surfacePurple: Color.lerp(surfacePurple, other.surfacePurple, t)!,
      textDefault: Color.lerp(textDefault, other.textDefault, t)!,
      textSubtle: Color.lerp(textSubtle, other.textSubtle, t)!,
      textSubtlest: Color.lerp(textSubtlest, other.textSubtlest, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textPrimaryDarker:
          Color.lerp(textPrimaryDarker, other.textPrimaryDarker, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textSecondaryDarker:
          Color.lerp(textSecondaryDarker, other.textSecondaryDarker, t)!,
      textError: Color.lerp(textError, other.textError, t)!,
      textWarning: Color.lerp(textWarning, other.textWarning, t)!,
      textOrange: Color.lerp(textOrange, other.textOrange, t)!,
      textSuccess: Color.lerp(textSuccess, other.textSuccess, t)!,
      textWarm: Color.lerp(textWarm, other.textWarm, t)!,
      textCool: Color.lerp(textCool, other.textCool, t)!,
      textPurple: Color.lerp(textPurple, other.textPurple, t)!,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderDarkest: Color.lerp(borderDarkest, other.borderDarkest, t)!,
      borderPrimary: Color.lerp(borderPrimary, other.borderPrimary, t)!,
      borderPrimaryLighter:
          Color.lerp(borderPrimaryLighter, other.borderPrimaryLighter, t)!,
      borderSecondary: Color.lerp(borderSecondary, other.borderSecondary, t)!,
      borderError: Color.lerp(borderError, other.borderError, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      iconDefault: Color.lerp(iconDefault, other.iconDefault, t)!,
      iconSubtle: Color.lerp(iconSubtle, other.iconSubtle, t)!,
      iconSubtlest: Color.lerp(iconSubtlest, other.iconSubtlest, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
      iconError: Color.lerp(iconError, other.iconError, t)!,
      iconSecondaryDarker:
          Color.lerp(iconSecondaryDarker, other.iconSecondaryDarker, t)!,
      iconWarm: Color.lerp(iconWarm, other.iconWarm, t)!,
      iconCool: Color.lerp(iconCool, other.iconCool, t)!,
      iconGreen: Color.lerp(iconGreen, other.iconGreen, t)!,
      iconPurple: Color.lerp(iconPurple, other.iconPurple, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      onBrand: Color.lerp(onBrand, other.onBrand, t)!,
      exam: Color.lerp(exam, other.exam, t)!,
      onExam: Color.lerp(onExam, other.onExam, t)!,
      examTint: Color.lerp(examTint, other.examTint, t)!,
      skillSpeaking: Color.lerp(skillSpeaking, other.skillSpeaking, t)!,
      skillSpeakingTint:
          Color.lerp(skillSpeakingTint, other.skillSpeakingTint, t)!,
      skillWriting: Color.lerp(skillWriting, other.skillWriting, t)!,
      skillWritingTint:
          Color.lerp(skillWritingTint, other.skillWritingTint, t)!,
      skillListening: Color.lerp(skillListening, other.skillListening, t)!,
      skillListeningTint:
          Color.lerp(skillListeningTint, other.skillListeningTint, t)!,
      attention: Color.lerp(attention, other.attention, t)!,
      attentionTint: Color.lerp(attentionTint, other.attentionTint, t)!,
      coachWarnText: Color.lerp(coachWarnText, other.coachWarnText, t)!,
      coachWarnFill: Color.lerp(coachWarnFill, other.coachWarnFill, t)!,
      severityLow: Color.lerp(severityLow, other.severityLow, t)!,
      severityMedium: Color.lerp(severityMedium, other.severityMedium, t)!,
      severityHigh: Color.lerp(severityHigh, other.severityHigh, t)!,
      severityLowText: Color.lerp(severityLowText, other.severityLowText, t)!,
      severityMediumText:
          Color.lerp(severityMediumText, other.severityMediumText, t)!,
      severityHighText:
          Color.lerp(severityHighText, other.severityHighText, t)!,
      severityLowTint: Color.lerp(severityLowTint, other.severityLowTint, t)!,
      severityMediumTint:
          Color.lerp(severityMediumTint, other.severityMediumTint, t)!,
      severityHighTint:
          Color.lerp(severityHighTint, other.severityHighTint, t)!,
      correction: Color.lerp(correction, other.correction, t)!,
      chart1: Color.lerp(chart1, other.chart1, t)!,
      chart2: Color.lerp(chart2, other.chart2, t)!,
      chart3: Color.lerp(chart3, other.chart3, t)!,
      chart4: Color.lerp(chart4, other.chart4, t)!,
      chart5: Color.lerp(chart5, other.chart5, t)!,
      chartSpeaking: Color.lerp(chartSpeaking, other.chartSpeaking, t)!,
      chartWriting: Color.lerp(chartWriting, other.chartWriting, t)!,
      heat0: Color.lerp(heat0, other.heat0, t)!,
      heat1: Color.lerp(heat1, other.heat1, t)!,
      heat2: Color.lerp(heat2, other.heat2, t)!,
      success: Color.lerp(success, other.success, t)!,
      successContainer:
          Color.lerp(successContainer, other.successContainer, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      onSuccessContainer:
          Color.lerp(onSuccessContainer, other.onSuccessContainer, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer:
          Color.lerp(warningContainer, other.warningContainer, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      onWarningContainer:
          Color.lerp(onWarningContainer, other.onWarningContainer, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      onInfoContainer: Color.lerp(onInfoContainer, other.onInfoContainer, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      neutralVariant: Color.lerp(neutralVariant, other.neutralVariant, t)!,
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      dialogBackground:
          Color.lerp(dialogBackground, other.dialogBackground, t)!,
      bottomSheetBackground:
          Color.lerp(bottomSheetBackground, other.bottomSheetBackground, t)!,
    );
  }
}
