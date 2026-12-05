import 'package:flution_ai/design_system/icons/app_icon.dart';
import 'package:flution_ai/design_system/icons/app_icons.dart';
import 'package:flution_ai/design_system/theme/theme_extensions/app_colors.dart';
import 'package:flution_ai/design_system/theme/tokens/spacing..dart';
import 'package:flution_ai/design_system/theme/tokens/typography.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/voice_chat_entities.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_chat_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/widgets/voice_chat_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Màn Voice chat theo mock "04 Voice chat" trên Figma, nội dung giống web
/// `/speaking`. Cần một [VoiceChatCubit] ở phía trên.
class VoiceChatPage extends StatelessWidget {
  /// Mở màn nói chuyện: tiếp cuộc [sessionId], theo [topicId], hoặc tự do
  final void Function({String? sessionId, int? topicId}) onStartSession;

  const VoiceChatPage({super.key, required this.onStartSession});

  void _comingSoon(BuildContext context) =>
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Coming soon')));

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;
    void soon() => _comingSoon(context);

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<VoiceChatCubit, VoiceChatHub>(
          builder:
              (context, hub) => RefreshIndicator(
                onRefresh: context.read<VoiceChatCubit>().load,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppSpacing.s4),
                  children: [
                    _header(context),
                    const SizedBox(height: AppSpacing.s4),
                    VoiceChatHero(
                      hub: hub,
                      onStart: () => onStartSession(),
                      onTopic: (topic) => onStartSession(topicId: topic.id),
                      onMoreTopics: soon,
                      onResume: () => onStartSession(sessionId: hub.resume?.id),
                      onViewAll: soon,
                    ),
                    const SizedBox(height: AppSpacing.s4),
                    Text(
                      'Other practice',
                      style: AppTypography.overline.copyWith(
                        color: colors.textSubtlest,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s2),
                    PronunciationCard(onTap: soon),
                  ],
                ),
              ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorsExtension>()!;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Voice chat',
                style: AppTypography.h2.copyWith(color: colors.textDefault),
              ),
              Text(
                'Practice speaking with the AI. Just start talking.',
                style: AppTypography.textXs.copyWith(color: colors.textSubtle),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Notifications',
          onPressed: () => _comingSoon(context),
          icon: AppIcon(
            PhosphorIcons.bellFill,
            size: 22,
            color: colors.iconSubtlest,
          ),
        ),
      ],
    );
  }
}
