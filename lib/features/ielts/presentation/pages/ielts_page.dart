import 'dart:math';

import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';
import 'package:flution_ai/features/ielts/presentation/bloc/ielts_cubit.dart';
import 'package:flution_ai/features/ielts/presentation/widgets/duels_card.dart';
import 'package:flution_ai/features/ielts/presentation/widgets/ielts_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Màn IELTS theo mock "03 IELTS" trên Figma, nội dung giống web `/ielts`.
/// Cần một [IeltsCubit] ở phía trên.
class IeltsPage extends StatelessWidget {
  const IeltsPage({super.key});

  /// Bề rộng tối thiểu của một thẻ khi màn đủ chỗ cho hơn hai cột
  static const double _minCardWidth = 260;

  void _comingSoon(BuildContext context) =>
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Coming soon')));

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    void soon() => _comingSoon(context);

    final modes = [
      ModeCard(
        key: const Key('ielts_speaking'),
        icon: AppIcons.mic02,
        iconColor: colors.skillSpeaking,
        tint: colors.skillSpeakingTint,
        title: 'Speaking Practice',
        subtitle: 'Question-by-question drills',
        onTap: soon,
      ),
      ModeCard(
        key: const Key('ielts_mock'),
        icon: LucideIcons.clipboardCheck,
        iconColor: colors.exam,
        tint: colors.examTint,
        title: 'Speaking Mock Test',
        subtitle: 'Full simulated speaking exam',
        onTap: soon,
      ),
      ModeCard(
        key: const Key('ielts_writing'),
        icon: AppIcons.edit02,
        iconColor: colors.skillWriting,
        tint: colors.skillWritingTint,
        title: 'Writing Practice',
        subtitle: 'Task 1 & Task 2',
        onTap: soon,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<IeltsCubit, IeltsHub>(
          builder:
              (context, hub) => RefreshIndicator(
                onRefresh: context.read<IeltsCubit>().load,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppSpacing.s4),
                  children: [
                    _header(context, hub.targetBand),
                    const SizedBox(height: AppSpacing.s4),
                    const SectionHeader(
                      icon: PhosphorIcons.stepsDuotone,
                      title: 'Practice',
                      subtitle: 'Build your skills step by step',
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    _grid(modes),
                    if (hub.forecast case final Forecast forecast) ...[
                      const SizedBox(height: AppSpacing.s4),
                      ForecastCard(forecast: forecast, onTap: soon),
                    ],
                    const SizedBox(height: AppSpacing.s4),
                    Divider(height: 1, color: colors.borderDefault),
                    const SizedBox(height: AppSpacing.s4),
                    const SectionHeader(
                      icon: PhosphorIcons.usersThreeDuotone,
                      title: 'Compete with others',
                      subtitle: 'Challenge, compare and improve together',
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    DuelsCard(duels: hub.duels, onTap: soon),
                  ],
                ),
              ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context, String? targetBand) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'IELTS',
                style: AppTypography.h2.copyWith(color: colors.textDefault),
              ),
              if (targetBand != null)
                Text(
                  'Target Band $targetBand',
                  style: AppTypography.textXs.copyWith(
                    color: colors.textSubtle,
                  ),
                ),
            ],
          ),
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
    );
  }

  /// Ít nhất hai cột; thẻ cùng hàng cao bằng nhau
  Widget _grid(List<Widget> cards) => LayoutBuilder(
    builder: (context, constraints) {
      const gap = AppSpacing.s3;
      final columns = max(
        2,
        (constraints.maxWidth + gap) ~/ (_minCardWidth + gap),
      );

      return Column(
        spacing: gap,
        children: [
          for (var start = 0; start < cards.length; start += columns)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: gap,
                children: [
                  for (var i = start; i < start + columns; i++)
                    Expanded(
                      child:
                          i < cards.length ? cards[i] : const SizedBox.shrink(),
                    ),
                ],
              ),
            ),
        ],
      );
    },
  );
}
