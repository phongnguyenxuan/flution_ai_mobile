import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Một câu trong lời thoại, AI bên trái, người học bên phải
class MessageBubble extends StatelessWidget {
  final String text;
  final bool fromAi;

  const MessageBubble({super.key, required this.text, required this.fromAi});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final side = fromAi ? Alignment.centerLeft : Alignment.centerRight;

    return Align(
      alignment: side,
      child: FractionallySizedBox(
        widthFactor: 0.85,
        child: Align(
          alignment: side,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.s3),
            decoration: BoxDecoration(
              color:
                  fromAi ? colors.surfaceDarker : colors.surfacePrimaryLighter,
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Text(
              text,
              style: AppTypography.textMd.copyWith(color: colors.textDefault),
            ),
          ),
        ),
      ),
    );
  }
}
