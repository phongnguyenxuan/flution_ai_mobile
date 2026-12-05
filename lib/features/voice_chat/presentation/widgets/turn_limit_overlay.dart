import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/end_session_prompt.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/session_notice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Che màn khi đã hết lượt, chờ AI nói xong mới hiện
class TurnLimitOverlay extends StatelessWidget {
  const TurnLimitOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final visible = context.select(
      (VoiceSessionCubit c) =>
          c.state.turnCap?.isReached == true && c.state.orb == OrbState.idle,
    );
    if (!visible) return const SizedBox.shrink();
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Positioned.fill(
      child: SessionNotice(
        icon: PhosphorIcons.flagDuotone,
        iconColor: colors.brand,
        iconFill: colors.surfacePrimaryLighter,
        message:
            "You've reached the end of this session. Time to get your "
            'feedback.',
        action: 'Get my feedback',
        onAction: () => EndSessionPrompt.show(context, capped: true),
      ),
    );
  }
}
