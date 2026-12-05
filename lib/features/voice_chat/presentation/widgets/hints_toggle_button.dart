import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Bật tắt gợi ý
class HintsToggleButton extends StatelessWidget {
  const HintsToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final enabled = context.select(
      (VoiceSessionCubit c) => c.state.hintsEnabled,
    );

    return IconButton(
      visualDensity: VisualDensity.compact,
      tooltip: enabled ? 'Hints off' : 'Hints on',
      onPressed: context.read<VoiceSessionCubit>().toggleHints,
      icon: AppIcon(
        enabled ? PhosphorIcons.lightbulbFill : PhosphorIcons.lightbulbDuotone,
        size: 20,
        color: enabled ? colors.warning : null,
      ),
    );
  }
}
