import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Lời chào, pill streak và chuông thông báo (`HomeHeader` trên Figma)
class HomeHeader extends StatelessWidget {
  final String? name;
  final int streakDays;
  final VoidCallback onNotifications;

  const HomeHeader({
    super.key,
    required this.name,
    required this.streakDays,
    required this.onNotifications,
  });

  String get _greeting {
    final hour = DateTime.now().hour;
    final part =
        hour >= 5 && hour < 12
            ? 'morning'
            : hour >= 12 && hour < 17
            ? 'afternoon'
            : 'evening';
    return name == null ? 'Good $part' : 'Good $part, $name';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s4,
        AppSpacing.s6,
        AppSpacing.s4,
        0,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _greeting,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.textBase.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.textDefault,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.s2),
          if (streakDays > 0) ...[
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surfaceLighter,
                borderRadius: BorderRadius.circular(AppRadius.full),
                border: Border.all(color: colors.borderDefault),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s2_5,
                  vertical: AppSpacing.s1_5,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppIcon(
                      PhosphorIcons.fireDuotone,
                      size: 14,
                      color: colors.brand,
                    ),
                    const SizedBox(width: AppSpacing.s1),
                    Text(
                      streakDays == 1 ? '1 day' : '$streakDays days',
                      style: AppTypography.textXs.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.textDefault,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.s1_5),
          ],
          IconButton(
            tooltip: 'Notifications',
            onPressed: onNotifications,
            icon: AppIcon(
              PhosphorIcons.bellFill,
              size: 22,
              color: colors.iconSubtlest,
            ),
          ),
        ],
      ),
    );
  }
}
