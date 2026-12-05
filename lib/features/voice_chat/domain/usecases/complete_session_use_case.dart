import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Kết thúc cuộc trên server
@lazySingleton
class CompleteSessionUseCase {
  final VoiceSessionRepository _repository;

  CompleteSessionUseCase(this._repository);

  Future<Either<ApiFailure, Unit>> call(String id) => _repository.complete(id);
}
