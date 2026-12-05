import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flutter/material.dart';

/// Vòng xoay khi đang kết nối, chấm màu khi đã rõ trạng thái
class ConnectionIndicator extends StatelessWidget {
  final bool connecting;
  final bool connected;

  const ConnectionIndicator({
    super.key,
    required this.connecting,
    required this.connected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    if (connecting) {
      return const SizedBox.square(
        dimension: 12,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    return Semantics(
      label: connected ? 'Connected' : 'Disconnected',
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: connected ? colors.success : colors.iconError,
        ),
      ),
    );
  }
}
