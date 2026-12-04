import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_radius.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_spacing.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_typography.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Component themes shared by light and dark, modelled on the web components
/// in `src/main/components/ui`.
ThemeData buildAppTheme({
  required ColorScheme colorScheme,
  required AppColorsExtension colors,
}) {
  final isDark = colorScheme.brightness == Brightness.dark;
  final textTheme = AppTypography.createTextTheme().apply(
    bodyColor: colors.textDefault,
    displayColor: colors.textDefault,
  );

  // Web buttons use black text on lime, not `--color-primary-foreground`.
  final onButton = isDark ? colors.onSurfacePrimary : colors.textDefault;
  final disabledFill = colors.surfaceDisabled.withValues(alpha: 0.5);
  final disabledText = colors.textDisabled.withValues(alpha: 0.5);
  final barrier = AppColors.black.withValues(alpha: 0.5);
  final overlayShadow = const Color(0xFF101828).withValues(alpha: 0.28);

  WidgetStateProperty<Color?> pressOverlay(Color base) =>
      WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return base.withValues(alpha: 0.14);
        }
        if (states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused)) {
          return base.withValues(alpha: 0.07);
        }
        return null;
      });

  ButtonStyle buttonBase() => ButtonStyle(
    elevation: const WidgetStatePropertyAll(0),
    shape: const WidgetStatePropertyAll(StadiumBorder()),
    minimumSize: const WidgetStatePropertyAll(Size(0, AppSizes.buttonHeight)),
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(
        horizontal: AppSpacing.buttonPadding,
        vertical: AppSpacing.buttonPaddingVertical,
      ),
    ),
    textStyle: WidgetStatePropertyAll(AppTypography.button),
    iconSize: const WidgetStatePropertyAll(AppSizes.icon),
  );

  WidgetStateProperty<Color?> enabledOr(Color enabled, Color disabled) =>
      WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled) ? disabled : enabled,
      );

  // `variant="default"`
  final primaryButton = buttonBase().copyWith(
    backgroundColor: enabledOr(colors.surfacePrimary, disabledFill),
    foregroundColor: enabledOr(onButton, disabledText),
    overlayColor: pressOverlay(AppColors.black),
  );

  OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.input),
        borderSide: BorderSide(color: color, width: width),
      );

  final inputTheme = InputDecorationTheme(
    filled: true,
    isDense: true,
    fillColor: colors.surfaceLighter,
    constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.inputPadding,
      vertical: AppSpacing.inputPaddingVertical,
    ),
    border: inputBorder(colors.border),
    enabledBorder: inputBorder(colors.border),
    disabledBorder: inputBorder(colors.border.withValues(alpha: 0.5)),
    focusedBorder: inputBorder(colors.borderPrimary, 2),
    errorBorder: inputBorder(colorScheme.error),
    focusedErrorBorder: inputBorder(colorScheme.error, 2),
    hintStyle: AppTypography.input.copyWith(color: colors.textSubtlest),
    labelStyle: AppTypography.input.copyWith(color: colors.textSubtlest),
    floatingLabelStyle: AppTypography.labelLarge.copyWith(color: colors.brand),
    helperStyle: AppTypography.helper.copyWith(color: colors.textSubtlest),
    errorStyle: AppTypography.error.copyWith(color: colors.textError),
    prefixIconColor: colors.iconSubtlest,
    suffixIconColor: colors.iconSubtlest,
  );

  final popoverShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppRadius.popover),
    side: BorderSide(color: colors.borderDefault),
  );

  final menuStyle = MenuStyle(
    backgroundColor: WidgetStatePropertyAll(colors.surfaceLighter),
    surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
    shadowColor: WidgetStatePropertyAll(overlayShadow),
    elevation: const WidgetStatePropertyAll(8),
    shape: WidgetStatePropertyAll(popoverShape),
  );

  Color selectedOr(Set<WidgetState> states, Color selected, Color other) =>
      states.contains(WidgetState.selected) ? selected : other;

  return ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    fontFamily: AppTypography.primaryFontFamily,
    textTheme: textTheme,
    scaffoldBackgroundColor: colors.surface,
    canvasColor: colors.surface,
    cardColor: colors.cardBackground,
    dividerColor: colors.divider,
    disabledColor: colors.textDisabled,
    focusColor: colors.borderPrimary.withValues(alpha: 0.24),

    extensions: [
      colors,
      AppSpacingExtension.standard(),
      AppTypographyExtension.standard(),
      AppRadiusExtension.standard(),
    ],

    textSelectionTheme: TextSelectionThemeData(
      cursorColor: colors.textDefault,
      selectionColor: colors.surfacePrimary.withValues(alpha: isDark ? 0.4 : 1),
      selectionHandleColor: colors.brand,
    ),

    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      foregroundColor: colors.textDefault,
      systemOverlayStyle:
          isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      titleTextStyle: AppTypography.titleLarge.copyWith(
        color: colors.textDefault,
      ),
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colors.cardBackground,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: colors.borderDefault),
      ),
      clipBehavior: Clip.antiAlias,
    ),

    filledButtonTheme: FilledButtonThemeData(style: primaryButton),
    elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButton),

    // `variant="outline"`
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: buttonBase().copyWith(
        backgroundColor: WidgetStatePropertyAll(colors.surfaceLighter),
        foregroundColor: enabledOr(colors.textDefault, disabledText),
        overlayColor: pressOverlay(colors.textDefault),
        side: WidgetStatePropertyAll(BorderSide(color: colors.border)),
      ),
    ),

    // `variant="ghost"`
    textButtonTheme: TextButtonThemeData(
      style: buttonBase().copyWith(
        foregroundColor: enabledOr(colors.textDefault, disabledText),
        overlayColor: pressOverlay(colors.textDefault),
      ),
    ),

    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        foregroundColor: enabledOr(colors.iconDefault, disabledText),
        overlayColor: pressOverlay(colors.textDefault),
      ),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      elevation: 2,
      shape: const StadiumBorder(),
      backgroundColor: colors.surfacePrimary,
      foregroundColor: onButton,
    ),

    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) =>
              selectedOr(states, colors.surfaceLighter, colors.surfaceDarker),
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => selectedOr(states, colors.textDefault, colors.textSubtle),
        ),
        side: WidgetStatePropertyAll(BorderSide(color: colors.surfaceDarker)),
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        textStyle: WidgetStatePropertyAll(AppTypography.labelMedium),
      ),
    ),

    inputDecorationTheme: inputTheme,

    dropdownMenuTheme: DropdownMenuThemeData(
      textStyle: textTheme.bodyLarge,
      inputDecorationTheme: inputTheme,
      menuStyle: menuStyle,
    ),

    menuTheme: MenuThemeData(style: menuStyle),

    popupMenuTheme: PopupMenuThemeData(
      color: colors.surfaceLighter,
      surfaceTintColor: Colors.transparent,
      shadowColor: overlayShadow,
      elevation: 8,
      shape: popoverShape,
      textStyle: textTheme.bodySmall,
    ),

    chipTheme: ChipThemeData(
      shape: const StadiumBorder(),
      side: BorderSide.none,
      backgroundColor: colors.surfaceSunken,
      selectedColor: colors.surfacePrimary,
      checkmarkColor: onButton,
      labelStyle: AppTypography.labelMedium.copyWith(
        color: WidgetStateColor.resolveWith(
          (states) => selectedOr(states, onButton, colors.textSubtle),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s2_5,
        vertical: AppSpacing.s0_5,
      ),
    ),

    dialogTheme: DialogThemeData(
      backgroundColor: colors.dialogBackground,
      surfaceTintColor: Colors.transparent,
      shadowColor: overlayShadow,
      elevation: 8,
      barrierColor: barrier,
      insetPadding: const EdgeInsets.all(AppSpacing.s4),
      actionsPadding: const EdgeInsets.all(AppSpacing.dialogPadding),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.dialog),
        side: BorderSide(color: colors.borderDefault),
      ),
      titleTextStyle: AppTypography.titleMedium.copyWith(
        color: colors.textDefault,
      ),
      contentTextStyle: AppTypography.bodySmall.copyWith(
        color: colors.textSubtlest,
      ),
    ),

    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.bottomSheetBackground,
      modalBackgroundColor: colors.bottomSheetBackground,
      surfaceTintColor: Colors.transparent,
      modalBarrierColor: barrier,
      elevation: 0,
      modalElevation: 0,
      showDragHandle: true,
      dragHandleColor: colors.neutralVariant,
      dragHandleSize: const Size(100, 8),
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.bottomSheet),
        ),
      ),
    ),

    // The web toast (`CustomToast`)
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: colors.surfaceLighter,
      elevation: 6,
      insetPadding: const EdgeInsets.all(AppSpacing.s4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.snackbar),
        side: BorderSide(color: colors.borderDefault),
      ),
      contentTextStyle: AppTypography.labelLarge.copyWith(
        color: colors.textDefault,
      ),
      actionTextColor: colors.brand,
      closeIconColor: colors.iconSubtlest,
    ),

    dividerTheme: DividerThemeData(
      color: colors.divider,
      thickness: 1,
      space: 1,
    ),

    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.listItemPadding,
      ),
      iconColor: colors.iconSubtle,
      titleTextStyle: AppTypography.labelLarge.copyWith(
        color: colors.textDefault,
      ),
      subtitleTextStyle: AppTypography.caption.copyWith(
        color: colors.textSubtle,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.container),
      ),
    ),

    iconTheme: IconThemeData(color: colors.iconDefault, size: 24),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) =>
            selectedOr(states, colors.surfacePrimary, Colors.transparent),
      ),
      checkColor: WidgetStatePropertyAll(onButton),
      side: BorderSide(color: colors.borderDarkest),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.checkbox),
      ),
    ),

    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) => selectedOr(states, colors.brand, colors.borderDarkest),
      ),
    ),

    // The web app has no switch component; this follows the checkbox colors.
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => selectedOr(states, onButton, colors.borderDarkest),
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (states) =>
            selectedOr(states, colors.surfacePrimary, colors.surfaceDarker),
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) =>
            selectedOr(states, colors.surfacePrimary, colors.borderDarkest),
      ),
    ),

    // Web mobile nav (`Navbar`): no indicator, active state is color only.
    navigationBarTheme: NavigationBarThemeData(
      height: AppSizes.navBarHeight,
      elevation: 0,
      backgroundColor: colors.surfaceLighter,
      surfaceTintColor: Colors.transparent,
      indicatorColor: Colors.transparent,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: AppSizes.iconNav,
          color: selectedOr(
            states,
            colors.iconDefault,
            colors.iconSubtle.withValues(alpha: 0.8),
          ),
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => AppTypography.labelSmall.copyWith(
          color: selectedOr(
            states,
            colors.iconDefault,
            colors.iconSubtle.withValues(alpha: 0.8),
          ),
        ),
      ),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      backgroundColor: colors.surfaceLighter,
      selectedItemColor: colors.iconDefault,
      unselectedItemColor: colors.iconSubtle.withValues(alpha: 0.8),
      selectedLabelStyle: AppTypography.labelSmall,
      unselectedLabelStyle: AppTypography.labelSmall,
    ),

    // `SlidingTabs variant="pill"`
    tabBarTheme: TabBarThemeData(
      labelColor: colors.surfaceLighter,
      unselectedLabelColor: colors.textSubtle,
      labelStyle: AppTypography.labelMedium,
      unselectedLabelStyle: AppTypography.labelMedium,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: ShapeDecoration(
        color: colors.textDefault,
        shape: const StadiumBorder(),
      ),
      splashBorderRadius: BorderRadius.circular(AppRadius.full),
      dividerColor: Colors.transparent,
    ),

    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: colorScheme.inverseSurface,
        borderRadius: BorderRadius.circular(AppRadius.tooltip),
      ),
      textStyle: AppTypography.caption.copyWith(
        color: colorScheme.onInverseSurface,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s3,
        vertical: AppSpacing.s1_5,
      ),
    ),

    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppColors.primary500,
      linearTrackColor: colors.surfaceDarker,
      linearMinHeight: AppSpacing.s2,
      borderRadius: BorderRadius.circular(AppRadius.full),
    ),

    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.primary500,
      inactiveTrackColor: colors.surfaceDisabled,
      thumbColor: AppColors.primary500,
      overlayColor: AppColors.primary500.withValues(alpha: 0.12),
    ),
  );
}
