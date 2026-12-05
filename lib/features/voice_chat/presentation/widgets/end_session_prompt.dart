import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/session_confirm_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Hỏi lại rồi kết thúc cuộc nói chuyện
abstract final class EndSessionPrompt {
  static Future<void> show(BuildContext context, {required bool capped}) async {
    final cubit = context.read<VoiceSessionCubit>();
    final confirmed = await SessionConfirmDialog(
      title: capped ? 'Get your feedback?' : 'End this session?',
      message:
          capped
              ? "We'll review the whole conversation and send your feedback."
              : "You'll see your feedback after ending. You can't continue "
                  'this conversation afterward.',
      confirm: capped ? 'Get my feedback' : 'End session',
      cancel: capped ? 'Not yet' : 'Keep talking',
    ).show(context);
    // Giữ cubit từ trước vì nút gọi hàm này có thể đã rời cây
    if (confirmed && !cubit.isClosed) await cubit.complete();
  }
}
