import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:injectable/injectable.dart';

/// Gợi ý cách trả lời, chữ hiện dần
@lazySingleton
class GenerateAnswerIdeaUseCase {
  final VoiceSessionRepository _repository;

  GenerateAnswerIdeaUseCase(this._repository);

  Stream<String> call(String id, String messageId) =>
      _repository.answerIdea(id, messageId);
}
