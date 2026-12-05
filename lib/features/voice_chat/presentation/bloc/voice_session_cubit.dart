import 'dart:async';

import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/utils/logger.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/services/room_signal.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/check_credits_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/complete_session_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/generate_answer_idea_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_ai_context_use_case.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/session_connection.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/session_loader.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/transcript_recorder.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/turn_counter.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Một cuộc nói chuyện, theo `useImmersiveSpeakingSession` trên web.
///
/// Giọng nói đi qua phòng LiveKit; lời thoại do app lưu lên server.
@injectable
class VoiceSessionCubit extends Cubit<VoiceSessionState> {
  final SessionLoader _loader;
  final SessionConnection _connection;
  final TranscriptRecorder _transcript;
  final LoadAiContextUseCase _loadAiContext;
  final CheckCreditsUseCase _checkCredits;
  final CompleteSessionUseCase _completeSession;
  final GenerateAnswerIdeaUseCase _generateIdea;

  /// Cuộc có sẵn; `null` thì tạo mới theo [_topicId]
  String? _sessionId;
  final int? _topicId;

  VoiceSessionCubit(
    this._loader,
    this._connection,
    this._transcript,
    this._loadAiContext,
    this._checkCredits,
    this._completeSession,
    this._generateIdea, {
    @factoryParam String? sessionId,
    @factoryParam int? topicId,
  }) : _sessionId = sessionId,
       _topicId = topicId,
       super(const VoiceSessionState(connecting: true)) {
    _transcript.listen(
      onChanged: (messages) => _update((s) => s.copyWith(messages: messages)),
      onTurnSaved: () {
        _turns.count();
        _update((s) => s.copyWith(turnCap: _turns.cap));
      },
      onTurnsExhausted: _onTurnsExhausted,
      onSaveFailed: _showFailure,
    );
  }

  static const _agentJoinTimeout = Duration(seconds: 10);
  static const _contextReadyTimeout = Duration(seconds: 15);
  static const _maxRecording = Duration(minutes: 2);
  static const _noticeDuration = Duration(seconds: 2);

  final _turns = TurnCounter();
  Timer? _recordingTimer;
  Timer? _noticeTimer;
  bool _contextSent = false;

  String? get sessionId => _sessionId;

  void _update(VoiceSessionState Function(VoiceSessionState) change) {
    if (!isClosed) emit(change(state));
  }

  Future<void> connect() async {
    await _leaveRoom();
    if (isClosed) return;
    _resetTurn();
    _contextSent = false;
    _update(
      (s) => s.copyWith(
        orb: OrbState.idle,
        connecting: true,
        connected: false,
        error: null,
        canRetry: false,
      ),
    );

    final opened = await _loader.open(
      sessionId: _sessionId,
      topicId: _topicId,
      onCreated: (id) => _sessionId = id,
    );
    if (isClosed) return;
    final session = opened.fold((failure) {
      _fail(failure);
      return null;
    }, (value) => value);
    if (session == null) return;
    final (id, info) = session;
    if (info.ended) {
      _update((s) => s.copyWith(ended: true, connecting: false));
      return;
    }
    _turns.reset(info);
    _update((s) => s.copyWith(tutored: info.tutored, turnCap: _turns.cap));

    // Thiếu lịch sử vẫn nói chuyện tiếp được
    final history = await _loader.history(id);
    _transcript.restore(
      id,
      history.fold((failure) {
        logger.w('Load messages failed: $failure');
        return null;
      }, (messages) => messages),
    );

    final access = await _loader.access(id);
    if (isClosed) return;
    await access.fold((failure) async => _fail(failure), _join);
  }

  Future<void> _join(LiveKitAccess access) async {
    _startTimeout(
      _agentJoinTimeout,
      'AI agent is not available. Please retry.',
    );
    final joined = await _connection.join(access, _onSignal);
    if (joined == true) _update((s) => s.copyWith(connected: true));
    if (joined == false) _connectionError("Couldn't connect. Please retry.");
  }

  void _fail(ApiFailure failure) =>
      _connectionError(failure.nonTranslatedFailureMessage);

