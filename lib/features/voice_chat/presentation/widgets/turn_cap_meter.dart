import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/turn_cap.dart';
import 'package:flutter/material.dart';

/// Báo cuộc nói chuyện sắp hết lượt
class TurnCapMeter extends StatelessWidget {
  final TurnCap cap;

  const TurnCapMeter({super.key, required this.cap});

  static const _maxSegments = 7;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final total = cap.windowSize.clamp(1, _maxSegments);
    final lit = (total - cap.turnsRemaining + 1).clamp(1, total);
    final phrase = switch (cap.turnsRemaining) {
      1 => 'Last turn',
      2 => 'Almost done',
      _ => 'Winding down',
    };

    return Semantics(
      label: '${cap.turnsRemaining} turns left',
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s3_5,
          vertical: AppSpacing.s2,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceLighter,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: colors.borderDefault),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s1_5,
          children: [
            Text(
              phrase,
              style: AppTypography.labelLarge.copyWith(
                color:
                    cap.turnsRemaining == 1 ? colors.brand : colors.textSubtle,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 5,
              children: [
                for (var i = 0; i < total; i++)
                  Container(
                    width: 18,
                    height: 3,
                    decoration: ShapeDecoration(
                      color: i < lit ? colors.brand : colors.borderDefault,
                      shape: const StadiumBorder(),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
