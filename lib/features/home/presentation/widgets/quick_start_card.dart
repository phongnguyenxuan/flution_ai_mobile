import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/home/presentation/widgets/home_card.dart';
import 'package:flutter/material.dart';

/// "Start something": bốn ô mở thẳng một chế độ luyện
class QuickStartCard extends StatelessWidget {
  /// Nhận `mode` giống `client/home/today`
  final ValueChanged<String> onStartMode;

  const QuickStartCard({super.key, required this.onStartMode});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColorsExtension>()!;
    final voiceTint =
        theme.brightness == Brightness.light
            ? AppColors.primary100
            : colors.surfacePrimaryLighter;

    Widget tile({
      required String title,
      required String subtitle,
      required String mode,
      required String icon,
      required Color tint,
      required Color iconColor,
    }) => Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: () => onStartMode(mode),
        child: Ink(
          padding: const EdgeInsets.all(AppSpacing.s3_5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: colors.borderDefault),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ToneIcon(
                color: tint,
                child: AppIcon(icon, size: 22, color: iconColor),
              ),
              const SizedBox(height: AppSpacing.s2_5),
              // Ô hẹp thì thu nhỏ nhãn thay vì ngắt giữa từ
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title,
                  style: AppTypography.titleSmall.copyWith(
                    color: colors.textDefault,
                  ),
                ),
              ),
              Text(
                subtitle,
                style: AppTypography.textSm.copyWith(
                  color: colors.textSubtlest,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    Widget row(Widget first, Widget second) => IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [first, const SizedBox(width: AppSpacing.s2_5), second],
      ),
    );

    return HomeCard(
      title: 'Start something',
      child: Column(
        children: [
          row(
            tile(
              title: 'Speaking',
              subtitle: 'Part 1 · 2 · 3',
              mode: 'speaking_part1',
              icon: PhosphorIcons.microphoneDuotone,
              tint: colors.skillSpeakingTint,
              iconColor: colors.skillSpeaking,
            ),
            tile(
              title: 'Writing',
              subtitle: 'Task 1 · 2',
              mode: 'writing_task2',
              icon: PhosphorIcons.pencilSimpleDuotone,
              tint: colors.skillWritingTint,
              iconColor: colors.skillWriting,
            ),
          ),
          const SizedBox(height: AppSpacing.s2_5),
          row(
            tile(
              title: 'Voice chat',
              subtitle: 'Free talk',
              mode: 'free_speaking',
              icon: PhosphorIcons.chatCircleDotsDuotone,
              tint: voiceTint,
              iconColor: colors.brand,
            ),
            tile(
              title: 'Pronunciation',
              subtitle: 'Read aloud',
              mode: 'pronunciation',
              icon: PhosphorIcons.waveformDuotone,
              tint: colors.skillSpeakingTint,
              iconColor: colors.skillSpeaking,
            ),
          ),
        ],
      ),
    );
  }
}
