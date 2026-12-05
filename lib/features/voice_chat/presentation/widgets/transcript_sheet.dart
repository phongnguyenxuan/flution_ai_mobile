import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/message_bubble.dart';
import 'package:flutter/material.dart';

/// Toàn bộ lời thoại của cuộc nói chuyện
class TranscriptSheet extends StatelessWidget {
  final List<SessionMessage> messages;

  const TranscriptSheet({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s4,
            AppSpacing.s2,
            AppSpacing.s2,
            AppSpacing.s2,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Transcript',
                  style: AppTypography.h3.copyWith(color: colors.textDefault),
                ),
              ),
              IconButton(
                tooltip: 'Close',
                onPressed: () => Navigator.pop(context),
                icon: const AppIcon(LucideIcons.x, size: 20),
              ),
            ],
          ),
        ),
        Divider(height: 1, color: colors.borderDefault),
        Expanded(
          child:
              messages.isEmpty
                  ? Center(
                    child: Text(
                      'Hold to speak',
                      style: AppTypography.textMd.copyWith(
                        color: colors.textSubtlest,
                      ),
                    ),
                  )
                  // Đảo chiều để mở ra là thấy câu mới nhất
                  : ListView.separated(
                    reverse: true,
                    padding: const EdgeInsets.all(AppSpacing.s4),
                    itemCount: messages.length,
                    separatorBuilder:
                        (_, _) => const SizedBox(height: AppSpacing.s4),
                    itemBuilder: (_, i) {
                      final message = messages[messages.length - 1 - i];
                      return MessageBubble(
                        text: message.text,
                        fromAi: message.fromAi,
                      );
                    },
                  ),
        ),
      ],
    );
  }
}
