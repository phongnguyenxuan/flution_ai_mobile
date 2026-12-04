import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';
import 'package:flutter/material.dart';

/// Lối vào các trận đấu speaking. Chỉ đổi sang "Start" khi biết chắc chưa có
/// trận nào.
class DuelsCard extends StatelessWidget {
  final DuelsSummary? duels;
  final VoidCallback onTap;

  const DuelsCard({super.key, required this.duels, required this.onTap});

  static const _shown = 3;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final isEmpty = duels?.total == 0;
    final challengers = duels?.challengers ?? const [];
    final extra = challengers.length - _shown;

    return Material(
      color: colors.examTint,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: colors.exam.withValues(alpha: 0.3)),
      ),
      child: InkWell(
        key: const Key('ielts_duels'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s5),
          child: Row(
            children: [
              const AppIcon(AppIcons.crossedSwords, size: 52),
              const SizedBox(width: AppSpacing.s4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your duels',
                      style: AppTypography.textLg.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.exam,
                      ),
                    ),
                    Text(
                      isEmpty
                          ? 'Start a head-to-head speaking battle'
                          : 'Head-to-head speaking battles',
                      style: AppTypography.textXs.copyWith(
                        color: colors.textSubtle,
                      ),
                    ),
                    if (!isEmpty && challengers.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.s3),
                      // Màn hẹp thì thu nhỏ cả hàng cho khỏi tràn
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          children: [
                            for (final challenger in challengers.take(_shown))
                              // Xếp sát chồng lên nhau như web
                              Align(
                                widthFactor: 0.75,
                                alignment: Alignment.centerLeft,
                                child: _Avatar(challenger),
                              ),
                            if (extra > 0)
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: AppSpacing.s4,
                                ),
                                child: Text(
                                  '+$extra',
                                  style: AppTypography.textXs.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: colors.exam,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s4,
                  vertical: AppSpacing.s2_5,
                ),
                decoration: BoxDecoration(
                  color: colors.exam,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSpacing.s2,
                  children: [
                    Text(
                      isEmpty ? 'Start' : 'Open',
                      style: AppTypography.textMd.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.onExam,
                      ),
                    ),
                    AppIcon(
                      LucideIcons.arrowRight,
                      size: 16,
                      color: colors.onExam,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ảnh đại diện, không có hoặc tải lỗi thì hiện chữ cái đầu
class _Avatar extends StatelessWidget {
  final Challenger challenger;

  const _Avatar(this.challenger);

  String get _initials {
    final parts = challenger.name.split(RegExp(r'\s+'));
    final text =
        parts.length == 1
            ? parts.first.characters.take(2).toString()
            : '${parts.first.characters.first}${parts.last.characters.first}';
    return text.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final initials = Center(
      child: Text(
        _initials,
        style: AppTypography.textXs.copyWith(
          fontWeight: FontWeight.w600,
          color: colors.brand,
        ),
      ),
    );

    return Container(
      width: 32,
      height: 32,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.surfacePrimaryLighter,
        shape: BoxShape.circle,
      ),
      foregroundDecoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: colors.surfaceLighter, width: 2),
      ),
      child: switch (challenger.avatarUrl) {
        final String url => Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => initials,
        ),
        null => initials,
      },
    );
  }
}
