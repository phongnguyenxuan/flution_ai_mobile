import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/radius.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Khung thẻ chung của các khối Home, giống `HOME_CARD` bên web
class HomeCard extends StatelessWidget {
  final String? title;
  final Widget? trailing;
  final Widget child;

  const HomeCard({super.key, this.title, this.trailing, required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final radius = BorderRadius.circular(AppRadius.xl);

    return Material(
      color: colors.surfaceLighter,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: colors.borderDefault),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.s5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title case final String text) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      text,
                      style: AppTypography.textMd.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.textSubtle,
                      ),
                    ),
                  ),
                  if (trailing != null) trailing!,
                ],
              ),
              const SizedBox(height: AppSpacing.s3),
            ],
            child,
          ],
        ),
      ),
    );
  }
}

/// Ô vuông tô màu chứa icon
class ToneIcon extends StatelessWidget {
  final Color color;
  final Widget child;

  const ToneIcon({super.key, required this.color, required this.child});

  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 40,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(AppRadius.lg),
    ),
    child: child,
  );
}
