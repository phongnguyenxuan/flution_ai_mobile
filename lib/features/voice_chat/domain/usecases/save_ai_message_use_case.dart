import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Lưu câu trả lời của AI
@lazySingleton
class SaveAiMessageUseCase {
  final VoiceSessionRepository _repository;

  SaveAiMessageUseCase(this._repository);

  Future<Either<ApiFailure, String>> call(String id, String text) =>
      _repository.saveAiMessage(id, text);
}
