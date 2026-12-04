import 'dart:math';

import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/presentation/widgets/band_chart.dart';
import 'package:flution_ai/features/coach/presentation/widgets/coach_card.dart';
import 'package:flutter/material.dart';

enum _Range {
  week('Week', 7),
  month('Month', 30),
  all('All', null);

  final String label;
  final int? days;

  const _Range(this.label, this.days);
}

/// Vòng band, mục tiêu và biểu đồ "Your climb"
class ReadinessCard extends StatefulWidget {
  final CoachProfile coach;
  final double? targetBand;
  final VoidCallback onSetTarget;

  const ReadinessCard({
    super.key,
    required this.coach,
    required this.targetBand,
    required this.onSetTarget,
  });

  @override
  State<ReadinessCard> createState() => _ReadinessCardState();
}

class _ReadinessCardState extends State<ReadinessCard> {
  var _range = _Range.all;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final coach = widget.coach;
    final target = widget.targetBand;
    final band = coach.overallBand;

    final days = _range.days;
    final cutoff =
        days == null ? null : DateTime.now().subtract(Duration(days: days));
    final points = [
      for (final point in coach.trajectory)
        if (cutoff == null || !point.date.isBefore(cutoff)) point,
    ];
    final climbing = points.length >= 2 && points.last.band > points.first.band;
    // Khoảng cách tính từ band trên vòng, để pill và vòng luôn khớp
    final gap = band == null || target == null ? null : target - band;
    final toGo = gap != null && gap > 0 ? gap.toStringAsFixed(1) : null;

    final line =
        target == null
            ? "You're climbing — but I can coach you sharper with a goal. "
                'What band are you aiming for?'
            : climbing && toGo != null
            ? "You're climbing toward your ${formatBand(target)} target — "
                '$toGo band to go.'
            : "You're at ${formatBand(band)}, working toward your "
                '${formatBand(target)} target.';

    final detail = AppTypography.textSm.copyWith(color: colors.textSubtle);

    return CoachCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CoachLine(line),
          const SizedBox(height: AppSpacing.s4),
          Row(
            children: [
              SizedBox.square(
                dimension: 104,
                child: CustomPaint(
                  painter: _RingPainter(
                    progress: ((band ?? 0) / 9).clamp(0, 1),
                    color: colors.brand,
                    track: colors.borderDefault,
                  ),
                  child: Center(
                    child: Text(
                      formatBand(band),
                      style: AppTypography.text4xl.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.textDefault,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.s1_5,
                  children: [
                    if (target == null)
                      OutlinedButton(
                        onPressed: widget.onSetTarget,
                        child: const Text('Set a target band'),
                      )
                    else
                      _TargetPill(
                        toGo == null
                            ? 'Target ${formatBand(target)}'
                            : 'Target ${formatBand(target)} · $toGo to go',
                      ),
                    if (coach.daysToExam case final int left when left > 0)
                      Row(
                        children: [
                          AppIcon(
                            PhosphorIcons.hourglassMediumDuotone,
                            size: 14,
                            color: colors.textSubtle,
                          ),
                          const SizedBox(width: AppSpacing.s1),
                          Flexible(
                            child: Text(
                              '$left days to your exam',
                              style: detail,
                            ),
                          ),
                        ],
                      ),
                    if (coach.isConfident)
                      Text(
                        'Based on ${coach.scoredCount} scored sessions',
                        style: detail.copyWith(color: colors.textSubtlest),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.s2,
              runSpacing: AppSpacing.s1,
              children: [
                Text(
                  'Your climb',
                  style: detail.copyWith(fontWeight: FontWeight.w500),
                ),
                _RangeTabs(
                  selected: _range,
                  onSelected: (range) => setState(() => _range = range),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s3),
          if (points.length < 2)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s4),
              child: Text(
                'Your climb appears after a few scored sessions.',
                style: detail.copyWith(color: colors.textSubtlest),
              ),
            )
          else ...[
            BandChart(
              points: points,
              color: colors.brand,
              height: 92,
              target: target,
            ),
            if (target == null)
              Text('Set a target to see your gap and pace.', style: detail),
          ],
        ],
      ),
    );
  }
}

class _TargetPill extends StatelessWidget {
  final String text;

  const _TargetPill(this.text);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s3,
        vertical: AppSpacing.s1,
      ),
      decoration: BoxDecoration(
        color: colors.surfacePrimaryLighter,
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: colors.borderPrimaryLighter),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(PhosphorIcons.targetDuotone, size: 14, color: colors.brand),
          const SizedBox(width: AppSpacing.s1_5),
          Flexible(
            child: Text(
              text,
              style: AppTypography.textXs.copyWith(
                fontWeight: FontWeight.w500,
                color: colors.brand,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RangeTabs extends StatelessWidget {
  final _Range selected;
  final ValueChanged<_Range> onSelected;

  const _RangeTabs({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final pill = BorderRadius.circular(AppRadius.full);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s0_5),
      decoration: BoxDecoration(
        color: colors.surfaceSunken,
        borderRadius: pill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final range in _Range.values)
            Semantics(
              button: true,
              selected: range == selected,
              child: Material(
                color:
                    range == selected
                        ? colors.surfaceLighter
                        : Colors.transparent,
                borderRadius: pill,
                child: InkWell(
                  borderRadius: pill,
                  onTap: () => onSelected(range),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s3,
                      vertical: AppSpacing.s1_5,
                    ),
                    child: Text(
                      range.label,
                      style: AppTypography.textSm.copyWith(
                        fontWeight: FontWeight.w500,
                        color:
                            range == selected
                                ? colors.textDefault
                                : colors.textSubtle,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Color track;

  const _RingPainter({
    required this.progress,
    required this.color,
    required this.track,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 8.0;
    final rect = (Offset.zero & size).deflate(stroke);
    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..color = track;
    canvas.drawArc(rect, 0, 2 * pi, false, paint);
    if (progress <= 0) return;
    paint
      ..color = color
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, -pi / 2, 2 * pi * progress, false, paint);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color || old.track != track;
}
