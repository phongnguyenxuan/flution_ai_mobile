import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/presentation/widgets/band_chart.dart';
import 'package:flution_ai/features/coach/presentation/widgets/coach_card.dart';
import 'package:flutter/material.dart';

/// Một kỹ năng: band, đường đi lên và từng tiêu chí
class SkillCard extends StatelessWidget {
  final CoachSkill skill;
  final SkillProgress progress;
  final bool isFocus;
  final String record;
  final String? note;
  final VoidCallback onInsights;
  final VoidCallback onPractice;

  const SkillCard({
    super.key,
    required this.skill,
    required this.progress,
    required this.isFocus,
    required this.record,
    this.note,
    required this.onInsights,
    required this.onPractice,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final name = skillName(skill);
    final speaking = skill == CoachSkill.speaking;
    final tone = speaking ? colors.skillSpeaking : colors.skillWriting;
    final current = progress.current;
    final present = [
      for (final key in skill.criteria)
        if (current.containsKey(key)) key,
    ];
    final weakest =
        present.isEmpty
            ? null
            : present.reduce((lo, k) => current[k]! < current[lo]! ? k : lo);
    final subtle = AppTypography.textSm.copyWith(color: colors.textSubtle);
    final points = progress.climb;

    return CoachCard(
      borderColor: isFocus ? colors.borderPrimaryLighter : null,
      onTap: onInsights,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CoachIconTile(
                color:
                    speaking
                        ? colors.skillSpeakingTint
                        : colors.skillWritingTint,
                child: AppIcon(
                  speaking
                      ? PhosphorIcons.microphoneDuotone
                      : PhosphorIcons.pencilSimpleDuotone,
                  size: 22,
                  color: tone,
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              // Màn hẹp thì thẻ "Focus this week" xuống dòng dưới tên
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.s2,
                  runSpacing: AppSpacing.s1,
                  children: [
                    Text(
                      name,
                      style: AppTypography.textXl.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.textDefault,
                      ),
                    ),
                    if (isFocus) const _FocusTag(),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s2),
              Text(
                formatBand(progress.band),
                style: AppTypography.text2xl.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.textDefault,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          if (points.length >= 2) ...[
            _ClimbLabel(skill: name, points: points, color: tone),
            BandChart(points: points, color: tone, height: 56),
            const SizedBox(height: AppSpacing.s3),
          ],
          for (final key in present)
            _CriterionRow(
              name: criterionName(key),
              value: current[key]!,
              isWeak: key == weakest,
            ),
          if (present.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.s2),
              child: Text(
                'Not enough data yet — do a session to start your climb.',
                style: subtle,
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.s2,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    foregroundColor: colors.brand,
                  ),
                  onPressed: onInsights,
                  child: const Text('View insights →'),
                ),
                OutlinedButton(
                  key: Key('coach_practice_${skill.name}'),
                  onPressed: onPractice,
                  child: Text('Practice $name →'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s3),
          Text(record, style: subtle),
          if (note case final String text) ...[
            const SizedBox(height: AppSpacing.s2),
            Text(text, style: subtle.copyWith(color: colors.textSubtlest)),
          ],
        ],
      ),
    );
  }
}

class _FocusTag extends StatelessWidget {
  const _FocusTag();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s2_5,
        vertical: AppSpacing.s0_5,
      ),
      decoration: BoxDecoration(
        color: colors.attentionTint,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        'Focus this week',
        style: AppTypography.textXs.copyWith(
          fontWeight: FontWeight.w600,
          color: colors.attention,
        ),
      ),
    );
  }
}

class _ClimbLabel extends StatelessWidget {
  final String skill;
  final List<BandPoint> points;
  final Color color;

  const _ClimbLabel({
    required this.skill,
    required this.points,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final from = roundToBand(points.first.band);
    final to = roundToBand(points.last.band);
    final growth = to - from;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s1),
      child: Text.rich(
        growth == 0
            ? TextSpan(text: '$skill steady at ${formatBand(to)}')
            : TextSpan(
              children: [
                TextSpan(text: '$skill climb '),
                TextSpan(
                  text: '${formatBand(from)} → ${formatBand(to)}',
                  style: TextStyle(color: color),
                ),
                if (growth > 0)
                  TextSpan(text: ' · +${formatBand(growth)} since you started'),
              ],
            ),
        style: AppTypography.textXs.copyWith(
          fontWeight: FontWeight.w500,
          color: colors.textSubtle,
        ),
      ),
    );
  }
}

class _CriterionRow extends StatelessWidget {
  final String name;
  final double value;
  final bool isWeak;

  const _CriterionRow({
    required this.name,
    required this.value,
    required this.isWeak,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s3),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.textMd.copyWith(
                    fontWeight: isWeak ? FontWeight.w500 : FontWeight.w400,
                    color: isWeak ? colors.textDefault : colors.textSubtle,
                  ),
                ),
                if (isWeak)
                  Text(
                    'focus here',
                    style: AppTypography.textXs.copyWith(
                      fontWeight: FontWeight.w500,
                      color: colors.attention,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: LinearProgressIndicator(
              value: (value / 9).clamp(0, 1),
              minHeight: 8,
              borderRadius: BorderRadius.circular(AppRadius.full),
              backgroundColor: colors.borderDefault,
              color: isWeak ? colors.attention : AppColors.primary500,
            ),
          ),
          const SizedBox(width: AppSpacing.s3),
          SizedBox(
            width: 28,
            child: Text(
              formatBand(value),
              textAlign: TextAlign.right,
              style: AppTypography.textMd.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.textDefault,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
