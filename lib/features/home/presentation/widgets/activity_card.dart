import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/design_system/widgets/activity_grid.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_card.dart';
import 'package:flutter/material.dart';

/// Lưới hoạt động khoảng 6 tháng, mỗi cột là một tuần
class ActivityCard extends StatelessWidget {
  final ActivityHeatmap activity;
  final int streakDays;

  const ActivityCard({super.key, required this.activity, this.streakDays = 0});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final caption = AppTypography.textSm.copyWith(color: colors.textSubtlest);
    final total = activity.activeDaysTotal;

    return HomeCard(
      title: 'Activity',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: '$total active days',
            child: ActivityGrid(
              key: ValueKey(activity.days.firstOrNull?.date),
              days: activity.days,
            ),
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
