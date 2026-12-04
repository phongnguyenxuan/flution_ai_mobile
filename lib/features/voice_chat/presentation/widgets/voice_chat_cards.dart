import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/component_styles.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/voice_chat_entities.dart';
import 'package:flutter/material.dart';

/// Thẻ chính: nút bắt đầu, chủ đề gợi ý và phần "Jump back in"
class VoiceChatHero extends StatelessWidget {
  final VoiceChatHub hub;
  final VoidCallback onStart;
  final ValueChanged<TopicPrompt> onTopic;
  final VoidCallback onMoreTopics;
  final VoidCallback onResume;
  final VoidCallback onViewAll;

  const VoiceChatHero({
    super.key,
    required this.hub,
    required this.onStart,
    required this.onTopic,
    required this.onMoreTopics,
    required this.onResume,
    required this.onViewAll,
  });

  /// Số chủ đề gợi ý, giống web
  static const _topics = 3;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final topics = (hub.prompts ?? const []).take(_topics).toList();
    final rail = _rail(context, topics);
    final divider = Divider(height: 1, color: colors.borderDefault);

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.s6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Let's talk.",
                  style: AppTypography.h1.copyWith(
                    fontSize: 32,
                    height: 1.05,
                    fontWeight: FontWeight.w600,
                    color: colors.textDefault,
                  ),
                ),
                const SizedBox(height: AppSpacing.s3),
                Text(
                  'Press start — your AI tutor opens the conversation.',
                  style: AppTypography.textMd.copyWith(
                    color: colors.textSubtle,
                  ),
                ),
                const SizedBox(height: AppSpacing.s5),
                FilledButton(
                  key: const Key('voice_chat_start'),
                  style: AppButtonStyles.medium,
                  onPressed: onStart,
                  child: const Text('Start talking'),
                ),
                if (topics.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.s5),
                  divider,
                  const SizedBox(height: AppSpacing.s3),
                  Wrap(
                    spacing: AppSpacing.s2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'or talk about',
                        style: AppTypography.textXs.copyWith(
                          color: colors.textSubtlest,
                        ),
                      ),
                      for (final topic in topics)
                        _Chip(
                          label: [
                            if (topic.emoji != null) topic.emoji,
                            topic.label,
                          ].join(' '),
                          onPressed: () => onTopic(topic),
                        ),
                      _Chip(
                        label: 'More topics ›',
                        highlighted: true,
                        onPressed: onMoreTopics,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (rail.isNotEmpty) ...[
            divider,
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.s3,
                children: rail,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Cuộc đang dở, hoặc gợi ý cho người mới, và lối xem lịch sử
  List<Widget> _rail(BuildContext context, List<TopicPrompt> topics) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final resume = hub.resume;
    final total = hub.totalSessions ?? 0;
    final starters = hub.isNewUser ? topics : const <TopicPrompt>[];
    final heading =
        resume != null
            ? 'Jump back in'
            : starters.isNotEmpty
            ? 'Try one of these'
            : null;
    final hint = AppTypography.textXs.copyWith(color: colors.textSubtlest);

    return [
      if (heading != null)
        Text(heading, style: hint.copyWith(fontWeight: FontWeight.w600)),
      if (resume != null)
        _Row(
          key: const Key('voice_chat_resume'),
          emoji: resume.emoji ?? '💬',
          title: resume.title,
          subtitle: '${resume.progressPercent}% · ${resume.minutesLeft}m',
          color: colors.surfacePrimaryLighter,
          onTap: onResume,
        ),
      for (final topic in starters)
        _Row(
          emoji: topic.emoji ?? '💬',
          title: topic.label,
          color: colors.surfacePrimaryLighter,
          onTap: () => onTopic(topic),
        ),
      if (hub.isNewUser && starters.isEmpty)
        Text('Your conversations will show up here.', style: hint),
      if (total > 0)
        InkWell(
          onTap: onViewAll,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s1),
            child: Text(
              'Recent conversations ($total) · View all ›',
              style: hint.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
        ),
    ];
  }
}

/// Lối vào luyện đọc phát âm
class PronunciationCard extends StatelessWidget {
  final VoidCallback onTap;

  const PronunciationCard({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return _Card(
      child: InkWell(
        key: const Key('voice_chat_pronunciation'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s4),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.skillSpeakingTint,
                  borderRadius: BorderRadius.circular(AppRadius.card),
                ),
                child: AppIcon(
                  PhosphorIcons.waveformDuotone,
                  size: 26,
                  color: colors.skillSpeaking,
                ),
              ),
              const SizedBox(width: AppSpacing.s4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pronunciation',
                      style: AppTypography.textBase.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.textDefault,
                      ),
                    ),
                    Text(
                      'Read a passage aloud and get instant word-by-word '
                      'feedback',
                      style: AppTypography.textXs.copyWith(
                        color: colors.textSubtlest,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              AppIcon(
                LucideIcons.chevronRight,
                size: 16,
                color: colors.skillSpeaking,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;

  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Material(
      color: colors.surfaceLighter,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: colors.borderDefault),
      ),
      child: child,
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool highlighted;
  final VoidCallback onPressed;

  const _Chip({
    required this.label,
    this.highlighted = false,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return ActionChip(
      label: Text(label),
      labelStyle: AppTypography.textXs.copyWith(
        color: highlighted ? colors.brand : colors.textSubtle,
      ),
      backgroundColor:
          highlighted ? colors.surfacePrimaryLighter : colors.surfaceLighter,
      side: BorderSide(
        color: highlighted ? colors.borderPrimaryLighter : colors.borderDefault,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      onPressed: onPressed,
    );
  }
}

/// Một dòng bấm được trong phần "Jump back in"
class _Row extends StatelessWidget {
  final String emoji;
  final String title;
  final String? subtitle;
  final Color color;
  final VoidCallback onTap;

  const _Row({
    super.key,
    required this.emoji,
    required this.title,
    this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Material(
      color: color,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s3),
          child: Row(
            children: [
              Text(emoji, style: AppTypography.text2xl),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.textMd.copyWith(
                        fontWeight: FontWeight.w500,
                        color: colors.textDefault,
                      ),
                    ),
                    if (subtitle case final String text)
                      Text(
                        text,
                        style: AppTypography.textXs.copyWith(
                          color: colors.textSubtlest,
                        ),
                      ),
                  ],
                ),
              ),
              AppIcon(LucideIcons.chevronRight, size: 16, color: colors.brand),
            ],
          ),
        ),
      ),
    );
  }
}
