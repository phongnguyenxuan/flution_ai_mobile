import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/suggestion_pill.dart';
import 'package:flutter/material.dart';

/// Nút xin gợi ý cách trả lời
class SuggestButton extends StatelessWidget {
  final VoidCallback onTap;

  const SuggestButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return InkWell(
      key: const Key('voice_session_suggest'),
      customBorder: const StadiumBorder(),
      onTap: onTap,
      child: SuggestionPill(
        fill: colors.surfacePrimaryLighter,
        border: colors.borderPrimaryLighter,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s1_5,
          children: [
            AppIcon(PhosphorIcons.sparkleFill, size: 12, color: colors.brand),
            Text(
              'Suggest',
              style: AppTypography.labelSmall.copyWith(color: colors.brand),
            ),
          ],
        ),
      ),
    );
  }
}
