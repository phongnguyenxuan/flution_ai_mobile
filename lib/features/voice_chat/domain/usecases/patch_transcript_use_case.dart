import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Sửa transcript đã lưu
@lazySingleton
class PatchTranscriptUseCase {
  final VoiceSessionRepository _repository;

  PatchTranscriptUseCase(this._repository);

  Future<Either<ApiFailure, Unit>> call(
    String id,
    String messageId,
    String text,
  ) => _repository.patchTranscript(id, messageId, text);
}
