import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:flution_ai/features/profile/presentation/widgets/activity_cards.dart';
import 'package:flution_ai/features/profile/presentation/widgets/goal_cards.dart';
import 'package:flution_ai/features/profile/presentation/widgets/profile_hero.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Màn Profile theo mock "06 Profile" trên Figma, nội dung giống web
/// `/profile`. Cần một [ProfileCubit] ở phía trên.
class ProfilePage extends StatelessWidget {
  /// Từ bề rộng này hai thẻ mục tiêu nằm cạnh nhau, giống `md` bên web
  static const double _twoColumnWidth = 600;

  final VoidCallback onLogout;

  const ProfilePage({super.key, required this.onLogout});

  void _comingSoon(BuildContext context) =>
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Coming soon')));

  Future<void> _openSettings(BuildContext context) async {
    final logout = await showModalBottomSheet<bool>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder:
          (sheet) => SafeArea(
            child: ListTile(
              key: const Key('profile_logout'),
              leading: const AppIcon(LucideIcons.logOut, size: 20),
              title: const Text('Log out'),
              onTap: () => Navigator.pop(sheet, true),
            ),
          ),
    );
    if (logout ?? false) onLogout();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder:
              (context, state) => RefreshIndicator(
                onRefresh: context.read<ProfileCubit>().load,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppSpacing.s4),
                  children: _body(context, state),
                ),
              ),
        ),
      ),
    );
  }

  List<Widget> _body(BuildContext context, ProfileState state) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final hub = state.hub;
    final profile = hub.profile;
    void soon() => _comingSoon(context);

    if (profile == null) {
      return [
        const SizedBox(height: AppSpacing.s16),
        if (state.isLoading)
          const Center(child: CircularProgressIndicator())
        else ...[
          Text(
            "Couldn't load your profile",
            textAlign: TextAlign.center,
            style: AppTypography.h3.copyWith(color: colors.textDefault),
          ),
          const SizedBox(height: AppSpacing.s4),
          Center(
            child: OutlinedButton(
              onPressed: context.read<ProfileCubit>().load,
              child: const Text('Try again'),
            ),
          ),
          // Vẫn phải đăng xuất được khi không tải được hồ sơ
          Center(
            child: TextButton(
              key: const Key('profile_logout'),
              onPressed: onLogout,
              child: const Text('Log out'),
            ),
          ),
        ],
      ];
    }

    final goal = IeltsGoalCard(profile: profile, onEdit: soon);
    final plan = PlanCard(
      plan: profile.plan,
      targetBand: profile.targetBand,
      onEdit: soon,
      onToggle: soon,
    );
    const gap = SizedBox(height: AppSpacing.s4);

    return [
      ProfileHero(
        hub: hub,
        profile: profile,
        onEdit: soon,
        onSettings: () => _openSettings(context),
        onPlan: soon,
      ),
      gap,
      LayoutBuilder(
        builder:
            (context, constraints) =>
                constraints.maxWidth < _twoColumnWidth
                    ? Column(children: [goal, gap, plan])
                    : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.s4,
                      children: [
                        Expanded(child: goal),
                        Expanded(child: plan),
                      ],
                    ),
      ),
      gap,
      ReferralCard(referrals: hub.referrals, onInvite: soon),
      gap,
      PastSessionsCard(
        sessions: hub.sessions,
        isLoading: state.isLoading,
        onViewAll: soon,
        onSession: (_) => soon(),
      ),
    ];
  }
}
