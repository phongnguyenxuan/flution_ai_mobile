import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_detail.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Đọc thông tin cuộc
@lazySingleton
class LoadSessionDetailUseCase {
  final VoiceSessionRepository _repository;

  LoadSessionDetailUseCase(this._repository);

  Future<Either<ApiFailure, SessionDetail>> call(String id) =>
      _repository.detail(id);
}
