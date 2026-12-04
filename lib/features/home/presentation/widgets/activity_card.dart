import 'dart:math';

import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_card.dart';
import 'package:flutter/material.dart';

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

const _gap = 3.0;

/// Lưới hoạt động khoảng 6 tháng, mỗi cột là một tuần
class ActivityCard extends StatelessWidget {
  final ActivityHeatmap activity;
  final int streakDays;

  const ActivityCard({super.key, required this.activity, this.streakDays = 0});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColorsExtension>()!;
    // `--color-heat-0..2` bên web, hai mức đậm là primary
    final levels = [
      theme.brightness == Brightness.light
          ? const Color(0xFFEDF0E8)
          : colors.surfaceDisabled,
      const Color(0xFFD8E79C),
      const Color(0xFFBCD566),
      AppColors.primary500,
      AppColors.primary700,
    ];
    final days = activity.days;
    final weeks = (days.length / 7).ceil();
    final caption = AppTypography.textSm.copyWith(color: colors.textSubtlest);
    final total = activity.activeDaysTotal;

    return HomeCard(
      title: 'Activity',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: '$total active days',
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cell = max(
                  0.0,
                  (constraints.maxWidth - _gap * (weeks - 1)) / max(weeks, 1),
                );
                return CustomPaint(
                  size: Size(constraints.maxWidth, 18 + 7 * (cell + _gap)),
                  painter: _HeatmapPainter(
                    days: days,
                    levels: levels,
                    cell: cell,
                    labelStyle: caption,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          Row(
            children: [
              Text('Less', style: caption),
              for (final color in levels)
                Container(
                  width: 11,
                  height: 11,
                  margin: const EdgeInsets.only(left: 4),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              const SizedBox(width: 4),
              Text('More', style: caption),
            ],
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(
            [
              if (streakDays > 0) '$streakDays-day streak',
              '$total active ${total == 1 ? 'day' : 'days'}',
            ].join(' · '),
            style: caption.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _HeatmapPainter extends CustomPainter {
  final List<({DateTime date, int count})> days;
  final List<Color> levels;
  final double cell;
  final TextStyle labelStyle;

  const _HeatmapPainter({
    required this.days,
    required this.levels,
    required this.cell,
    required this.labelStyle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    var labelEnd = 0.0;
    int? month;

    for (var i = 0; i < days.length; i++) {
      final day = days[i];
      final x = (i ~/ 7) * (cell + _gap);

      if (i % 7 == 0 && day.date.month != month) {
        month = day.date.month;
        final label = TextPainter(
          text: TextSpan(text: _months[month - 1], style: labelStyle),
          textDirection: TextDirection.ltr,
        )..layout();
        // Bỏ nhãn đè lên nhãn trước hoặc tràn mép phải
        if (x >= labelEnd && x + label.width <= size.width) {
          label.paint(canvas, Offset(x, 0));
          labelEnd = x + label.width + 4;
        }
        label.dispose();
      }

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, 18 + (i % 7) * (cell + _gap), cell, cell),
          const Radius.circular(2),
        ),
        Paint()..color = levels[day.count.clamp(0, 4)],
      );
    }
  }

  @override
  bool shouldRepaint(_HeatmapPainter old) =>
      old.days != days || old.cell != cell || old.levels[0] != levels[0];
}
