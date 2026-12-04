import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/component_styles.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/features/home/presentation/bloc/home_cubit.dart';
import 'package:flution_ai/features/home/presentation/widgets/activity_card.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_header.dart';
import 'package:flution_ai/features/home/presentation/widgets/jump_back_card.dart';
import 'package:flution_ai/features/home/presentation/widgets/quick_start_card.dart';
import 'package:flution_ai/features/home/presentation/widgets/standing_card.dart';
import 'package:flution_ai/features/home/presentation/widgets/todays_card.dart';
import 'package:flution_ai/features/home/presentation/widgets/weekly_streak_strip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Màn Home theo mock "02 Home" trên Figma, dữ liệu giống web `/dashboard`.
/// Cần một [HomeCubit] ở phía trên.
class HomePage extends StatelessWidget {
  /// Mở màn luyện tập của một `mode`
  final ValueChanged<String> onStartMode;

  const HomePage({super.key, required this.onStartMode});

  void _comingSoon(BuildContext context) =>
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Coming soon')));

  /// Từ bề rộng này các khối phụ xếp hai cột như web
  static const double _twoColumns = 600;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: context.read<HomeCubit>().load,
              child: LayoutBuilder(
                builder:
                    (context, constraints) => SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child:
                          constraints.maxWidth >= _twoColumns
                              ? _wide(context, state, constraints.maxWidth)
                              : _narrow(context, state, constraints.maxHeight),
                    ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Màn đầu giống mock, cuộn xuống là các khối còn lại
  Widget _narrow(BuildContext context, HomeState state, double height) {
    final streak = state.streak;

    return Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: height),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _header(context, state),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.s6),
                child: _hero(context, state),
              ),
              if (streak != null && streak.days.isNotEmpty)
                WeeklyStreakStrip(days: streak.days)
              else
                const SizedBox.shrink(),
            ],
          ),
        ),
        if (!state.isLoading)
          _stack([
            _standing(state),
            QuickStartCard(onStartMode: onStartMode),
            if (_jumpBack(state) case final Widget card) card,
            if (_activity(state) case final Widget card) card,
          ]),
      ],
    );
  }

  Widget _wide(BuildContext context, HomeState state, double width) {
    final streak = state.streak;
    // Hẹp (iPad dọc) thì chia đôi để cột phải không bị bó
    final roomy = width >= 800;

    return Column(
      children: [
        _header(context, state),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.s8),
          child: _hero(context, state),
        ),
        if (!state.isLoading)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: roomy ? 3 : 1,
                child: _stack([
                  if (_activity(state) case final Widget card) card,
                  if (_jumpBack(state) case final Widget card) card,
                  if (streak != null && streak.days.isNotEmpty)
                    WeeklyStreakStrip(days: streak.days),
                ]),
              ),
              Expanded(
                flex: roomy ? 2 : 1,
                child: _stack([
                  _standing(state),
                  QuickStartCard(onStartMode: onStartMode),
                ]),
              ),
            ],
          ),
      ],
    );
  }

  Widget _stack(List<Widget> children) => Padding(
    padding: const EdgeInsets.all(AppSpacing.s4),
    child: Column(
      spacing: AppSpacing.s4,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    ),
  );

  Widget _header(BuildContext context, HomeState state) => HomeHeader(
    name: state.profile?.name,
    streakDays: state.streak?.currentStreak ?? 0,
    onNotifications: () => _comingSoon(context),
  );

  Widget _standing(HomeState state) => StandingCard(
    band: state.today?.band,
    targetBand: state.profile?.targetBand,
    level: state.level,
    streakDays: state.streak?.currentStreak ?? 0,
  );

  Widget? _jumpBack(HomeState state) {
    final attempts = state.attempts ?? const [];
    final hasDraft = state.hasDraft ?? false;
    if (attempts.isEmpty && !hasDraft) return null;
    return JumpBackCard(
      attempts: attempts,
      hasDraft: hasDraft,
      onDraft: () => onStartMode('writing_task2'),
      onAttempt: () => onStartMode('speaking_part1'),
    );
  }

  Widget? _activity(HomeState state) {
    final activity = state.activity;
    if (activity == null || !activity.hasActivity) return null;
    return ActivityCard(
      activity: activity,
      streakDays: state.streak?.currentStreak ?? 0,
    );
  }

  Widget _hero(BuildContext context, HomeState state) {
    if (state.isLoading) return const CircularProgressIndicator();

    final today = state.today;
    final action = today?.action;
    if (today == null || action == null) {
      return _Message(
        title: "Couldn't load today's question",
        buttonLabel: 'Try again',
        onPressed: context.read<HomeCubit>().load,
      );
    }
    if (today.isDone) {
      return _Message(
        title: "Rep done — streak's now ${state.streak?.currentStreak ?? 0}",
        subtitle:
            "You've done today's rep. Come back tomorrow to keep the chain.",
        buttonLabel: 'One more? →',
        onPressed: () => onStartMode(action.mode),
      );
    }

    return Column(
      children: [
        TodaysCard(action: action, onStart: () => onStartMode(action.mode)),
        const SizedBox(height: AppSpacing.s4),
        if (today.switchAction case final TodayAction other)
          _SwitchLink(mode: other.mode, onTap: () => onStartMode(other.mode)),
        const SizedBox(height: AppSpacing.s4),
        OutlinedButton.icon(
          key: const Key('home_surprise'),
          style: OutlinedButton.styleFrom(
            foregroundColor:
                Theme.of(context).extension<AppColorsExtension>()!.brand,
            side: const BorderSide(color: AppColors.primary500),
            shape: const StadiumBorder(),
            textStyle: AppTypography.textMd.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          onPressed: () => _comingSoon(context),
          icon: const AppIcon(LucideIcons.shuffle, size: 14),
          label: const Text('Surprise me'),
        ),
      ],
    );
  }
}

class _SwitchLink extends StatelessWidget {
  final String mode;
  final VoidCallback onTap;

  const _SwitchLink({required this.mode, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return TextButton(
      onPressed: onTap,
      child: Text.rich(
        TextSpan(
          text: 'Rather ',
          children: [
            TextSpan(
              text: switchLabel(mode),
              style: TextStyle(color: colors.textDefault),
            ),
          ],
        ),
        style: AppTypography.textMd.copyWith(
          fontWeight: FontWeight.w500,
          color: colors.textSubtle,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}

/// Trạng thái đã luyện xong hoặc tải lỗi
class _Message extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String buttonLabel;
  final VoidCallback onPressed;

  const _Message({
    required this.title,
    this.subtitle,
    required this.buttonLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.h3.copyWith(color: colors.textDefault),
          ),
          if (subtitle case final String text) ...[
            const SizedBox(height: AppSpacing.s2),
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTypography.textMd.copyWith(color: colors.textSubtle),
            ),
          ],
          const SizedBox(height: AppSpacing.s4),
          OutlinedButton(
            style: AppButtonStyles.medium,
            onPressed: onPressed,
            child: Text(buttonLabel),
          ),
        ],
      ),
    );
  }
}
