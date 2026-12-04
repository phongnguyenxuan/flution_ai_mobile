import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_card.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

/// Tiêu đề thẻ kèm các nút bên phải
class CardTitleRow extends StatelessWidget {
  final String title;
  final Widget? below;
  final List<Widget> actions;

  const CardTitleRow({
    super.key,
    required this.title,
    this.below,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.h3.copyWith(color: colors.textDefault),
              ),
              if (below case final Widget child) ...[
                const SizedBox(height: AppSpacing.s1),
                child,
              ],
            ],
          ),
        ),
        ...actions,
      ],
    );
  }
}

class IeltsGoalCard extends StatelessWidget {
  final ProfileInfo profile;
  final VoidCallback onEdit;

  const IeltsGoalCard({super.key, required this.profile, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final examDate = profile.examDate;

    Widget field(String label, String? value) => Padding(
      padding: const EdgeInsets.only(top: AppSpacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.textXs.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.textSubtle,
            ),
          ),
          Text(
            value ?? 'Not set',
            style: AppTypography.textSm.copyWith(
              fontWeight: value == null ? FontWeight.w400 : FontWeight.w600,
              color: value == null ? colors.textSubtle : colors.textDefault,
            ),
          ),
        ],
      ),
    );

    return HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardTitleRow(
            title: 'IELTS goal',
            actions: [
              if (profile.hasIeltsGoal)
                IconButton(
                  tooltip: 'Edit IELTS goal',
                  onPressed: onEdit,
                  icon: const AppIcon(PhosphorIcons.pencilSimple, size: 16),
                ),
            ],
          ),
          if (profile.hasIeltsGoal) ...[
            field('Target band', profile.targetBand?.toStringAsFixed(1)),
            field(
              'Exam date',
              examDate == null
                  ? null
                  : DateFormat('MMM d, yyyy').format(examDate),
            ),
            field('Weakest area', profile.weakestArea),
          ] else ...[
            const SizedBox(height: AppSpacing.s3),
            Text(
              'Set a target band and exam date to get a plan that fits.',
              style: AppTypography.textSm.copyWith(color: colors.textSubtle),
            ),
            const SizedBox(height: AppSpacing.s3),
            FilledButton(onPressed: onEdit, child: const Text('Set my goal')),
          ],
        ],
      ),
    );
  }
}

class PlanCard extends StatelessWidget {
  final PracticePlan? plan;
  final double? targetBand;
  final VoidCallback onEdit;
  final VoidCallback onToggle;

  const PlanCard({
    super.key,
    required this.plan,
    required this.targetBand,
    required this.onEdit,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final plan = this.plan;
    final subtle = AppTypography.textSm.copyWith(color: colors.textSubtle);

    if (plan == null) {
      return HomeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CardTitleRow(title: 'Practice plan'),
            const SizedBox(height: AppSpacing.s2),
            Text('Set yours now to stay consistent.', style: subtle),
            const SizedBox(height: AppSpacing.s3),
            FilledButton(onPressed: onEdit, child: const Text('Create plan')),
          ],
        ),
      );
    }

    final statusColor = plan.isActive ? colors.textSuccess : colors.textSubtle;
    final band = targetBand?.toStringAsFixed(1);
    final goal = switch (plan.goal) {
      'ielts' => band == null ? 'IELTS' : 'IELTS $band',
      '' => '—',
      final other => other[0].toUpperCase() + other.substring(1),
    };

    Widget item(String icon, String label, String value) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ToneIcon(
          color: colors.surfaceDarker,
          child: AppIcon(icon, size: 18, color: colors.iconSubtlest),
        ),
        const SizedBox(width: AppSpacing.s3),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.textXs.copyWith(color: colors.textSubtle),
            ),
            Text(
              value,
              style: AppTypography.textMd.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.textDefault,
              ),
            ),
          ],
        ),
      ],
    );

    return HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardTitleRow(
            title: 'Practice plan',
            below: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s2,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Text(
                plan.isActive ? 'Active' : 'Paused',
                style: AppTypography.textXs.copyWith(
                  fontWeight: FontWeight.w500,
                  color: statusColor,
                ),
              ),
            ),
            actions: [
              IconButton(
                tooltip: 'Edit plan',
                onPressed: onEdit,
                icon: const AppIcon(PhosphorIcons.pencilSimple, size: 16),
              ),
              IconButton(
                tooltip: plan.isActive ? 'Pause plan' : 'Resume plan',
                onPressed: onToggle,
                icon: AppIcon(
                  plan.isActive
                      ? PhosphorIcons.pauseCircle
                      : PhosphorIcons.playCircle,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          Wrap(
            spacing: AppSpacing.s6,
            runSpacing: AppSpacing.s3,
            children: [
              item(PhosphorIcons.targetDuotone, 'Goal', goal),
              item(
                PhosphorIcons.bellDuotone,
                'Daily minutes',
                '${plan.minutesPerDay} min',
              ),
              item(PhosphorIcons.clockDuotone, 'Reminder', plan.reminder),
            ],
          ),
        ],
      ),
    );
  }
}
