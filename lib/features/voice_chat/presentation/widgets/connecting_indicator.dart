import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Chấm tròn và chữ "Connecting..."
class ConnectingIndicator extends StatelessWidget {
  const ConnectingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.s4,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: colors.surfaceDisabled,
            shape: BoxShape.circle,
          ),
        ),
        Text(
          'Connecting...',
          style: AppTypography.textMd.copyWith(color: colors.textSubtlest),
        ),
      ],
    );
  }
}
