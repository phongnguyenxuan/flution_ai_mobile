import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/voice_chat_entities.dart';

abstract class VoiceChatRepository {
  Future<Either<ApiFailure, ResumeSession?>> resumeSession();

  Future<Either<ApiFailure, List<TopicPrompt>>> prompts();

  Future<Either<ApiFailure, int>> totalSessions();
}
