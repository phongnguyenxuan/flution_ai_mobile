import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_card.dart';
import 'package:flutter/material.dart';

String _timeAgo(DateTime time) {
  final elapsed = DateTime.now().difference(time);
  String ago(int n, String unit) => '$n $unit${n == 1 ? '' : 's'} ago';
  if (elapsed.inMinutes < 1) return 'just now';
  if (elapsed.inHours < 1) return ago(elapsed.inMinutes, 'minute');
  if (elapsed.inDays < 1) return ago(elapsed.inHours, 'hour');
  if (elapsed.inDays < 30) return ago(elapsed.inDays, 'day');
  if (elapsed.inDays < 365) return ago(elapsed.inDays ~/ 30, 'month');
  return ago(elapsed.inDays ~/ 365, 'year');
}

/// "Jump back in": bài viết đang dở và các lần luyện nói gần nhất
class JumpBackCard extends StatelessWidget {
  final List<RecentAttempt> attempts;
  final bool hasDraft;
  final VoidCallback onDraft;
  final VoidCallback onAttempt;

  const JumpBackCard({
    super.key,
    required this.attempts,
    required this.hasDraft,
    required this.onDraft,
    required this.onAttempt,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return HomeCard(
      title: 'Jump back in',
      child: Column(
        children: [
          if (hasDraft)
            _row(
              colors,
              onTap: onDraft,
              tint: colors.skillWritingTint,
              icon: AppIcon(
                PhosphorIcons.pencilSimpleDuotone,
                size: 20,
                color: colors.skillWriting,
              ),
              title: 'Continue your draft',
            ),
          for (final attempt in attempts)
            _row(
              colors,
              onTap: onAttempt,
              tint: colors.skillSpeakingTint,
              icon: AppIcon(
                PhosphorIcons.microphoneDuotone,
                size: 20,
                color: colors.skillSpeaking,
              ),
              title: attempt.question,
              subtitle: [
                if (attempt.topic case final String topic) topic,
                if (attempt.part != null) 'Part ${attempt.part}',
                if (attempt.createdAt case final DateTime time) _timeAgo(time),
              ].join(' · '),
              band: attempt.band,
            ),
        ],
      ),
    );
  }

  Widget _row(
    AppColorsExtension colors, {
    required VoidCallback onTap,
    required Color tint,
    required Widget icon,
    required String title,
    String? subtitle,
    double? band,
  }) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s2),
      child: Row(
        children: [
          ToneIcon(color: tint, child: icon),
          const SizedBox(width: AppSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.titleSmall.copyWith(
                    color: colors.textDefault,
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.textSm.copyWith(
                      color: colors.textSubtlest,
                    ),
                  ),
              ],
            ),
          ),
          if (band != null) ...[
            const SizedBox(width: AppSpacing.s2),
            Text(
              band.toStringAsFixed(1),
              style: AppTypography.titleSmall.copyWith(color: colors.brand),
            ),
          ],
          const SizedBox(width: AppSpacing.s2),
          AppIcon(
            LucideIcons.chevronRight,
            size: 16,
            color: colors.textSubtlest,
          ),
        ],
      ),
    ),
  );
}
