import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Đọc lịch sử lời thoại
@lazySingleton
class LoadSessionMessagesUseCase {
  final VoiceSessionRepository _repository;

  LoadSessionMessagesUseCase(this._repository);

  Future<Either<ApiFailure, List<SessionMessage>>> call(String id) =>
      _repository.messages(id);
}
