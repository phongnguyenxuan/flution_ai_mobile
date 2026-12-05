import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/mic_caption.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/mic_circle.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Nút tròn giữ để nói. Kéo ngón tay ra xa rồi thả để huỷ.
class MicButton extends StatefulWidget {
  /// idle, recording hoặc thinking
  final OrbState state;
  final VoidCallback onPressStart;
  final VoidCallback onPressEnd;
  final VoidCallback onCancel;
  final bool enabled;

  /// Thay cho nhãn mặc định
  final String? label;

  const MicButton({
    super.key,
    required this.state,
    required this.onPressStart,
    required this.onPressEnd,
    required this.onCancel,
    this.enabled = true,
    this.label,
  });

  @override
  State<MicButton> createState() => _MicButtonState();
}

class _MicButtonState extends State<MicButton>
    with SingleTickerProviderStateMixin {
  static const _size = 120.0;
  static const _cancelDistance = 120.0;

  /// Một vòng quay của cung tròn khi đang ghi
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  );
  bool _inCancelZone = false;

  @override
  void initState() {
    super.initState();
    _syncAnimation();
  }

  @override
  void didUpdateWidget(MicButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state != widget.state) {
      _inCancelZone = false;
      _syncAnimation();
    }
  }

  void _syncAnimation() {
    if (widget.state == OrbState.idle) {
      _spin.stop();
    } else {
      _spin.repeat();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  bool get _recording => widget.state == OrbState.recording;

  void _down(PointerDownEvent _) {
    if (!widget.enabled || widget.state != OrbState.idle) return;
    HapticFeedback.mediumImpact();
    widget.onPressStart();
  }

  void _move(PointerMoveEvent event) {
    if (!_recording) return;
    final offset = event.localPosition - const Offset(_size / 2, _size / 2);
    final outside = offset.distance > _cancelDistance;
    if (outside != _inCancelZone) setState(() => _inCancelZone = outside);
  }

  void _up(PointerUpEvent _) {
    if (!_recording) return;
    _inCancelZone ? widget.onCancel() : widget.onPressEnd();
  }

  @override
  Widget build(BuildContext context) {
    final thinking = widget.state == OrbState.thinking;
    final cancelling = _recording && _inCancelZone;
    final label =
        widget.label ??
        (cancelling
            ? 'Release to cancel'
            : _recording
            ? 'Listening...'
            : thinking
            ? 'Thinking...'
            : 'Hold to speak');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          button: true,
          enabled: widget.enabled && !thinking,
          label: label,
          child: Opacity(
            opacity: widget.enabled ? 1 : 0.5,
            child: Listener(
              key: const Key('voice_session_mic'),
              behavior: HitTestBehavior.opaque,
              onPointerDown: _down,
              onPointerMove: _move,
              onPointerUp: _up,
              onPointerCancel: (_) {
                if (_recording) widget.onCancel();
              },
              // Chặn trang cuộn theo khi kéo ngón tay để huỷ
              child: GestureDetector(
                onPanStart: (_) {},
                child: SizedBox.square(
                  dimension: _size,
                  child: MicCircle(
                    state: widget.state,
                    cancelling: cancelling,
                    spin: _spin,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s4),
        MicCaption(label: label, showCancelHint: _recording && !_inCancelZone),
      ],
    );
  }
}