  void _connectionError(String message) {
    _connection.cancelTimeout();
    _update(
      (s) => s.copyWith(connecting: false, error: message, canRetry: true),
    );
  }

  /// Lỗi không cần kết nối lại
  void _showError(String message) =>
      _update((s) => s.copyWith(error: message, canRetry: false));

  void _showFailure(ApiFailure failure) =>
      _showError(failure.nonTranslatedFailureMessage);

  void _startTimeout(Duration timeout, String message) =>
      _connection.startTimeout(timeout, () => _connectionError(message));

  void _onSignal(RoomSignal signal) {
    switch (signal) {
      case AgentJoined():
        _onAgentJoined();
      case AgentLeft():
        if (state.orb == OrbState.aiSpeaking) _toIdle();
      case RoomReconnecting():
        _abortTurn();
        _update((s) => s.copyWith(connecting: true, connected: false));
      case RoomRestored():
        _contextSent = false;
        _update(
          (s) => s.copyWith(connecting: false, connected: true, error: null),
        );
      case RoomLost():
        _abortTurn();
        _update((s) => s.copyWith(connected: false));
        _connectionError('Connection lost. Please retry.');
      case AgentMessage():
        _onMessage(signal);
    }
  }

  Future<void> _onAgentJoined() async {
    _connection.cancelTimeout();
    // Xin quyền micro ngay để lần giữ nút đầu tiên không bị hộp thoại cắt
    await retryMicrophone();
    if (_contextSent || isClosed) return;
    _contextSent = true;

    final context = await _loadAiContext(_sessionId!);
    if (isClosed) return;
    context.fold(_fail, (payload) {
      _connection.send('context.setup', payload);
      _startTimeout(
        _contextReadyTimeout,
        'AI service is not responding. Please retry.',
      );
    });
  }

  /// Bật rồi tắt micro để xin quyền
  Future<void> retryMicrophone() async {
    if (!_connection.hasRoom) return;
    try {
      await _connection.setMicrophone(true);
      await _connection.setMicrophone(false);
      _update((s) => s.copyWith(micBlocked: false));
    } catch (error) {
      logger.w('Microphone unavailable', error: error);
      _update((s) => s.copyWith(micBlocked: true));
    }
  }

  Future<void> startRecording() async {
    if (!_connection.hasRoom || !state.connected || state.connecting) return;
    if (state.orb != OrbState.idle || state.turnCap?.isReached == true) return;

    _resetTurn();
    _update(
      (s) => s.copyWith(
        orb: OrbState.recording,
        suggestions: const [],
        error: null,
        micLabel: null,
      ),
    );
    _connection.send('start.speaking');
    _recordingTimer = Timer(_maxRecording, stopRecordingAndSend);
    try {
      await _connection.setMicrophone(true);
      // Thả tay trước khi micro kịp mở thì tắt lại
      if (state.orb != OrbState.recording) {
        await _connection.setMicrophone(false);
      }
    } catch (error) {
      logger.w('Microphone unavailable', error: error);
      _toIdle();
      _update((s) => s.copyWith(micBlocked: true));
    }
  }

  void cancelRecording() {
    if (state.orb != OrbState.recording) return;
    _stopMicrophone();
    _toIdle();
  }

  void stopRecordingAndSend() {
    if (state.orb != OrbState.recording) return;
    _stopMicrophone();
    _transcript.awaitUserTranscript();
    _connection.send('stop.speaking.and.reply');
    _update((s) => s.copyWith(orb: OrbState.thinking, suggestions: const []));
  }

  void _stopMicrophone() {
    _recordingTimer?.cancel();
    _connection.mute();
  }

  void interrupt() {
    if (state.orb != OrbState.aiSpeaking) return;
    _connection.send('interrupt');
    _toIdle();
  }

  void _toIdle() =>
      _update((s) => s.copyWith(orb: OrbState.idle, subtitle: ''));

  void _resetTurn() {
    _recordingTimer?.cancel();
    _transcript.resetTurn();
  }

