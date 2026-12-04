/// Design token: Spacing values.
///
/// The web app uses Tailwind's 4px scale; `p-4` on web is `s4` here.
class AppSpacing {
  AppSpacing._();

  // Base unit (Tailwind `--spacing`)
  static const double base = 4.0;

  static const double none = 0;
  static const double s0_5 = base * 0.5; // 2px
  static const double s1 = base * 1; // 4px
  static const double s1_5 = base * 1.5; // 6px
  static const double s2 = base * 2; // 8px
  static const double s2_5 = base * 2.5; // 10px
  static const double s3 = base * 3; // 12px
  static const double s3_5 = base * 3.5; // 14px
  static const double s4 = base * 4; // 16px
  static const double s5 = base * 5; // 20px
  static const double s6 = base * 6; // 24px
  static const double s8 = base * 8; // 32px
  static const double s10 = base * 10; // 40px
  static const double s12 = base * 12; // 48px
  static const double s16 = base * 16; // 64px

  // T-shirt sizes
  static const double xxxs = s1;
  static const double xxs = s2;
  static const double xs = s3;
  static const double sm = s4;
  static const double md = s6;
  static const double lg = s8;
  static const double xl = s10;
  static const double xxl = s12;
  static const double xxxl = s16;

  // Page and section
  static const double pageHorizontal = s4;
  static const double pageVertical = s6;
  static const double sectionSpacing = s6;
  static const double gridSpacing = s3;
  static const double listItemPadding = s4;
  static const double listItemSpacing = s2;

  // Card (`py-6 px-6 gap-6`)
  static const double cardPadding = s6;
  static const double cardContentSpacing = s6;

  // Button (`size` variants; `buttonPadding` is the default horizontal one)
  static const double buttonPadding = s4;
  static const double buttonPaddingVertical = s2_5;
  static const double buttonSpacing = s1_5;

  // Input (`px-4 py-3`)
  static const double inputPadding = s4;
  static const double inputPaddingVertical = s3;

  // Dialog and bottom sheet (`p-4 gap-4`)
  static const double dialogPadding = s4;
  static const double dialogContentSpacing = s4;
  static const double dialogActionSpacing = s2;
  static const double bottomSheetPadding = s4;
}

/// Design token: Control sizes taken from the web components.
class AppSizes {
  AppSizes._();

  static const double inputHeight = 44.0; // h-11
  static const double buttonHeight = 40.0; // py-2.5 + 20px line
  static const double buttonHeightSmall = 36.0; // py-2
  static const double buttonHeightMedium = 44.0; // py-3
  static const double buttonHeightLarge = 48.0; // py-3.5
  static const double iconButton = 40.0; // size-10
  static const double iconButtonSmall = 36.0; // size-9
  static const double icon = 16.0; // size-4
  static const double iconNav = 24.0;
  static const double checkbox = 16.0; // h-4 w-4
  static const double progressHeight = 16.0; // h-4
  static const double avatar = 32.0; // size-8
  static const double navBarHeight = 64.0;
}
