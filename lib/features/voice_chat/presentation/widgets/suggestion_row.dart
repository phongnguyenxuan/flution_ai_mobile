import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/suggest_button.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/suggestion_pill.dart';
import 'package:flutter/material.dart';

/// Nút "Suggest" và các cụm từ gợi ý trên một hàng
class SuggestionRow extends StatelessWidget {
  /// `null` thì ẩn nút "Suggest"
  final VoidCallback? onSuggest;
  final List<String> suggestions;

  const SuggestionRow({super.key, this.onSuggest, required this.suggestions});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Row(
      children: [
        if (onSuggest case final VoidCallback onTap) ...[
          SuggestButton(onTap: onTap),
          const SizedBox(width: AppSpacing.s2),
        ],
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: AppSpacing.s2,
              children: [
                for (final hint in suggestions)
                  SuggestionPill(
                    child: Text(
                      hint,
                      style: AppTypography.textXs.copyWith(
                        color: colors.textSubtle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
