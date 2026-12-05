import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/presentation/widgets/coach_card.dart';
import 'package:flution_ai/design_system/widgets/activity_grid.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

/// Nguồn của một ô đếm, bấm vào để mở chỗ luyện
enum PracticeSource { freeSpeaking, ieltsPractice, ieltsWriting, mockTest }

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
            ActivityGrid(key: ValueKey(data.from), days: data.days, maxCell: 18)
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
