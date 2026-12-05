import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/utils/logger.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/patch_transcript_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/save_ai_message_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/save_user_message_use_case.dart';
import 'package:injectable/injectable.dart';

/// Giữ lời thoại và lưu lên server, câu người học luôn trước câu AI
@injectable
class TranscriptRecorder {
  final SaveUserMessageUseCase _saveUserMessage;
  final SaveAiMessageUseCase _saveAiMessage;
  final PatchTranscriptUseCase _patchTranscript;

  TranscriptRecorder(
    this._saveUserMessage,
    this._saveAiMessage,
    this._patchTranscript,
  );

  late void Function(List<SessionMessage> messages) _onChanged;
  late void Function() _onTurnSaved;
  late void Function() _onTurnsExhausted;
  late void Function(ApiFailure failure) _onSaveFailed;

  String _sessionId = '';
  List<SessionMessage> _messages = const [];
  bool _disposed = false;

  /// Đã gửi lượt nói, đang chờ transcript cuối để lưu
  bool _pendingUserSave = false;
  bool _userSaved = false;
  String? _turnMessageId;

  /// Câu trả lời của AI phải lưu sau câu của người học
  String? _pendingReply;
  int _localIds = 0;

  void listen({
    required void Function(List<SessionMessage> messages) onChanged,
    required void Function() onTurnSaved,
    required void Function() onTurnsExhausted,
    required void Function(ApiFailure failure) onSaveFailed,
  }) {
    _onChanged = onChanged;
    _onTurnSaved = onTurnSaved;
    _onTurnsExhausted = onTurnsExhausted;
    _onSaveFailed = onSaveFailed;
  }

  void restore(String sessionId, List<SessionMessage>? history) {
    _sessionId = sessionId;
    if (history != null) _publish(history);
  }

  void resetTurn() {
    _pendingUserSave = false;
    _userSaved = false;
    _turnMessageId = null;
    _pendingReply = null;
  }

  /// Lượt nói vừa được gửi, transcript tới sau sẽ được lưu
  void awaitUserTranscript() => _pendingUserSave = true;

  void userTranscript(String text) {
    if (_pendingUserSave) {
      _pendingUserSave = false;
      final id = 'local-${_localIds++}';
      _turnMessageId = id;
      _append(SessionMessage(id: id, text: text, fromAi: false));
      _saveUser(id, text);
    } else if (_turnMessageId case final String id) {
      // Bản sửa transcript đến sau
      _replace(id, (m) => m.copyWith(text: text));
      if (_userSaved) _patchTranscript(_sessionId, id, text);
    }
  }

  void replyReady(String reply) {
    if (_userSaved) {
      _saveReply(reply);
    } else {
      _pendingReply = reply;
    }
  }

  void finishTurn() {
    _flushReply();
    _turnMessageId = null;
    _userSaved = false;
  }

  void dispose() => _disposed = true;

  Future<void> _saveUser(String localId, String text) async {
    final result = await _saveUserMessage(_sessionId, text);
    if (_disposed) return;
    result.fold(_onSaveFailed, (messageId) {
      if (messageId == null) {
        _publish(_messages.where((m) => m.id != localId).toList());
        _onTurnsExhausted();
        return;
      }
      final latest = _messages.where((m) => m.id == localId);
      final current = latest.isEmpty ? text : latest.first.text;
      _replace(localId, (m) => m.copyWith(id: messageId));
      if (current != text) _patchTranscript(_sessionId, messageId, current);
      if (_turnMessageId == localId) _turnMessageId = messageId;
      _userSaved = true;
      _onTurnSaved();
      _flushReply();
    });
  }

  void _flushReply() {
    // Lượt này còn chờ lưu câu người học thì để `_saveUser` lưu sau
    if (_turnMessageId != null && !_userSaved) return;
    final reply = _pendingReply;
    if (reply == null) return;
    _pendingReply = null;
    _saveReply(reply);
  }

  Future<void> _saveReply(String text) async {
    final localId = 'local-${_localIds++}';
    _append(SessionMessage(id: localId, text: text, fromAi: true));
    final result = await _saveAiMessage(_sessionId, text);
    result.fold(
      (failure) => logger.w('Save AI message failed: $failure'),
      (id) => _replace(localId, (m) => m.copyWith(id: id)),
    );
  }

  void _append(SessionMessage message) => _publish([..._messages, message]);

  void _replace(String id, SessionMessage Function(SessionMessage) change) =>
      _publish([for (final m in _messages) m.id == id ? change(m) : m]);

  void _publish(List<SessionMessage> messages) {
    _messages = messages;
    if (!_disposed) _onChanged(messages);
  }
}
