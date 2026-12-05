import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Mở cuộc nói chuyện, trả về `public_id`
@lazySingleton
class CreateSessionUseCase {
  final VoiceSessionRepository _repository;

  CreateSessionUseCase(this._repository);

  Future<Either<ApiFailure, String>> call({int? topicId}) =>
      _repository.createSession(topicId: topicId);
}
