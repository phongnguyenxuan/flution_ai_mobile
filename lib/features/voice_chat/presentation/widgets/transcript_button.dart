import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/transcript_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Mở bảng lời thoại
class TranscriptButton extends StatelessWidget {
  const TranscriptButton({super.key});

  void _show(BuildContext context) {
    final cubit = context.read<VoiceSessionCubit>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder:
          (_) => BlocBuilder<VoiceSessionCubit, VoiceSessionState>(
            bloc: cubit,
            buildWhen: (before, after) => before.messages != after.messages,
            builder: (_, state) => TranscriptSheet(messages: state.messages),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      visualDensity: VisualDensity.compact,
      tooltip: 'Transcript',
      onPressed: () => _show(context),
      icon: const AppIcon(LucideIcons.messageSquareText, size: 20),
    );
  }
}
