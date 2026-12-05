import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/turn_cap_meter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Đồng hồ lượt nổi khi cuộc sắp hết lượt
class TurnCapOverlay extends StatelessWidget {
  const TurnCapOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final cap = context.select((VoiceSessionCubit c) => c.state.turnCap);
    if (cap == null || !cap.isWrappingUp) return const SizedBox.shrink();

    return Positioned(
      top: AppSpacing.s12 + AppSpacing.s2,
      left: 0,
      right: 0,
      child: IgnorePointer(child: Center(child: TurnCapMeter(cap: cap))),
    );
  }
}
