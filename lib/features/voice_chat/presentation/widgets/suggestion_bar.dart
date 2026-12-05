import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/answer_idea_sheet.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/suggestion_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Hàng gợi ý nổi phía trên, chỉ hiện khi tới lượt người học
class SuggestionBar extends StatelessWidget {
  const SuggestionBar({super.key});

  void _showIdea(BuildContext context, String messageId) {
    final cubit = context.read<VoiceSessionCubit>();
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder:
          (_) => AnswerIdeaSheet(generate: () => cubit.answerIdea(messageId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final (visible, ideaId, suggestions) = context.select((
      VoiceSessionCubit cubit,
    ) {
      final state = cubit.state;
      final yourTurn =
          state.orb == OrbState.idle || state.orb == OrbState.recording;
      return (
        yourTurn && !state.connecting,
        state.turnCap?.isReached == true ? null : state.ideaMessageId,
        state.hintsEnabled ? state.suggestions : const <String>[],
      );
    });
    if (!visible) return const SizedBox.shrink();

    return Positioned(
      top: AppSpacing.s2,
      left: AppSpacing.s4,
      right: AppSpacing.s4,
      child: SuggestionRow(
        onSuggest: ideaId == null ? null : () => _showIdea(context, ideaId),
        suggestions: suggestions,
      ),
    );
  }
}
