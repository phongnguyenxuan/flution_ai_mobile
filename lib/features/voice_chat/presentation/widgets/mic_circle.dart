import 'dart:math' as math;

import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/mic_arc_painter.dart';
import 'package:flutter/material.dart';

/// Vòng tròn của nút micro, đổi cỡ và màu theo trạng thái
class MicCircle extends StatelessWidget {
  static const _idleSize = 120.0;
  static const _recordingSize = 86.0;
  static const _thinkingSize = 48.0;

  final OrbState state;

  /// Ngón tay đang ở vùng huỷ
  final bool cancelling;
  final Animation<double> spin;

  const MicCircle({
    super.key,
    required this.state,
    required this.cancelling,
    required this.spin,
  });

  @override
  Widget build(BuildContext context) {
    final thinking = state == OrbState.thinking;
    final recording = state == OrbState.recording;
    final color =
        thinking
            ? AppColors.neutral300
            : cancelling
            ? AppColors.neutral400
            : AppColors.primary600;
    final diameter =
        thinking
            ? _thinkingSize
            : recording
            ? _recordingSize
            : _idleSize;

    return AnimatedBuilder(
      animation: spin,
      builder: (context, circle) {
        // Đang nghĩ thì phập phồng nhẹ
        final pulse =
            thinking ? 1 + 0.1 * math.sin(spin.value * 2 * math.pi) : 1.0;
        return CustomPaint(
          painter:
              recording
                  ? MicArcPainter(
                    color: color,
                    turn: cancelling ? 0 : spin.value,
                  )
                  : null,
          child: Center(child: Transform.scale(scale: pulse, child: circle)),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
