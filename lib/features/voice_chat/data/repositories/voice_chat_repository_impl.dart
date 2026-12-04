import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/network/api_call.dart';
import 'package:flution_ai/features/voice_chat/data/datasources/voice_chat_remote_data_source.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/voice_chat_entities.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_chat_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: VoiceChatRepository)
class VoiceChatRepositoryImpl implements VoiceChatRepository {
  final VoiceChatRemoteDataSource _remote;

  VoiceChatRepositoryImpl(this._remote);

  @override
  Future<Either<ApiFailure, ResumeSession?>> resumeSession() =>
      guardApiCall(_remote.resumeSession);

  @override
  Future<Either<ApiFailure, List<TopicPrompt>>> prompts() =>
      guardApiCall(_remote.prompts);

  @override
  Future<Either<ApiFailure, int>> totalSessions() =>
      guardApiCall(_remote.totalSessions);
}
