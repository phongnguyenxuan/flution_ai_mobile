import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_card.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';
import 'package:flution_ai/features/profile/presentation/widgets/goal_cards.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

class ReferralCard extends StatelessWidget {
  final ReferralSummary? referrals;
  final VoidCallback onInvite;

  const ReferralCard({
    super.key,
    required this.referrals,
    required this.onInvite,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final data = referrals;

    return HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ToneIcon(
                color: colors.surfacePrimaryLighter,
                child: AppIcon(
                  PhosphorIcons.giftDuotone,
                  size: 20,
                  color: colors.brand,
                ),
              ),
              const SizedBox(width: AppSpacing.s3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invite friends',
                      style: AppTypography.h3.copyWith(
                        color: colors.textDefault,
                      ),
                    ),
                    Text(
                      data != null && data.invited > 0
                          ? '${data.activated} of ${data.invited} invited '
                              'friends have started.'
                          : 'Give a friend 7 days of Plus. Top up your own '
                              'practice when they start.',
                      style: AppTypography.textSm.copyWith(
                        color: colors.textSubtle,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s4),
          FilledButton(
            key: const Key('profile_invite'),
            onPressed: onInvite,
            child: const Text('Invite friends'),
          ),
        ],
      ),
    );
  }
}

class PastSessionsCard extends StatelessWidget {
  /// `null` là chưa tải được
  final List<PastSession>? sessions;
  final bool isLoading;
  final VoidCallback onViewAll;
  final ValueChanged<PastSession> onSession;

  const PastSessionsCard({
    super.key,
    required this.sessions,
    required this.isLoading,
    required this.onViewAll,
    required this.onSession,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final subtle = AppTypography.textSm.copyWith(color: colors.textSubtle);
    final list = sessions;

    return HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardTitleRow(
            title: 'Past sessions',
            below: Text(
              'Your latest practice across speaking, writing, IELTS drills, '
              'and mock tests',
              style: subtle,
            ),
            actions: [
              TextButton(onPressed: onViewAll, child: const Text('View all')),
            ],
          ),
          const SizedBox(height: AppSpacing.s3),
          if (list == null)
            isLoading
                ? const Center(child: CircularProgressIndicator())
                : Text("Couldn't load your sessions.", style: subtle)
          else if (list.isEmpty)
            Text(
              'No sessions yet. Your practice will appear here after your '
              'first try.',
              style: subtle,
            )
          else
            for (final (index, session) in list.indexed) ...[
              if (index > 0) Divider(height: 1, color: colors.borderDefault),
              _row(colors, session),
            ],
        ],
      ),
    );
  }

  Widget _row(AppColorsExtension colors, PastSession session) {
    final (kind, icon, color, tint) = switch (session.kind) {
      PastSessionKind.speaking => (
        'Speaking',
        PhosphorIcons.microphoneDuotone,
        colors.skillSpeaking,
        colors.skillSpeakingTint,
      ),
      PastSessionKind.writing => (
        'Writing',
        PhosphorIcons.notePencilDuotone,
        colors.skillWriting,
        colors.skillWritingTint,
      ),
      PastSessionKind.drill => (
        'IELTS drill',
        PhosphorIcons.microphoneDuotone,
        colors.skillSpeaking,
        colors.skillSpeakingTint,
      ),
      PastSessionKind.mock => (
        'Mock',
        PhosphorIcons.trophyFill,
        colors.exam,
        colors.examTint,
      ),
    };
    final band = session.band;
    final badge =
        band != null
            ? 'Band ${band.toStringAsFixed(1)}'
            : switch (session.status) {
              PastSessionStatus.inProgress => 'In progress',
              PastSessionStatus.analyzing => 'Analyzing',
              PastSessionStatus.failed => 'Failed',
              PastSessionStatus.abandoned => 'Abandoned',
              PastSessionStatus.finished => null,
            };
    final date = session.date;
    final emoji = session.emoji;

    return InkWell(
      onTap: () => onSession(session),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s3),
        child: Row(
          children: [
            ToneIcon(
              color: tint,
              child:
                  emoji == null
                      ? AppIcon(icon, size: 18, color: color)
                      : Text(emoji, style: AppTypography.textMd),
            ),
            const SizedBox(width: AppSpacing.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    session.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.textSm.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.textDefault,
                    ),
                  ),
                  Text(
                    date == null ? kind : '$kind · ${dayLabel(date)}',
                    style: AppTypography.textXs.copyWith(
                      color: colors.textSubtle,
                    ),
                  ),
                ],
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: AppSpacing.s2),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s2,
                  vertical: AppSpacing.s1,
                ),
                decoration: BoxDecoration(
                  color: colors.surfacePrimaryLighter,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Text(
                  badge,
                  style: AppTypography.textXs.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.brand,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "Today", "Yesterday" hoặc ngày tháng; khác năm thì kèm năm
String dayLabel(DateTime date, {DateTime? now}) {
  final today = DateUtils.dateOnly(now ?? DateTime.now());
  final day = DateUtils.dateOnly(date);
  if (day == today) return 'Today';
  if (day == DateTime(today.year, today.month, today.day - 1)) {
    return 'Yesterday';
  }
  return DateFormat(day.year == today.year ? 'MMM d' : 'MMM d, y').format(day);
}
