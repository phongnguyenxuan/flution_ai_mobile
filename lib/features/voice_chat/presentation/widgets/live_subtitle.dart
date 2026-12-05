import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Phụ đề theo câu AI đang nói, câu cũ mờ dần
class LiveSubtitle extends StatelessWidget {
  final String text;

  const LiveSubtitle({super.key, required this.text});

  static final _sentenceEnd = RegExp(r'(?<=[.!?。！？])\s+|\n');

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final sentences =
        text.split(_sentenceEnd).where((s) => s.isNotEmpty).toList();

    // Cuộn ngược để luôn thấy phần mới nhất
    return SingleChildScrollView(
      reverse: true,
      child: Column(
        children: [
          for (final (i, sentence) in sentences.indexed)
            Opacity(
              opacity: switch (sentences.length - 1 - i) {
                0 => 1,
                1 => 0.55,
                _ => 0.3,
              },
              child: Text(
                sentence,
                textAlign: TextAlign.center,
                style: AppTypography.h3.copyWith(color: colors.textSubtle),
              ),
            ),
        ],
      ),
    );
  }
}
