import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Cung tròn 90% quay quanh nút khi đang ghi
class MicArcPainter extends CustomPainter {
  final Color color;
  final double turn;

  const MicArcPainter({required this.color, required this.turn});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawArc(
      Rect.fromCircle(center: size.center(Offset.zero), radius: 53),
      turn * 2 * math.pi,
      0.9 * 2 * math.pi,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(MicArcPainter old) =>
      old.turn != turn || old.color != color;
}
