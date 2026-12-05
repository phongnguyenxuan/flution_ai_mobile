import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/mic_blocked_overlay.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/session_canvas.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/session_confirm_dialog.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/session_error_banner.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/session_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Màn nói chuyện với AI, theo `ImmersiveSpeakingSessionPage` trên web.
/// Cần một [VoiceSessionCubit] ở phía trên.
class VoiceSessionPage extends StatelessWidget {
  /// Gọi khi cuộc nói chuyện đã kết thúc trên server
  final VoidCallback onCompleted;

  const VoiceSessionPage({super.key, required this.onCompleted});

  Future<void> _leave(BuildContext context) async {
    final leave = await const SessionConfirmDialog(
      title: 'Discard this recording?',
      message: 'Your current recording will be lost if you leave.',
      confirm: 'Discard and leave',
      cancel: 'Stay',
    ).show(context);
    if (leave && context.mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Đang giữa một lượt thì hỏi lại trước khi thoát
    final idle = context.select(
      (VoiceSessionCubit c) => c.state.orb == OrbState.idle,
    );

    return BlocListener<VoiceSessionCubit, VoiceSessionState>(
      listenWhen: (before, after) => !before.ended && after.ended,
      listener: (_, _) => onCompleted(),
      child: PopScope(
        canPop: idle,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _leave(context);
        },
        child: const Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  children: [
                    SessionTopBar(),
                    SessionErrorBanner(),
                    Expanded(child: SessionCanvas()),
                  ],
                ),
                MicBlockedOverlay(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
