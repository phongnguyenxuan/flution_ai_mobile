import 'package:flution_ai/design_system/theme/component_styles.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/end_session_prompt.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Nút kết thúc cuộc nói chuyện
class EndChatButton extends StatelessWidget {
  const EndChatButton({super.key});

  @override
  Widget build(BuildContext context) {
    final (canEnd, completing, capped) = context.select(
      (VoiceSessionCubit c) => (
        c.state.canEnd,
        c.state.completing,
        c.state.turnCap?.isReached == true,
      ),
    );

    return FilledButton(
      key: const Key('voice_session_end'),
      style: AppButtonStyles.small,
      onPressed:
          canEnd ? () => EndSessionPrompt.show(context, capped: capped) : null,
      child:
          completing
              ? const SizedBox.square(
                dimension: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
              : const Text('End Chat'),
    );
  }
}
