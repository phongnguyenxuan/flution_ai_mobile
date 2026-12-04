import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_card.dart';
import 'package:flutter/material.dart';

/// Trình độ hiện tại. Thứ tự ưu tiên giống `resolveStanding` bên web:
/// band → band mục tiêu → cấp CEFR → streak → nhắc luyện lần đầu.
class StandingCard extends StatelessWidget {
  final BandProgress? band;
  final double? targetBand;
  final UserLevel? level;
  final int streakDays;

  const StandingCard({
    super.key,
    this.band,
    this.targetBand,
    this.level,
    this.streakDays = 0,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final current = band?.current;
    final goal = (band?.target ?? 0) > 0 ? band!.target : targetBand;

    // `fill` null nghĩa là không vẽ vòng
    final (
      double? fill,
      String center,
      String title,
      String? detail,
    ) = switch (null) {
      _ when current != null => (
        band!.target > 0 ? (current / band!.target).clamp(0.0, 1.0) : 0.0,
        band!.label,
        'Band',
        'aiming ${band!.targetLabel}',
      ),
      _ when goal != null && goal > 0 => (
        0.0,
        '',
        'Target Band ${goal.toStringAsFixed(1)}',
        'Your first score comes after this answer',
      ),
      _ when level != null => (
        level!.next == null
            ? 1.0
            : (level!.progressPercent / 100).clamp(0.0, 1.0),
        level!.currentLevel,
        level!.levelLabel,
        level!.next == null
            ? null
            : '${level!.progressPercent}% to ${level!.next}',
      ),
      _ when streakDays > 0 => (null, '', '$streakDays-day streak', null),
      _ => (null, '', 'Start your first rep', null),
    };

    final examInDays = band?.examInDays ?? 0;

    return HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (fill != null)
                SizedBox.square(
                  dimension: 72,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: fill,
                        strokeWidth: 6,
                        strokeCap: StrokeCap.round,
                        color: AppColors.primary500,
                        backgroundColor: colors.borderDefault,
                      ),
                      Center(
                        child: Text(
                          center,
                          style: AppTypography.h3.copyWith(
                            color: colors.textDefault,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                AppIcon(
                  PhosphorIcons.fireDuotone,
                  size: 40,
                  color: colors.brand,
                ),
              const SizedBox(width: AppSpacing.s4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.titleSmall.copyWith(
                        color: colors.textDefault,
                      ),
                    ),
                    if (detail != null)
                      Text(
                        detail,
                        style: AppTypography.textSm.copyWith(
                          color: colors.textSubtle,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          // Không có vòng thì streak đã là dòng chính
          if (fill != null && streakDays > 0)
            _stat(colors, PhosphorIcons.fireDuotone, '$streakDays-day streak'),
          if (examInDays > 0)
            _stat(
              colors,
              PhosphorIcons.calendarBlankDuotone,
              'exam in $examInDays ${examInDays == 1 ? 'day' : 'days'}',
            ),
        ],
      ),
    );
  }

  Widget _stat(AppColorsExtension colors, String icon, String label) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.s4),
    child: Row(
      children: [
        AppIcon(icon, size: 20, color: colors.brand),
        const SizedBox(width: AppSpacing.s2),
        Text(
          label,
          style: AppTypography.titleSmall.copyWith(color: colors.textDefault),
        ),
      ],
    ),
  );
}
