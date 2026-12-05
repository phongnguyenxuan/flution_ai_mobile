import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_detail.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';

abstract class VoiceSessionRepository {
  /// Trả về `public_id`
  Future<Either<ApiFailure, String>> createSession({int? topicId});

  Future<Either<ApiFailure, SessionDetail>> detail(String id);

  Future<Either<ApiFailure, List<SessionMessage>>> messages(String id);

  Future<Either<ApiFailure, Map<String, dynamic>>> aiContext(String id);

  Future<Either<ApiFailure, LiveKitAccess>> liveKitAccess(String id);

  /// Trả về id tin nhắn, `null` khi server báo đã hết lượt
  Future<Either<ApiFailure, String?>> saveUserMessage(String id, String text);

  Future<Either<ApiFailure, String>> saveAiMessage(String id, String text);

  Future<Either<ApiFailure, Unit>> patchTranscript(
    String id,
    String messageId,
    String text,
  );

  Future<Either<ApiFailure, bool>> creditsDepleted();

  Future<Either<ApiFailure, Unit>> complete(String id);

  /// Gợi ý cách trả lời; mỗi phần tử là toàn bộ chữ nhận được tới lúc đó
  Stream<String> answerIdea(String id, String messageId);
}
