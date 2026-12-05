import 'dart:math' as math;

import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flutter/material.dart';

/// Bảy thanh sóng khi AI đang nói, chạm để ngắt lời
class AiWaveform extends StatefulWidget {
  final VoidCallback onTap;

  /// Độ to của giọng AI, 0..1. Chưa có TTS thì giữ mức mặc định.
  final double amplitude;

  const AiWaveform({super.key, required this.onTap, this.amplitude = 0.35});

  @override
  State<AiWaveform> createState() => _AiWaveformState();
}

class _AiWaveformState extends State<AiWaveform>
    with SingleTickerProviderStateMixin {
  static const _barWidth = 28.0;
  static const _maxHeight = 80.0;

  // Tần số, pha, chiều cao tương đối và màu, giống web
  static const _bars = [
    (7.4, 0.0, 0.35, AppColors.waveformBlue),
    (9.1, 1.8, 0.5, AppColors.waveformCoral),
    (6.3, 3.5, 1.0, AppColors.primary500),
    (8.7, 0.9, 0.65, AppColors.waveformCoral),
    (7.0, 2.4, 0.9, AppColors.waveformAmber),
    (9.5, 4.1, 0.45, AppColors.primary500),
    (6.8, 1.2, 0.35, AppColors.waveformAmber),
  ];

  late final AnimationController _clock = AnimationController.unbounded(
    vsync: this,
  )..animateTo(3600, duration: const Duration(hours: 1));

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  double _height((double, double, double, Color) bar) {
    final (freq, phase, relative, _) = bar;
    final t = _clock.value;
    final breath = 4 * relative * math.sin(t * 1.8 + phase);
    final swing =
        _maxHeight *
        0.45 *
        math.sin(t * freq + phase).abs() *
        math.min(1, widget.amplitude * 7);
    // Không thấp hơn bề rộng để đầu thanh luôn tròn
    return math.max(_barWidth, _maxHeight * relative + breath + swing);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          button: true,
          label: 'Tap to interrupt',
          child: GestureDetector(
            key: const Key('voice_session_waveform'),
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: SizedBox(
              height: 140,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: AnimatedBuilder(
                  animation: _clock,
                  builder:
                      (context, _) => Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: AppSpacing.s4,
                        children: [
                          for (final bar in _bars)
                            Container(
                              width: _barWidth,
                              height: _height(bar),
                              decoration: ShapeDecoration(
                                color: bar.$4,
                                shape: const StadiumBorder(),
                              ),
                            ),
                        ],
                      ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.s3),
        Text(
          'Tap to interrupt',
          style: AppTypography.textXs.copyWith(color: colors.textSubtlest),
        ),
      ],
    );
  }
}
