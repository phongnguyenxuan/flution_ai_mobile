import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/turn_cap.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_session_state.freezed.dart';

@freezed
abstract class VoiceSessionState with _$VoiceSessionState {
  const VoiceSessionState._();

  const factory VoiceSessionState({
    @Default(OrbState.idle) OrbState orb,
    @Default(false) bool connecting,
    @Default(false) bool connected,
    @Default(false) bool micBlocked,
    @Default(true) bool hintsEnabled,
    @Default(false) bool tutored,
    @Default(false) bool outOfCredits,
    @Default(false) bool completing,

    /// Cuộc này đã kết thúc, màn hình nên đóng
    @Default(false) bool ended,
    @Default([]) List<String> suggestions,
    @Default([]) List<SessionMessage> messages,

    /// Phụ đề của câu AI đang nói
    @Default('') String subtitle,
    TurnCap? turnCap,

    /// Lời nhắc ngắn thay cho nhãn dưới nút micro
    String? micLabel,
    String? error,

    /// Lỗi kết nối thì cho thử lại
    @Default(false) bool canRetry,
  }) = _VoiceSessionState;

  /// Chỉ kết thúc được khi đã nói ít nhất một lượt và đang rảnh
  bool get canEnd => messages.length > 1 && orb == OrbState.idle && !completing;

  /// Câu hỏi gần nhất của AI đã lưu trên server, để xin gợi ý trả lời
  String? get ideaMessageId {
    for (final message in messages.reversed) {
      if (message.fromAi) {
        return int.tryParse(message.id) == null ? null : message.id;
      }
    }
    return null;
  }
}
