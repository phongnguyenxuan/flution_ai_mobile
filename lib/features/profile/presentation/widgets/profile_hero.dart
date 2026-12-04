import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_card.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';
import 'package:flutter/material.dart';

/// Thông tin người dùng cùng ba số liệu chính
class ProfileHero extends StatelessWidget {
  final ProfileHub hub;
  final ProfileInfo profile;
  final VoidCallback onEdit;
  final VoidCallback onSettings;
  final VoidCallback onPlan;

  const ProfileHero({
    super.key,
    required this.hub,
    required this.profile,
    required this.onEdit,
    required this.onSettings,
    required this.onPlan,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final streak = hub.streakDays;

    return HomeCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                key: const Key('profile_edit'),
                tooltip: 'Edit profile',
                onPressed: onEdit,
                icon: const AppIcon(PhosphorIcons.pencilSimple, size: 18),
              ),
              IconButton(
                key: const Key('profile_settings'),
                tooltip: 'Open settings',
                onPressed: onSettings,
                icon: const AppIcon(PhosphorIcons.gearSix, size: 20),
              ),
            ],
          ),
          Row(
            children: [
              _avatar(),
              const SizedBox(width: AppSpacing.s4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            profile.name.isEmpty ? 'Learner' : profile.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.h2.copyWith(
                              color: colors.textDefault,
                            ),
                          ),
                        ),
                        if (hub.tier case final String tier) ...[
                          const SizedBox(width: AppSpacing.s2),
                          _tierChip(colors, tier),
                        ],
                      ],
                    ),
                    Text(
                      profile.email.isEmpty ? 'No email' : profile.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.textMd.copyWith(
                        color: colors.textSubtle,
                      ),
                    ),
                    if (profile.motherTongue case final String language) ...[
                      const SizedBox(height: AppSpacing.s1),
                      Text(
                        language,
                        style: AppTypography.textXs.copyWith(
                          color: colors.textSubtle,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          Divider(height: 1, color: colors.borderDefault),
          const SizedBox(height: AppSpacing.s4),
          _stat(
            colors,
            icon: PhosphorIcons.fireDuotone,
            color: colors.attention,
            tint: colors.attention.withValues(alpha: 0.12),
            value:
                streak == null
                    ? '—'
                    : '$streak ${streak == 1 ? 'day' : 'days'}',
            label: 'Streak',
          ),
          const SizedBox(height: AppSpacing.s3),
          _stat(
            colors,
            icon: PhosphorIcons.checkCircleDuotone,
            color: colors.iconGreen,
            tint: colors.surfaceGreen,
            value: '${hub.totalSessions ?? '—'}',
            label: 'Sessions completed',
          ),
          const SizedBox(height: AppSpacing.s3),
          _stat(
            colors,
            icon: PhosphorIcons.targetDuotone,
            color: colors.brand,
            tint: colors.surfacePrimaryLighter,
            value: profile.targetBand?.toStringAsFixed(1) ?? '—',
            label: 'Target band',
          ),
        ],
      ),
    );
  }

  Widget _tierChip(AppColorsExtension colors, String tier) {
    final paid = tier != 'free';

    return ActionChip(
      label: Text(tier[0].toUpperCase() + tier.substring(1)),
      labelStyle: AppTypography.textSm.copyWith(
        fontWeight: FontWeight.w600,
        color: paid ? colors.brand : colors.textSubtle,
      ),
      backgroundColor:
          paid ? colors.surfacePrimaryLighter : colors.surfaceDarker,
      side: BorderSide(
        color: paid ? colors.borderPrimaryLighter : colors.borderDefault,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      visualDensity: VisualDensity.compact,
      onPressed: onPlan,
    );
  }

  Widget _avatar() {
    final base = profile.name.isEmpty ? profile.email : profile.name;
    final parts = base.split(' ').where((part) => part.isNotEmpty).toList();
    final initials = switch (parts) {
      [final first, final second, ...] => '${first[0]}${second[0]}',
      [final only] => only[0],
      _ => 'U',
    };
    final url = profile.avatarUrl;

    return CircleAvatar(
      radius: 32,
      backgroundColor: AppColors.primary500,
      // Ảnh lỗi thì vẫn còn chữ viết tắt
      foregroundImage: url == null ? null : NetworkImage(url),
      onForegroundImageError: url == null ? null : (_, _) {},
      child: Text(
        initials.toUpperCase(),
        style: AppTypography.h3.copyWith(color: Colors.black87),
      ),
    );
  }

  Widget _stat(
    AppColorsExtension colors, {
    required String icon,
    required Color color,
    required Color tint,
    required String value,
    required String label,
  }) {
    return Row(
      children: [
        ToneIcon(color: tint, child: AppIcon(icon, size: 20, color: color)),
        const SizedBox(width: AppSpacing.s3),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTypography.textMd.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.textDefault,
                ),
              ),
              Text(
                label,
                style: AppTypography.textXs.copyWith(color: colors.textSubtle),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
