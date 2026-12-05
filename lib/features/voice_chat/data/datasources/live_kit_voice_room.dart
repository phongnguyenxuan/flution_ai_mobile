import 'dart:async';
import 'dart:convert';

import 'package:flution_ai/core/utils/logger.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/services/room_signal.dart';
import 'package:flution_ai/features/voice_chat/domain/services/voice_room.dart';
import 'package:livekit_client/livekit_client.dart' hide logger;

class LiveKitVoiceRoom implements VoiceRoom {
  final Room _room = Room(
    roomOptions: const RoomOptions(
      // Chỉ tắt tiếng, giữ micro chạy để lần nói sau không mất đầu câu
      defaultAudioCaptureOptions: AudioCaptureOptions(
        stopAudioCaptureOnMute: false,
      ),
    ),
  );
  final _signals = StreamController<RoomSignal>.broadcast();
  late final EventsListener<RoomEvent> _listener = _room.createListener();
  int _sent = 0;

  @override
  Stream<RoomSignal> get signals => _signals.stream;

  @override
  Future<void> connect(LiveKitAccess access) async {
    _listener
      ..on<TrackSubscribedEvent>((event) {
        if (event.track is AudioTrack) _add(const AgentJoined());
      })
      ..on<TrackUnsubscribedEvent>((event) {
        if (event.track is AudioTrack) _add(const AgentLeft());
      })
      ..on<RoomReconnectingEvent>((_) => _add(const RoomReconnecting()))
      ..on<RoomReconnectedEvent>((_) => _add(const RoomRestored()))
      ..on<RoomDisconnectedEvent>((_) => _add(const RoomLost()))
      ..on<DataReceivedEvent>((event) => _receive(event.data));
    await _room.connect(access.url, access.token);
  }

  void _add(RoomSignal signal) {
    if (!_signals.isClosed) _signals.add(signal);
  }

  void _receive(List<int> data) {
    try {
      final message = jsonDecode(utf8.decode(data)) as Map<String, dynamic>;
      final payload = message['payload'];
      _add(
        AgentMessage(
          message['type'] as String,
          messageId: '${message['messageId'] ?? ''}',
          payload: payload is Map<String, dynamic> ? payload : const {},
        ),
      );
    } catch (error) {
      logger.w('Bad data channel message', error: error);
    }
  }

  @override
  Future<void> setMicrophone(bool enabled) async {
    await _room.localParticipant?.setMicrophoneEnabled(enabled);
  }

  @override
  Future<void> send(
    String type, [
    Map<String, dynamic> payload = const {},
  ]) async {
    final id = '${DateTime.now().microsecondsSinceEpoch}-${_sent++}';
    await _room.localParticipant?.publishData(
      utf8.encode(
        jsonEncode({'type': type, 'messageId': id, 'payload': payload}),
      ),
      reliable: true,
    );
  }

  @override
  Future<void> dispose() async {
    await _signals.close();
    await _listener.dispose();
    await _room.disconnect();
    await _room.dispose();
  }
}
