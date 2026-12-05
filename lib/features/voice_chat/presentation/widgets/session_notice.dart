import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/theme/component_styles.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Màn phủ dạng "icon, lời nhắn, nút": hết lượt hoặc bị chặn micro
class SessionNotice extends StatelessWidget {
  final String icon;
  final Color iconColor;
  final Color iconFill;
  final String? title;
  final String message;
  final String action;
  final VoidCallback onAction;

  const SessionNotice({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconFill,
    this.title,
    required this.message,
    required this.action,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<AppColorsExtension>()!;

    return Material(
      color: theme.scaffoldBackgroundColor.withValues(alpha: 0.95),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.s8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: iconFill,
                  shape: BoxShape.circle,
                ),
                child: AppIcon(icon, size: 32, color: iconColor),
              ),
              const SizedBox(height: AppSpacing.s6),
              if (title case final String text) ...[
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: AppTypography.h3.copyWith(color: colors.textDefault),
                ),
                const SizedBox(height: AppSpacing.s2),
              ],
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppTypography.textMd.copyWith(color: colors.textSubtle),
              ),
              const SizedBox(height: AppSpacing.s6),
              FilledButton(
                style: AppButtonStyles.medium,
                onPressed: onAction,
                child: Text(action),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
