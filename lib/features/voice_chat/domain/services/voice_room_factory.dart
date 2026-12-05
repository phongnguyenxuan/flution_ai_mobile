import 'package:flution_ai/features/voice_chat/domain/services/voice_room.dart';

/// Tạo phòng mới cho mỗi lần kết nối
abstract class VoiceRoomFactory {
  VoiceRoom create();
}
