import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';
import 'package:flutter/material.dart';

/// Icon tròn, tiêu đề và mô tả phía trên một khối (`SectionHeader` bên web)
class SectionHeader extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;

  const SectionHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Row(
      children: [
        _Box(
          size: 36,
          radius: AppRadius.full,
          color: colors.surfacePrimaryLighter,
          child: AppIcon(icon, size: 20, color: colors.brand),
        ),
        const SizedBox(width: AppSpacing.s3),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.textBase.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.textDefault,
                ),
              ),
              Text(
                subtitle,
                style: AppTypography.textXs.copyWith(color: colors.textSubtle),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Ô vuông bo góc chứa một icon ở giữa
class _Box extends StatelessWidget {
  final double size;
  final double radius;
  final Color color;
  final Widget child;

  const _Box({
    required this.size,
    required this.radius,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
    ),
    child: child,
  );
}

/// Khung bấm được của các thẻ trên tab IELTS
class _Tappable extends StatelessWidget {
  final Color color;
  final Color borderColor;
  final VoidCallback onTap;
  final Widget child;

  const _Tappable({
    super.key,
    required this.color,
    required this.borderColor,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Material(
    color: color,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.card),
      side: BorderSide(color: borderColor),
    ),
    child: InkWell(onTap: onTap, child: child),
  );
}

/// Lối vào một kiểu luyện (`ModeCard` bên web)
class ModeCard extends StatelessWidget {
  final String icon;
  final Color iconColor;
  final Color tint;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ModeCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.tint,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return _Tappable(
      color: colors.surfaceLighter,
      borderColor: colors.borderDefault,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _Box(
              size: 60,
              radius: AppRadius.card,
              color: tint,
              child: AppIcon(icon, size: 28, color: iconColor),
            ),
            const SizedBox(height: AppSpacing.s4),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s1,
              children: [
                Text(
                  title,
                  style: AppTypography.h4.copyWith(color: colors.textDefault),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        subtitle,
                        style: AppTypography.textXs.copyWith(
                          color: colors.textSubtlest,
                        ),
                      ),
                    ),
                    AppIcon(
                      LucideIcons.chevronRight,
                      size: 20,
                      color: colors.textSubtlest,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Thẻ dự đoán đề của đợt thi hiện tại
class ForecastCard extends StatelessWidget {
  final Forecast forecast;
  final VoidCallback onTap;

  const ForecastCard({super.key, required this.forecast, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return _Tappable(
      key: const Key('ielts_forecast'),
      color: colors.surfaceLighter,
      borderColor: colors.exam.withValues(alpha: 0.3),
      onTap: onTap,
      child: Column(
        children: [
          Container(height: 3, color: colors.exam),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.s4),
            child: Row(
              children: [
                _Box(
                  size: 44,
                  radius: AppRadius.card,
                  color: colors.exam,
                  child: AppIcon(
                    PhosphorIcons.sparkleFill,
                    size: 20,
                    color: colors.onExam,
                  ),
                ),
                const SizedBox(width: AppSpacing.s4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.s1,
                    children: [
                      Text(
                        '${forecast.quarter} Speaking Forecast',
                        style: AppTypography.textBase.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colors.textDefault,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.s2,
                          vertical: AppSpacing.s0_5,
                        ),
                        decoration: BoxDecoration(
                          color: colors.examTint,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                        child: Text(
                          'New',
                          style: AppTypography.textXs.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colors.exam,
                          ),
                        ),
                      ),
                      Text(
                        '${forecast.questionCount} likely questions for this '
                        'exam window',
                        style: AppTypography.textXs.copyWith(
                          color: colors.textSubtle,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.s3),
                _Box(
                  size: 32,
                  radius: AppRadius.full,
                  color: colors.examTint,
                  child: AppIcon(
                    LucideIcons.arrowRight,
                    size: 16,
                    color: colors.exam,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
