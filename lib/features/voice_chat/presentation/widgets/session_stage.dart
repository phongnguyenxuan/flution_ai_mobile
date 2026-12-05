import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/ai_waveform.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/connecting_indicator.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/live_subtitle.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/mic_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Giữa màn: đang kết nối, sóng âm khi AI nói, hoặc nút micro
class SessionStage extends StatelessWidget {
  const SessionStage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<VoiceSessionCubit>();
    final (connecting, orb, connected, label, subtitle) = context.select(
      (VoiceSessionCubit c) => (
        c.state.connecting,
        c.state.orb,
        c.state.connected,
        c.state.micLabel,
        c.state.subtitle,
      ),
    );

    final Widget content;
    if (connecting) {
      content = const ConnectingIndicator(key: ValueKey('connecting'));
    } else if (orb == OrbState.aiSpeaking) {
      content = Column(
        key: const ValueKey('ai'),
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.s4,
        children: [
          AiWaveform(onTap: cubit.interrupt),
          // Cao cố định để phụ đề không đẩy sóng âm
          SizedBox(height: 96, child: LiveSubtitle(text: subtitle)),
        ],
      );
    } else {
      content = MicButton(
        key: const ValueKey('mic'),
        state: orb,
        enabled: connected,
        label: label,
        onPressStart: cubit.startRecording,
        onPressEnd: cubit.stopRecordingAndSend,
        onCancel: cubit.cancelRecording,
      );
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: content,
        ),
      ),
    );
  }
}