  /// Bỏ lượt đang dở khi mất kết nối
  void _abortTurn() {
    if (state.orb == OrbState.recording) _stopMicrophone();
    _resetTurn();
    _update(
      (s) =>
          s.copyWith(orb: OrbState.idle, subtitle: '', suggestions: const []),
    );
  }

  void _onMessage(AgentMessage message) {
    final payload = message.payload;
    final text = payload['text'] is String ? payload['text'] as String : '';

    switch (message.type) {
      case 'context.ready':
        _connection.cancelTimeout();
        // Cuộc mới thì chờ AI chào rồi mới hiện nút micro
        _update(
          (s) => s.copyWith(
            connecting: s.messages.isEmpty,
            connected: true,
            error: null,
          ),
        );
      case 'transcript.partial':
        if (state.suggestions.isNotEmpty) {
          _update((s) => s.copyWith(suggestions: const []));
        }
      case 'transcript.final':
        if (payload['no_speech'] == true) {
          _onNoSpeech();
        } else {
          _transcript.userTranscript(text);
        }
      case 'response.chunk':
        if (state.orb != OrbState.aiSpeaking) {
          _update(
            (s) => s.copyWith(
              orb: OrbState.aiSpeaking,
              connecting: false,
              subtitle: '',
            ),
          );
        }
      case 'tts.transcript.delta':
        if (state.orb == OrbState.aiSpeaking) {
          _update((s) => s.copyWith(subtitle: s.subtitle + text));
        }
      case 'response.text_done':
        _transcript.replyReady('${payload['full_text'] ?? ''}');
      case 'response.done':
        _onReplyDone();
      case 'hint':
        final hints = payload['suggestions'];
        if (state.orb == OrbState.recording && hints is List) {
          _update(
            (s) => s.copyWith(suggestions: hints.whereType<String>().toList()),
          );
        }
      case 'error':
        _toIdle();
        _showError('${payload['message'] ?? 'Something went wrong'}');
    }
  }

  void _onNoSpeech() {
    if (state.orb != OrbState.thinking) return;
    _resetTurn();
    _update(
      (s) => s.copyWith(
        orb: OrbState.idle,
        suggestions: const [],
        micLabel: "I didn't catch that. Try again.",
      ),
    );
    _noticeTimer?.cancel();
    _noticeTimer = Timer(
      _noticeDuration,
      () => _update((s) => s.copyWith(micLabel: null)),
    );
  }

  void _onTurnsExhausted() {
    _turns.exhaust();
    _update(
      (s) => s.copyWith(
        turnCap: _turns.cap,
        // Có giới hạn lượt thì màn hết lượt đã báo thay
        error:
            _turns.hasLimit
                ? s.error
                : "You've reached the end of this session. Time to get your "
                    'feedback.',
        canRetry: false,
      ),
    );
  }

  Future<void> _onReplyDone() async {
    _transcript.finishTurn();
    _update(
      (s) => s.copyWith(
        orb: s.orb == OrbState.recording ? s.orb : OrbState.idle,
        connecting: false,
        subtitle: '',
      ),
    );

    final credits = await _checkCredits();
    credits.fold((_) {}, (depleted) {
      if (depleted) _update((s) => s.copyWith(outOfCredits: true));
    });
  }

  Future<void> complete() async {
    final id = _sessionId;
    if (id == null || state.completing) return;
    _update((s) => s.copyWith(completing: true));
    final result = await _completeSession(id);
    result.fold((failure) {
      _update((s) => s.copyWith(completing: false));
      _showFailure(failure);
    }, (_) => _update((s) => s.copyWith(completing: false, ended: true)));
  }

  Stream<String> answerIdea(String messageId) =>
      _generateIdea(_sessionId!, messageId);

  void toggleHints() =>
      _update((s) => s.copyWith(hintsEnabled: !s.hintsEnabled));

  void dismissError() => _update((s) => s.copyWith(error: null));

  Future<void> _leaveRoom() async {
    _recordingTimer?.cancel();
    _noticeTimer?.cancel();
    await _connection.leave();
  }

  @override
  Future<void> close() async {
    _transcript.dispose();
    await super.close();
    await _leaveRoom();
  }
}
