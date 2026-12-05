import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/network/api_call.dart';
import 'package:flution_ai/features/voice_chat/data/datasources/voice_session_remote_data_source.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_detail.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: VoiceSessionRepository)
class VoiceSessionRepositoryImpl implements VoiceSessionRepository {
  final VoiceSessionRemoteDataSource _remote;

  VoiceSessionRepositoryImpl(this._remote);

  @override
  Future<Either<ApiFailure, String>> createSession({int? topicId}) =>
      guardApiCall(() => _remote.createSession(topicId: topicId));

  @override
  Future<Either<ApiFailure, SessionDetail>> detail(String id) =>
      guardApiCall(() => _remote.detail(id));

  @override
  Future<Either<ApiFailure, List<SessionMessage>>> messages(String id) =>
      guardApiCall(() => _remote.messages(id));

  @override
  Future<Either<ApiFailure, Map<String, dynamic>>> aiContext(String id) =>
      guardApiCall(() => _remote.aiContext(id));

  @override
  Future<Either<ApiFailure, LiveKitAccess>> liveKitAccess(String id) =>
      guardApiCall(() => _remote.liveKitAccess(id));

  @override
  Future<Either<ApiFailure, String?>> saveUserMessage(String id, String text) =>
      guardApiCall(() => _remote.saveUserMessage(id, text));

  @override
  Future<Either<ApiFailure, String>> saveAiMessage(String id, String text) =>
      guardApiCall(() => _remote.saveAiMessage(id, text));

  @override
  Future<Either<ApiFailure, Unit>> patchTranscript(
    String id,
    String messageId,
    String text,
  ) => guardApiCall(() async {
    await _remote.patchTranscript(id, messageId, text);
    return unit;
  });

  @override
  Future<Either<ApiFailure, bool>> creditsDepleted() =>
      guardApiCall(_remote.creditsDepleted);

  @override
  Future<Either<ApiFailure, Unit>> complete(String id) =>
      guardApiCall(() async {
        await _remote.complete(id);
        return unit;
      });

  @override
  Stream<String> answerIdea(String id, String messageId) =>
      _remote.answerIdea(id, messageId);
}
