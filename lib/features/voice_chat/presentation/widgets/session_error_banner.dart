import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Dải báo lỗi, ẩn khi không có lỗi
class SessionErrorBanner extends StatelessWidget {
  const SessionErrorBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final (message, canRetry) = context.select(
      (VoiceSessionCubit c) => (c.state.error, c.state.canRetry),
    );
    if (message == null) return const SizedBox.shrink();
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final cubit = context.read<VoiceSessionCubit>();

    return Container(
      color: colors.surfaceCriticalLighter,
      padding: const EdgeInsets.only(left: AppSpacing.s4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              style: AppTypography.textMd.copyWith(color: colors.textError),
            ),
          ),
          if (canRetry)
            TextButton(onPressed: cubit.connect, child: const Text('Retry')),
          IconButton(
            tooltip: 'Dismiss',
            onPressed: cubit.dismissError,
            icon: AppIcon(LucideIcons.x, size: 16, color: colors.textError),
          ),
        ],
      ),
    );
  }
}
