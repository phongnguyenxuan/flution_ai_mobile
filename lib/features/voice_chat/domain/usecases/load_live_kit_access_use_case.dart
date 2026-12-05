import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Xin quyền vào phòng thoại
@lazySingleton
class LoadLiveKitAccessUseCase {
  final VoiceSessionRepository _repository;

  LoadLiveKitAccessUseCase(this._repository);

  Future<Either<ApiFailure, LiveKitAccess>> call(String id) =>
      _repository.liveKitAccess(id);
}
