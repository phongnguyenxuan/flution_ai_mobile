import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Kiểm tra đã hết credit chưa
@lazySingleton
class CheckCreditsUseCase {
  final VoiceSessionRepository _repository;

  CheckCreditsUseCase(this._repository);

  Future<Either<ApiFailure, bool>> call() => _repository.creditsDepleted();
}
