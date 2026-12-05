import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Nhãn dưới nút micro và dòng gợi ý cách huỷ
class MicCaption extends StatelessWidget {
  final String label;
  final bool showCancelHint;

  const MicCaption({
    super.key,
    required this.label,
    required this.showCancelHint,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final hint = AppTypography.textMd.copyWith(color: colors.textSubtlest);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: hint.copyWith(fontWeight: FontWeight.w500)),
        // Giữ chỗ sẵn để nút không nhảy khi dòng gợi ý hiện ra
        Visibility.maintain(
          visible: showCancelHint,
          child: Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s1),
            child: Text('Drag away to cancel', style: hint),
          ),
        ),
      ],
    );
  }
}
