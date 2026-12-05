import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Lấy ngữ cảnh gửi cho agent
@lazySingleton
class LoadAiContextUseCase {
  final VoiceSessionRepository _repository;

  LoadAiContextUseCase(this._repository);

  Future<Either<ApiFailure, Map<String, dynamic>>> call(String id) =>
      _repository.aiContext(id);
}
