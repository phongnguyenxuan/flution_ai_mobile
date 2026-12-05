import 'package:flution_ai/features/voice_chat/data/datasources/live_kit_voice_room.dart';
import 'package:flution_ai/features/voice_chat/domain/services/voice_room.dart';
import 'package:flution_ai/features/voice_chat/domain/services/voice_room_factory.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: VoiceRoomFactory)
class LiveKitVoiceRoomFactory implements VoiceRoomFactory {
  @override
  VoiceRoom create() => LiveKitVoiceRoom();
}
