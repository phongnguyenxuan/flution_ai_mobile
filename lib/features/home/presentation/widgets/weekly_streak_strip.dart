import 'dart:math';

import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flutter/material.dart';

const _dotSize = 28.0;

/// Bảy ngày trong tuần (`WeeklyStreakStrip` trên Figma)
class WeeklyStreakStrip extends StatelessWidget {
  final List<StreakDay> days;

  const WeeklyStreakStrip({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.borderDefault)),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4,
        AppSpacing.s8,
        AppSpacing.s4,
        AppSpacing.s4,
      ),
      // Tablet: giữ dải ngày gọn ở giữa
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'This week',
                style: AppTypography.textMd.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.textSubtle,
                ),
              ),
              const SizedBox(height: AppSpacing.s3),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [for (final day in days) _Day(day: day)],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Day extends StatelessWidget {
  final StreakDay day;

  const _Day({required this.day});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColorsExtension>()!;
    final light = theme.brightness == Brightness.light;
    final isToday = day.status == StreakStatus.today;

    final dot = switch (day.status) {
      StreakStatus.completed => _circle(
        light ? AppColors.primary100 : colors.surfacePrimaryLighter,
        AppIcon(LucideIcons.check, size: 14, color: colors.brand),
      ),
      StreakStatus.missed => _circle(
        light ? AppColors.neutral200 : colors.surfaceDisabled,
        AppIcon(LucideIcons.x, size: 14, color: colors.iconSubtlest),
      ),
      StreakStatus.today => CustomPaint(
        size: const Size.square(_dotSize),
        painter: _TodayRingPainter(
          track: light ? AppColors.neutral200 : colors.surfaceDisabled,
          progress: AppColors.primary500,
        ),
      ),
      StreakStatus.upcoming => CustomPaint(
        painter: _DashedCirclePainter(colors.iconSubtlest),
        child: SizedBox.square(
          dimension: _dotSize,
          child: Center(
            child: Text(
              '${day.date}',
              style: AppTypography.textSm.copyWith(
                fontWeight: FontWeight.w500,
                color: colors.iconSubtlest,
              ),
            ),
          ),
        ),
      ),
    };

    return Semantics(
      label: '${day.day}, ${day.status.name}',
      excludeSemantics: true,
      child: Column(
        children: [
          dot,
          const SizedBox(height: AppSpacing.s1_5),
          Text(
            day.day,
            style: AppTypography.textSm.copyWith(
              fontWeight: FontWeight.w600,
              color: isToday ? colors.textDefault : colors.textSubtlest,
            ),
          ),
          const SizedBox(height: AppSpacing.s1_5),
          Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isToday ? AppColors.primary500 : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(Color color, Widget child) => Container(
    width: _dotSize,
    height: _dotSize,
    alignment: Alignment.center,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    child: child,
  );
}

/// Vòng 70% của ngày hôm nay, cùng tỉ lệ với web
class _TodayRingPainter extends CustomPainter {
  final Color track;
  final Color progress;

  const _TodayRingPainter({required this.track, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round;
    final rect = (Offset.zero & size).deflate(2.5);
    canvas.drawArc(rect, 0, 2 * pi, false, paint..color = track);
    canvas.drawArc(rect, -pi / 2, 2 * pi * 0.7, false, paint..color = progress);
  }

  @override
  bool shouldRepaint(_TodayRingPainter old) =>
      old.track != track || old.progress != progress;
}

class _DashedCirclePainter extends CustomPainter {
  static const _dashes = 14;

  final Color color;

  const _DashedCirclePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = color.withValues(alpha: 0.6);
    final rect = (Offset.zero & size).deflate(0.5);
    const step = 2 * pi / _dashes;
    for (var i = 0; i < _dashes; i++) {
      canvas.drawArc(rect, i * step, step * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter old) => old.color != color;
}
