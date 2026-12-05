import 'package:flution_ai/features/voice_chat/presentation/widgets/out_of_credits_overlay.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/session_stage.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/suggestion_bar.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/turn_cap_overlay.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/turn_limit_overlay.dart';
import 'package:flutter/material.dart';

/// Phần dưới thanh trên: sân khấu cùng các lớp nổi
class SessionCanvas extends StatelessWidget {
  const SessionCanvas({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        SessionStage(),
        SuggestionBar(),
        TurnCapOverlay(),
        OutOfCreditsOverlay(),
        TurnLimitOverlay(),
      ],
    );
  }
}
