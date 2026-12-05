import 'dart:async';

import 'package:flution_ai/core/utils/logger.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/services/room_signal.dart';
import 'package:flution_ai/features/voice_chat/domain/services/voice_room.dart';
import 'package:flution_ai/features/voice_chat/domain/services/voice_room_factory.dart';
import 'package:injectable/injectable.dart';

/// Giữ phòng thoại hiện tại cùng đồng hồ chờ agent
@injectable
class SessionConnection {
  final VoiceRoomFactory _factory;

  SessionConnection(this._factory);

  VoiceRoom? _room;
  StreamSubscription<RoomSignal>? _signals;
  Timer? _timeout;

  bool get hasRoom => _room != null;

  /// Trả `null` khi phòng đã bị bỏ trong lúc đang kết nối
  Future<bool?> join(
    LiveKitAccess access,
    void Function(RoomSignal signal) onSignal,
  ) async {
    final room = _factory.create();
    _room = room;
    _signals = room.signals.listen(onSignal);
    var joined = true;
    try {
      await room.connect(access);
    } catch (error, stackTrace) {
      logger.e('LiveKit connect failed', error: error, stackTrace: stackTrace);
      joined = false;
    }
    return _room == room ? joined : null;
  }

  void startTimeout(Duration duration, void Function() onTimeout) {
    _timeout?.cancel();
    _timeout = Timer(duration, onTimeout);
  }

  void cancelTimeout() => _timeout?.cancel();

  /// Ném lỗi khi không lấy được micro
  Future<void> setMicrophone(bool enabled) async =>
      _room?.setMicrophone(enabled);

  void mute() {
    setMicrophone(false).catchError((Object error) {
      logger.w('Mute failed', error: error);
    });
  }

  void send(String type, [Map<String, dynamic> payload = const {}]) {
    _room?.send(type, payload).catchError((Object error) {
      logger.w('Send $type failed', error: error);
    });
  }

  Future<void> leave() async {
    cancelTimeout();
    final room = _room;
    _room = null;
    await _signals?.cancel();
    _signals = null;
    try {
      await room?.dispose();
    } catch (error) {
      logger.w('Leave room failed', error: error);
    }
  }
}
