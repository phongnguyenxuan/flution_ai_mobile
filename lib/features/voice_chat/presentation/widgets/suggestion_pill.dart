import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flutter/material.dart';

/// Khung viên thuốc của hàng gợi ý
class SuggestionPill extends StatelessWidget {
  final Widget child;
  final Color? fill;
  final Color? border;

  const SuggestionPill({
    super.key,
    required this.child,
    this.fill,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s3,
        vertical: AppSpacing.s1_5,
      ),
      decoration: ShapeDecoration(
        color: fill ?? colors.surfaceLighter,
        shape: StadiumBorder(
          side: BorderSide(color: border ?? colors.borderDefault),
        ),
      ),
      child: child,
    );
  }
}
