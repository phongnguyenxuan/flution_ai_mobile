import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flutter/material.dart';

/// Web `Button` variants and sizes that have no Material theme slot.
///
/// `default` is `FilledButton`, `outline` is `OutlinedButton` and `ghost` is
/// `TextButton`. Pass these as `FilledButton(style: ...)`; combine a variant
/// with a size using `variant.merge(size)`.
class AppButtonStyles {
  AppButtonStyles._();

  static AppColorsExtension _colors(BuildContext context) =>
      Theme.of(context).extension<AppColorsExtension>()!;

  static ButtonStyle _filled(
    BuildContext context,
    Color background,
    Color foreground,
  ) {
    final colors = _colors(context);
    return ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.disabled)
                ? colors.surfaceDisabled.withValues(alpha: 0.5)
                : background,
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.disabled)
                ? colors.textDisabled.withValues(alpha: 0.5)
                : foreground,
      ),
    );
  }

  static ButtonStyle secondary(BuildContext context) {
    final colors = _colors(context);
    return _filled(context, colors.surfaceDarker, colors.textDefault);
  }

  static ButtonStyle destructive(BuildContext context) =>
      _filled(context, _colors(context).surfaceCritical, AppColors.white);

  static ButtonStyle live(BuildContext context) =>
      _filled(context, _colors(context).surfaceLive, AppColors.white);

  static ButtonStyle link(BuildContext context) => _filled(
    context,
    Colors.transparent,
    _colors(context).textDefault,
  ).copyWith(
    backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
  );

  static ButtonStyle _size(double horizontal, double height) => ButtonStyle(
    padding: WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: horizontal),
    ),
    minimumSize: WidgetStatePropertyAll(Size(0, height)),
  );

  static final ButtonStyle small = _size(
    AppSpacing.s3,
    AppSizes.buttonHeightSmall,
  );
  static final ButtonStyle medium = _size(
    AppSpacing.s6,
    AppSizes.buttonHeightMedium,
  );
  static final ButtonStyle large = _size(
    AppSpacing.s8,
    AppSizes.buttonHeightLarge,
  );
}

/// Web `Textarea`: same colors as the input, card radius instead of a pill.
class AppInputStyles {
  AppInputStyles._();

  static InputDecoration textarea(BuildContext context, {String? hintText}) {
    final theme = Theme.of(context).inputDecorationTheme;

    InputBorder? reshape(InputBorder? border) =>
        border is OutlineInputBorder
            ? border.copyWith(
              borderRadius: BorderRadius.circular(AppRadius.textarea),
            )
            : border;

    return InputDecoration(
      hintText: hintText,
      border: reshape(theme.border),
      enabledBorder: reshape(theme.enabledBorder),
      disabledBorder: reshape(theme.disabledBorder),
      focusedBorder: reshape(theme.focusedBorder),
      errorBorder: reshape(theme.errorBorder),
      focusedErrorBorder: reshape(theme.focusedErrorBorder),
    );
  }
}
