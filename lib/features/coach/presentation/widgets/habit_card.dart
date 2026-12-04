import 'dart:math';

import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/presentation/widgets/coach_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

/// Nguồn của một ô đếm, bấm vào để mở chỗ luyện
enum PracticeSource { freeSpeaking, ieltsPractice, ieltsWriting, mockTest }

const _sourceNames = {
  'ielts_practice': 'IELTS practice',
  'ielts_writing': 'Writing task',
  'mock_test': 'Mock test',
  'free_speaking': 'Free Voice-chat',
  'reading_pronunciation': 'Reading pronunciation',
};

/// "Activity & habit": câu nhận xét, lưới theo ngày có lùi/tiến và 4 ô đếm
class HabitCard extends StatelessWidget {
  final CoachActivity? activity;
  final bool isLoading;
  final bool hasNewer;
  final int currentStreak;
  final int longestStreak;
  final SourceCounts counts;
  final VoidCallback onOlder;
  final VoidCallback onNewer;
  final ValueChanged<PracticeSource> onSource;

  const HabitCard({
    super.key,
    required this.activity,
    required this.isLoading,
    required this.hasNewer,
    required this.currentStreak,
    required this.longestStreak,
    required this.counts,
    required this.onOlder,
    required this.onNewer,
    required this.onSource,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final data = activity;
    final active = data?.activeDaysTotal ?? 0;
    final subtle = AppTypography.textSm.copyWith(color: colors.textSubtle);

    return CoachCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Activity & habit',
                  style: AppTypography.textMd.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.textSubtle,
                  ),
                ),
              ),
              if (data != null && (data.days.isNotEmpty || hasNewer)) ...[
                _PagerButton(
                  tooltip: 'Earlier period',
                  icon: PhosphorIcons.caretLeft,
                  onPressed: data.hasOlder && !isLoading ? onOlder : null,
                ),
                Text(_rangeLabel(data), style: subtle),
                _PagerButton(
                  tooltip: 'Later period',
                  icon: PhosphorIcons.caretRight,
                  onPressed: hasNewer && !isLoading ? onNewer : null,
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.s2),
          CoachLine(
            currentStreak > 0
                ? '🔥 $currentStreak day streak — your best is $longestStreak. '
                    '$active active days in all.'
                : "$active active days so far — let's start a streak.",
          ),
          const SizedBox(height: AppSpacing.s4),
          if (data == null && isLoading)
            const Center(child: CircularProgressIndicator())
          else if (data != null && data.firstActivityDate != null)
            _Heatmap(key: ValueKey(data.from), days: data.days)
          else
            Text('Your activity will fill in as you practise.', style: subtle),
          const SizedBox(height: AppSpacing.s4),
          _tiles(colors),
        ],
      ),
    );
  }

  String _rangeLabel(CoachActivity data) {
    final (from, to) = (data.from, data.to);
    if (from == null || to == null) return '';
    final a = DateFormat.MMM().format(from);
    final b = DateFormat.MMM().format(to);
    return a == b ? a : '$a – $b';
  }

  Widget _tiles(AppColorsExtension colors) {
    Widget tile(
      PracticeSource source,
      String icon,
      Color color,
      Color tint,
      int value,
      String label,
    ) => Expanded(
      child: InkWell(
        key: Key('coach_source_${source.name}'),
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        onTap: () => onSource(source),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s2),
          child: Row(
            children: [
              CoachIconTile(
                size: 40,
                color: tint,
                child: AppIcon(icon, size: 20, color: color),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$value',
                      style: AppTypography.h3.copyWith(
                        color: colors.textDefault,
                      ),
                    ),
                    Text(
                      label,
                      style: AppTypography.textSm.copyWith(
                        color: colors.textSubtle,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return Column(
      spacing: AppSpacing.s2,
      children: [
        Row(
          spacing: AppSpacing.s2,
          children: [
            tile(
              PracticeSource.freeSpeaking,
              PhosphorIcons.chatCircleDotsDuotone,
              colors.skillSpeaking,
              colors.skillSpeakingTint,
              counts.freeSpeaking,
              'free Voice-chat',
            ),
            tile(
              PracticeSource.ieltsPractice,
              PhosphorIcons.cardsThreeDuotone,
              colors.skillSpeaking,
              colors.skillSpeakingTint,
              counts.ieltsPractice,
              'IELTS practice',
            ),
          ],
        ),
        Row(
          spacing: AppSpacing.s2,
          children: [
            tile(
              PracticeSource.ieltsWriting,
              PhosphorIcons.pencilSimpleDuotone,
              colors.skillWriting,
              colors.skillWritingTint,
              counts.ieltsWriting,
              'writing tasks',
            ),
            tile(
              PracticeSource.mockTest,
              PhosphorIcons.graduationCapDuotone,
              colors.exam,
              colors.examTint,
              counts.mockTest,
              'mock tests',
            ),
          ],
        ),
      ],
    );
  }
}

class _PagerButton extends StatelessWidget {
  final String tooltip;
  final String icon;
  final VoidCallback? onPressed;

  const _PagerButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return IconButton(
      tooltip: tooltip,
      visualDensity: VisualDensity.compact,
      onPressed: onPressed,
      icon: AppIcon(
        icon,
        size: 14,
        color: onPressed == null ? colors.textDisabled : colors.textSubtle,
      ),
    );
  }
}

/// Lưới mỗi cột một tuần, chạm vào ô để xem chi tiết ngày đó
class _Heatmap extends StatefulWidget {
  final List<HeatDay> days;

  const _Heatmap({super.key, required this.days});

  @override
  State<_Heatmap> createState() => _HeatmapState();
}

class _HeatmapState extends State<_Heatmap> {
  static const _gap = 4.0;
  static const _maxCell = 18.0;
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
                _maxCell,
                (constraints.maxWidth - _gap * (weeks - 1)) / weeks,
              ),
            );
            final step = cell + _gap;
            return GestureDetector(
              key: const Key('coach_heatmap'),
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
                painter: _HeatmapPainter(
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

  String _describe(HeatDay day) {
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

class _HeatmapPainter extends CustomPainter {
  final List<HeatDay> days;
  final List<Color> levels;
  final double cell;
  final int? selected;
  final Color ring;
  final TextStyle labelStyle;

  const _HeatmapPainter({
    required this.days,
    required this.levels,
    required this.cell,
    required this.selected,
    required this.ring,
    required this.labelStyle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const gap = _HeatmapState._gap;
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
          _HeatmapState._labelHeight + (i % 7) * (cell + gap),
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
  bool shouldRepaint(_HeatmapPainter old) =>
      old.days != days ||
      old.cell != cell ||
      old.selected != selected ||
      old.ring != ring;
}
