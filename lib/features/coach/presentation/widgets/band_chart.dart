import 'dart:math';

import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

/// Đường band theo thời gian, cùng cách tính với `chart-geometry.ts` bên web.
/// Cần ít nhất hai điểm.
class BandChart extends StatelessWidget {
  final List<BandPoint> points;
  final Color color;
  final double height;
  final double? target;

  const BandChart({
    super.key,
    required this.points,
    required this.color,
    required this.height,
    this.target,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final caption = AppTypography.textXs.copyWith(color: colors.textSubtle);
    final ticks =
        points.length < 3
            ? points
            : [points.first, points[(points.length - 1) ~/ 2], points.last];

    return Column(
      children: [
        Semantics(
          label:
              'Band from ${points.first.band.toStringAsFixed(1)} '
              'to ${points.last.band.toStringAsFixed(1)}',
          child: CustomPaint(
            size: Size(double.infinity, height),
            painter: _BandPainter(
              bands: [for (final point in points) point.band],
              color: color,
              target: target,
              targetStyle: caption.copyWith(color: colors.brand),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s1_5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final tick in ticks)
              Text(DateFormat.MMMd().format(tick.date), style: caption),
          ],
        ),
      ],
    );
  }
}

class _BandPainter extends CustomPainter {
  final List<double> bands;
  final Color color;
  final double? target;
  final TextStyle targetStyle;

  const _BandPainter({
    required this.bands,
    required this.color,
    required this.target,
    required this.targetStyle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const padY = 11.0;
    final domain = [...bands, if (target != null) target!];
    final low = domain.reduce(min) - 0.4;
    final span = max(0.5, domain.reduce(max) + 0.3 - low);
    double x(int i) => i / (bands.length - 1) * size.width;
    double y(double band) =>
        padY + (1 - (band - low) / span) * (size.height - padY * 2);

    final line = Path()..moveTo(0, y(bands.first));
    for (var i = 1; i < bands.length; i++) {
      line.lineTo(x(i), y(bands[i]));
    }
    final area =
        Path.from(line)
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0)],
        ).createShader(Offset.zero & size),
    );

    if (target case final double value) {
      final dash =
          Paint()
            ..color = targetStyle.color!.withValues(alpha: 0.6)
            ..strokeWidth = 1.2;
      for (var start = 0.0; start < size.width; start += 10) {
        canvas.drawLine(
          Offset(start, y(value)),
          Offset(min(start + 5, size.width), y(value)),
          dash,
        );
      }
      final label = TextPainter(
        text: TextSpan(
          text: 'target ${value.toStringAsFixed(1)}',
          style: targetStyle,
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      // Nhãn nằm trên đường mục tiêu, bên trái để không đè điểm mới nhất
      label.paint(canvas, Offset(0, max(0, y(value) - label.height - 1)));
      label.dispose();
    }

    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final end = Offset(size.width, y(bands.last));
    canvas.drawCircle(end, 7, Paint()..color = color.withValues(alpha: 0.18));
    canvas.drawCircle(end, 3.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_BandPainter old) =>
      old.bands.join() != bands.join() ||
      old.color != color ||
      old.target != target;
}
