import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flutter/material.dart';

const _verbLabels = {
  'answer_out_loud': 'Answer out loud',
  'start_writing': 'Start writing',
  'read_aloud': 'Read it aloud',
  'start_talking': 'Just start talking',
};

/// Giống `switch_*` bên web
String switchLabel(String mode) => switch (mode) {
  'writing_task2' => 'write today?',
  'free_speaking' => 'just talk today?',
  'pronunciation' => 'read aloud today?',
  'speaking_part1' ||
  'speaking_part2' ||
  'speaking_part3' => 'speak for IELTS today?',
  _ => 'speak today?',
};

String _modeIcon(String mode) => switch (mode) {
  'writing_task2' => PhosphorIcons.pencilSimpleDuotone,
  'pronunciation' => PhosphorIcons.waveformDuotone,
  _ => AppIcons.mic02,
};

/// Câu hỏi của hôm nay (`TodaysCard` trên Figma)
class TodaysCard extends StatelessWidget {
  final TodayAction action;
  final VoidCallback onStart;

  const TodaysCard({super.key, required this.action, required this.onStart});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColorsExtension>()!;
    final light = theme.brightness == Brightness.light;
    final kickerStyle = AppTypography.textXs.copyWith(
      fontWeight: FontWeight.w600,
      color: colors.textSubtle,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s6,
        vertical: AppSpacing.s2,
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color:
                  light ? AppColors.primary100 : colors.surfacePrimaryLighter,
              borderRadius: BorderRadius.circular(AppRadius.xxxl),
              border: Border.all(
                color: light ? AppColors.primary200 : AppColors.primary800,
              ),
            ),
            child: AppIcon(
              _modeIcon(action.mode),
              size: 32,
              color: colors.brand,
            ),
          ),
          const SizedBox(height: AppSpacing.s5),
          Text(
            action.noScore ? '${action.tab} · no score' : action.tab,
            textAlign: TextAlign.center,
            style: kickerStyle,
          ),
          const SizedBox(height: AppSpacing.s5),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 290),
            child: Text(
              action.prompt,
              textAlign: TextAlign.center,
              style: AppTypography.questionExtraLarge.copyWith(
                color: colors.textDefault,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s5),
          FilledButton(
            key: const Key('home_start'),
            style: FilledButton.styleFrom(
              backgroundColor: colors.surfacePrimary,
              foregroundColor: colors.onSurfacePrimary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s8,
                vertical: AppSpacing.s4,
              ),
              shape: const StadiumBorder(),
              textStyle: AppTypography.textBase.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            onPressed: onStart,
            child: Text(_verbLabels[action.verb] ?? 'Start'),
          ),
        ],
      ),
    );
  }
}
