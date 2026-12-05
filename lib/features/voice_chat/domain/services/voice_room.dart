import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/services/room_signal.dart';

/// Phòng thoại với agent. Mỗi đối tượng chỉ dùng cho một lần kết nối.
abstract class VoiceRoom {
  Stream<RoomSignal> get signals;

  Future<void> connect(LiveKitAccess access);

  /// Bật tắt tiếng gửi đi. Ném lỗi khi không lấy được micro.
  Future<void> setMicrophone(bool enabled);

  Future<void> send(String type, [Map<String, dynamic> payload = const {}]);

  Future<void> dispose();
}
