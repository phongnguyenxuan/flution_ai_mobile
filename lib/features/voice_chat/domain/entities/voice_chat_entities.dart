import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_chat_entities.freezed.dart';

/// Cuộc nói chuyện còn dở
@freezed
abstract class ResumeSession with _$ResumeSession {
  const factory ResumeSession({
    required String id,
    required String title,
    String? emoji,
    @Default(0) int progressPercent,
    @Default(0) int minutesLeft,
  }) = _ResumeSession;
}

/// Chủ đề gợi ý để mở đầu
@freezed
abstract class TopicPrompt with _$TopicPrompt {
  const factory TopicPrompt({
    required int id,
    required String label,
    String? emoji,
  }) = _TopicPrompt;
}

@freezed
abstract class VoiceChatHub with _$VoiceChatHub {
  const VoiceChatHub._();

  const factory VoiceChatHub({
    ResumeSession? resume,
    List<TopicPrompt>? prompts,

    /// Tổng số cuộc nói chuyện đã có
    int? totalSessions,
  }) = _VoiceChatHub;

  /// Chưa nói chuyện lần nào thì gợi ý vài chủ đề để bắt đầu
  bool get isNewUser => resume == null && totalSessions == 0;
}
