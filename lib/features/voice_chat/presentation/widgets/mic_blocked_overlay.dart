import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/session_notice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Che màn khi bị chặn micro
class MicBlockedOverlay extends StatelessWidget {
  const MicBlockedOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final blocked = context.select((VoiceSessionCubit c) => c.state.micBlocked);
    if (!blocked) return const SizedBox.shrink();
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Positioned.fill(
      child: SessionNotice(
        icon: PhosphorIcons.microphoneSlashDuotone,
        iconColor: colors.iconError,
        iconFill: colors.surfaceCriticalLighter,
        title: 'Microphone access required',
        message:
            'This speaking session needs microphone access to work. Please '
            'enable it in your phone settings.',
        action: 'Try again',
        onAction: context.read<VoiceSessionCubit>().retryMicrophone,
      ),
    );
  }
}
