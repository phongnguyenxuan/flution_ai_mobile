import 'dart:math';

import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

/// Một ngày trên lưới; `breakdown` là số buổi theo từng nguồn
typedef ActivityGridDay =
    ({DateTime date, int count, Map<String, int> breakdown});

const _sourceNames = {
  'ielts_practice': 'IELTS practice',
  'ielts_writing': 'Writing task',
  'mock_test': 'Mock test',
  'free_speaking': 'Free Voice-chat',
  'reading_pronunciation': 'Reading pronunciation',
};

/// Lưới mỗi cột một tuần, chạm vào ô để xem chi tiết ngày đó
class ActivityGrid extends StatefulWidget {
  final List<ActivityGridDay> days;

  /// Cạnh lớn nhất của một ô, mặc định lấp đầy bề rộng
  final double maxCell;

  const ActivityGrid({
    super.key,
    required this.days,
    this.maxCell = double.infinity,
  });

  @override
  State<ActivityGrid> createState() => _ActivityGridState();
}

class _ActivityGridState extends State<ActivityGrid> {
  static const _gap = 4.0;
  static const _labelHeight = 18.0;

  int? _selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final levels = [
      colors.heat0,
      colors.heat1,
      colors.heat2,
      AppColors.primary500,
      AppColors.primary700,
    ];
    final days = widget.days;
    final weeks = max(1, (days.length / 7).ceil());
    final caption = AppTypography.textXs.copyWith(color: colors.textSubtlest);
    final selected = _selected;

    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final cell = max(
              0.0,
              min(
                widget.maxCell,
                (constraints.maxWidth - _gap * (weeks - 1)) / weeks,
              ),
            );
            final step = cell + _gap;
            return GestureDetector(
              key: const Key('activity_grid'),
              onTapUp: (details) {
                final week = details.localPosition.dx ~/ step;
                final top = details.localPosition.dy - _labelHeight;
                final weekday = top ~/ step;
                final index = week * 7 + weekday;
                final valid = top >= 0 && weekday < 7 && index < days.length;
                setState(
                  () => _selected = valid && index != _selected ? index : null,
                );
              },
              child: CustomPaint(
                size: Size(step * weeks - _gap, _labelHeight + step * 7),
                painter: _GridPainter(
                  days: days,
                  levels: levels,
                  cell: cell,
                  selected: selected,
                  ring: colors.textDefault,
                  labelStyle: caption,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: AppSpacing.s1),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.s1,
          children: [
            Text('Less', style: caption),
            for (final color in levels)
              Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(AppRadius.xs),
                ),
              ),
            Text('More', style: caption),
          ],
        ),
        if (selected != null && selected < days.length)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s2),
            child: Text(
              _describe(days[selected]),
              textAlign: TextAlign.center,
              style: AppTypography.textSm.copyWith(color: colors.textDefault),
            ),
          ),
      ],
    );
  }

  String _describe(ActivityGridDay day) {
    final date = DateFormat.MMMEd().format(day.date);
    if (day.count <= 0) return '$date · No practice';
    return [
      date,
      '${day.count} ${day.count == 1 ? 'session' : 'sessions'}',
      for (final source in _sourceNames.entries)
        if ((day.breakdown[source.key] ?? 0) > 0)
          '${source.value} ×${day.breakdown[source.key]}',
    ].join(' · ');
  }
}

class _GridPainter extends CustomPainter {
  final List<ActivityGridDay> days;
  final List<Color> levels;
  final double cell;
  final int? selected;
  final Color ring;
  final TextStyle labelStyle;

  const _GridPainter({
    required this.days,
    required this.levels,
    required this.cell,
    required this.selected,
    required this.ring,
    required this.labelStyle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const gap = _ActivityGridState._gap;
    var labelEnd = 0.0;
    int? month;

    for (var i = 0; i < days.length; i++) {
      final day = days[i];
      final x = (i ~/ 7) * (cell + gap);

      if (i % 7 == 0 && day.date.month != month) {
        month = day.date.month;
        final label = TextPainter(
          text: TextSpan(
            text: DateFormat.MMM().format(day.date),
            style: labelStyle,
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        // Bỏ nhãn đè lên nhãn trước hoặc tràn mép phải
        if (x >= labelEnd && x + label.width <= size.width) {
          label.paint(canvas, Offset(x, 0));
          labelEnd = x + label.width + gap;
        }
        label.dispose();
      }

      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          x,
          _ActivityGridState._labelHeight + (i % 7) * (cell + gap),
          cell,
          cell,
        ),
        const Radius.circular(AppRadius.sm),
      );
      canvas.drawRRect(rect, Paint()..color = levels[day.count.clamp(0, 4)]);
      if (i == selected) {
        canvas.drawRRect(
          rect,
          Paint()
            ..color = ring
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) =>
      old.days != days ||
      old.cell != cell ||
      old.selected != selected ||
      old.ring != ring;
}
