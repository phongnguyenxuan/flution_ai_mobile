import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/presentation/bloc/coach_cubit.dart';
import 'package:flution_ai/features/coach/presentation/widgets/habit_card.dart';
import 'package:flution_ai/features/coach/presentation/widgets/next_move_card.dart';
import 'package:flution_ai/features/coach/presentation/widgets/readiness_card.dart';
import 'package:flution_ai/features/coach/presentation/widgets/skill_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Màn Your coach theo mock "05 Progress" trên Figma, dữ liệu và cách hiển thị
/// giống web `/progress`. Cần một [CoachCubit] ở phía trên.
class CoachPage extends StatelessWidget {
  final ValueChanged<CoachSkill> onPractice;
  final ValueChanged<PracticeSource> onSource;

  /// Chưa đủ thông tin IELTS thì mời đặt mục tiêu ở Profile
  final VoidCallback onOpenProfile;

  const CoachPage({
    super.key,
    required this.onPractice,
    required this.onSource,
    required this.onOpenProfile,
  });

  void _comingSoon(BuildContext context) =>
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Coming soon')));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CoachCubit, CoachState>(
          builder:
              (context, state) => RefreshIndicator(
                onRefresh: context.read<CoachCubit>().load,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppSpacing.s4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _header(context, state),
                      ..._body(context, state),
                    ],
                  ),
                ),
              ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context, CoachState state) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.s2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Your coach',
              style: AppTypography.h2.copyWith(color: colors.textDefault),
            ),
          ),
          if (state.data.lowUsage ?? false)
            ActionChip(
              avatar: AppIcon(
                PhosphorIcons.sparkleFill,
                size: 14,
                color: colors.brand,
              ),
              label: Text('${state.data.coach?.scoredCount ?? 0} remembered'),
              labelStyle: AppTypography.textSm.copyWith(
                fontWeight: FontWeight.w500,
                color: colors.brand,
              ),
              backgroundColor: colors.surfacePrimaryLighter,
              side: BorderSide(color: colors.borderPrimaryLighter),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              onPressed: () => _comingSoon(context),
            ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => _comingSoon(context),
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

  List<Widget> _body(BuildContext context, CoachState state) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final data = state.data;
    final coach = data.coach;

    if (coach == null) {
      return [
        const SizedBox(height: AppSpacing.s16),
        if (state.isLoading)
          const Center(child: CircularProgressIndicator())
        else ...[
          Text(
            "Couldn't load your coach",
            textAlign: TextAlign.center,
            style: AppTypography.h3.copyWith(color: colors.textDefault),
          ),
          const SizedBox(height: AppSpacing.s4),
          Center(
            child: OutlinedButton(
              onPressed: context.read<CoachCubit>().load,
              child: const Text('Try again'),
            ),
          ),
        ],
      ];
    }

    final subtle = AppTypography.textSm.copyWith(color: colors.textSubtle);
    Widget section(String title) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s1,
        AppSpacing.s4,
        AppSpacing.s1,
        AppSpacing.s2,
      ),
      child: Text(
        title,
        style: AppTypography.overline.copyWith(color: colors.textSubtle),
      ),
    );

    final gap = findWeakestSkill(data.speaking, data.writing);
    final counts = data.counts;

    Widget skill(CoachSkill which, SkillProgress? progress) => SkillCard(
      skill: which,
      progress: progress ?? const SkillProgress(),
      isFocus: gap?.skill == which,
      record: switch (which) {
        CoachSkill.speaking =>
          '${counts?.mockTest ?? 0} mocks · '
              '${counts?.ieltsPractice ?? 0} attempts · '
              '${coach.retryImprovedCount} improved on retry',
        CoachSkill.writing => '${counts?.ieltsWriting ?? 0} writing tasks',
      },
      note:
          which == CoachSkill.speaking && counts != null
              ? 'Built on ${counts.freeSpeaking} free Voice-chat sessions — '
                  "they sharpen you, but don't count toward your band."
              : null,
      onInsights: () => _comingSoon(context),
      onPractice: () => onPractice(which),
    );

    return [
      section('Your next move'),
      NextMoveCard(
        gap: gap,
        targetBand: data.targetBand,
        onPace: coach.isConfident,
        onPractice: onPractice,
      ),
      if (data.hasIeltsContext) ...[
        section('Readiness'),
        ReadinessCard(
          coach: coach,
          targetBand: data.targetBand,
          onSetTarget: () => _comingSoon(context),
        ),
      ] else if (!state.isLoading)
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.s4),
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('Preparing for IELTS?', style: subtle),
              TextButton(
                onPressed: onOpenProfile,
                child: const Text('Set a target band →'),
              ),
            ],
          ),
        ),
      section('Skills'),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s1),
        child: Text(
          'Your overall band is the blend of these two.',
          style: subtle,
        ),
      ),
      const SizedBox(height: AppSpacing.s2),
      skill(CoachSkill.speaking, data.speaking),
      const SizedBox(height: AppSpacing.s3),
      skill(CoachSkill.writing, data.writing),
      const SizedBox(height: AppSpacing.s4),
      HabitCard(
        activity: state.activity,
        isLoading: state.isActivityLoading,
        hasNewer: state.activityEnds.isNotEmpty,
        currentStreak: coach.currentStreak,
        longestStreak: coach.longestStreak,
        counts: counts ?? const SourceCounts(),
        onOlder: context.read<CoachCubit>().olderActivity,
        onNewer: context.read<CoachCubit>().newerActivity,
        onSource: onSource,
      ),
    ];
  }
}
