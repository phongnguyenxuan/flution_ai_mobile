import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/connection_indicator.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/end_chat_button.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/hints_toggle_button.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/transcript_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Thanh trên: quay lại, trạng thái kết nối và các nút của cuộc
class SessionTopBar extends StatelessWidget {
  const SessionTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    final (connecting, connected, tutored) = context.select(
      (VoiceSessionCubit c) => (
        c.state.connecting,
        c.state.connected,
        c.state.tutored,
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s1,
        AppSpacing.s2,
        AppSpacing.s3,
        AppSpacing.s2,
      ),
      child: Row(
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: 'Back',
            onPressed: () => Navigator.maybePop(context),
            icon: const AppIcon(LucideIcons.chevronLeft, size: 22),
          ),
          ConnectionIndicator(connecting: connecting, connected: connected),
          const SizedBox(width: AppSpacing.s2),
          Expanded(
            child: Text(
              tutored ? 'Tutored Speaking' : 'Free Speaking',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelLarge.copyWith(
                color: colors.textDefault,
              ),
            ),
          ),
          const TranscriptButton(),
          const HintsToggleButton(),
          const EndChatButton(),
        ],
      ),
    );
  }
}
