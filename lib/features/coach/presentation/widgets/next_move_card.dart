import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/component_styles.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/presentation/widgets/coach_card.dart';
import 'package:flutter/material.dart';

/// Việc nên làm tiếp: tiêu chí yếu nhất, chưa có điểm thì gợi ý bắt đầu
class NextMoveCard extends StatelessWidget {
  final SkillGap? gap;
  final double? targetBand;
  final bool onPace;
  final ValueChanged<CoachSkill> onPractice;

  const NextMoveCard({
    super.key,
    required this.gap,
    required this.targetBand,
    required this.onPace,
    required this.onPractice,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final gap = this.gap;
    final headline = AppTypography.textXl.copyWith(
      fontWeight: FontWeight.w600,
      color: colors.textDefault,
    );
    final sub = AppTypography.textSm.copyWith(color: colors.textSubtle);

    TextSpan highlight(String text) => TextSpan(
      text: text,
      style: const TextStyle(
        decoration: TextDecoration.underline,
        decorationColor: AppColors.attention,
        decorationThickness: 2,
      ),
    );

    return CoachCard(
      color: colors.surfacePrimaryLighter,
      borderColor: colors.borderPrimaryLighter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CoachIconTile(
            color: colors.surfaceLighter,
            borderColor: colors.borderPrimaryLighter,
            child: AppIcon(
              PhosphorIcons.compassDuotone,
              size: 22,
              color: colors.brand,
            ),
          ),
          const SizedBox(height: AppSpacing.s4),
          if (gap == null) ...[
            Text.rich(
              TextSpan(
                children: [
                  const TextSpan(text: 'Start with '),
                  highlight('Grammar in Speaking'),
                  const TextSpan(text: ' — your first weak spot.'),
                ],
              ),
              style: headline,
            ),
            const SizedBox(height: AppSpacing.s1),
            Text("One focused session, and I'll sharpen the read.", style: sub),
          ] else ...[
            Text(
              'Your coach says',
              style: AppTypography.textSm.copyWith(
                fontWeight: FontWeight.w500,
                color: colors.brand,
              ),
            ),
            const SizedBox(height: AppSpacing.s1),
            Text.rich(
              TextSpan(
                children: [
                  const TextSpan(text: "I'd put your time on "),
                  highlight(
                    '${skillName(gap.skill)} — '
                    '${criterionName(gap.criterion)} '
                    '(${formatBand(gap.value)})',
                  ),
                  TextSpan(
                    text:
                        onPace && targetBand != null
                            ? " next. Tighten it and you're on pace for "
                                '${formatBand(targetBand)}.'
                            : ' next.',
                  ),
                ],
              ),
              style: headline,
            ),
            const SizedBox(height: AppSpacing.s2),
            Text(
              'One focused ${skillName(gap.skill).toLowerCase()} session is '
              'the fastest way to close it.',
              style: sub,
            ),
            const SizedBox(height: AppSpacing.s4),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                key: const Key('coach_next_move'),
                style: AppButtonStyles.large,
                onPressed: () => onPractice(gap.skill),
                child: Text('Practice ${skillName(gap.skill)} →'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
