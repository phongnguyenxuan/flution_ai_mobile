import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flutter/material.dart';

/// Theme extension for border radius
/// Access via: Theme.of(context).extension`<AppRadiusExtension>`()
@immutable
class AppRadiusExtension extends ThemeExtension<AppRadiusExtension> {
  final double button;
  final double card;
  final double input;
  final double dialog;
  final double bottomSheet;
  final double chip;
  final double container;
  final double tooltip;
  final double popover;
  final double tile;

  const AppRadiusExtension({
    required this.button,
    required this.card,
    required this.input,
    required this.dialog,
    required this.bottomSheet,
    required this.chip,
    required this.container,
    required this.tooltip,
    required this.popover,
    required this.tile,
  });

  /// Default radius values
  static AppRadiusExtension standard() {
    return const AppRadiusExtension(
      button: AppRadius.button,
      card: AppRadius.card,
      input: AppRadius.input,
      dialog: AppRadius.dialog,
      bottomSheet: AppRadius.bottomSheet,
      chip: AppRadius.chip,
      container: AppRadius.container,
      tooltip: AppRadius.tooltip,
      popover: AppRadius.popover,
      tile: AppRadius.tile,
    );
  }

  @override
  AppRadiusExtension copyWith({
    double? button,
    double? card,
    double? input,
    double? dialog,
    double? bottomSheet,
    double? chip,
    double? container,
    double? tooltip,
    double? popover,
    double? tile,
  }) {
    return AppRadiusExtension(
      button: button ?? this.button,
      card: card ?? this.card,
      input: input ?? this.input,
      dialog: dialog ?? this.dialog,
      bottomSheet: bottomSheet ?? this.bottomSheet,
      chip: chip ?? this.chip,
      container: container ?? this.container,
      tooltip: tooltip ?? this.tooltip,
      popover: popover ?? this.popover,
      tile: tile ?? this.tile,
    );
  }

  @override
  AppRadiusExtension lerp(AppRadiusExtension? other, double t) {
    if (other is! AppRadiusExtension) return this;

    return AppRadiusExtension(
      button: lerpDouble(button, other.button, t) ?? button,
      card: lerpDouble(card, other.card, t) ?? card,
      input: lerpDouble(input, other.input, t) ?? input,
      dialog: lerpDouble(dialog, other.dialog, t) ?? dialog,
      bottomSheet: lerpDouble(bottomSheet, other.bottomSheet, t) ?? bottomSheet,
      chip: lerpDouble(chip, other.chip, t) ?? chip,
      container: lerpDouble(container, other.container, t) ?? container,
      tooltip: lerpDouble(tooltip, other.tooltip, t) ?? tooltip,
      popover: lerpDouble(popover, other.popover, t) ?? popover,
      tile: lerpDouble(tile, other.tile, t) ?? tile,
    );
  }

  double? lerpDouble(double a, double b, double t) {
    return a + (b - a) * t;
  }
}
