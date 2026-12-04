import 'package:flutter/material.dart';

/// Design token: Box shadows (`--shadow-*` on web).
class AppShadows {
  AppShadows._();

  static const List<BoxShadow> regularXs = [
    BoxShadow(color: Color(0x3DE4E5E7), offset: Offset(0, 1), blurRadius: 2),
  ];
  static const List<BoxShadow> regularSm = [
    BoxShadow(color: Color(0x0A1B1C1D), offset: Offset(0, 2), blurRadius: 4),
  ];
  static const List<BoxShadow> regularMd = [
    BoxShadow(
      color: Color(0x1A585C5F),
      offset: Offset(0, 16),
      blurRadius: 32,
      spreadRadius: -12,
    ),
  ];
  static const List<BoxShadow> regularLg = [
    BoxShadow(
      color: Color(0x29585C5F),
      offset: Offset(0, 16),
      blurRadius: 40,
      spreadRadius: -8,
    ),
  ];
  static const List<BoxShadow> regularXl = [
    BoxShadow(
      color: Color(0x80585C5F),
      offset: Offset(0, 24),
      blurRadius: 56,
      spreadRadius: -4,
    ),
  ];
  static const List<BoxShadow> regular2xl = [
    BoxShadow(
      color: Color(0x33585C5F),
      offset: Offset(0, 40),
      blurRadius: 96,
      spreadRadius: -8,
    ),
  ];
  static const List<BoxShadow> cardTopic = [
    BoxShadow(
      color: Color(0x0D6D6D6D),
      offset: Offset(0, 7),
      blurRadius: 40,
      spreadRadius: -10,
    ),
  ];

  /// Dialogs, popovers, menus and toasts.
  static const List<BoxShadow> overlay = [
    BoxShadow(color: Color(0x0F101828), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(
      color: Color(0x47101828),
      offset: Offset(0, 16),
      blurRadius: 36,
      spreadRadius: -18,
    ),
  ];
}
