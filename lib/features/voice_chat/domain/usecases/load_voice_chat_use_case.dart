import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/voice_chat_entities.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_chat_repository.dart';
import 'package:injectable/injectable.dart';

/// Một lần tải của tab Voice chat. Phần lỗi là `null`; [resumeFailed] để phân
/// biệt với trường hợp không còn cuộc nào đang dở.
typedef VoiceChatResult = ({VoiceChatHub hub, bool resumeFailed});

@lazySingleton
class LoadVoiceChatUseCase {
  final VoiceChatRepository _repository;

  LoadVoiceChatUseCase(this._repository);

  Future<VoiceChatResult> call() async {
    final (resume, prompts, total) =
        await (
          _repository.resumeSession(),
          _repository.prompts(),
          _repository.totalSessions(),
        ).wait;

    return (
      hub: VoiceChatHub(
        resume: _valueOrNull(resume),
        prompts: _valueOrNull(prompts),
        totalSessions: _valueOrNull(total),
      ),
      resumeFailed: resume.isLeft(),
    );
  }

  T? _valueOrNull<T>(Either<ApiFailure, T?> result) =>
      result.fold<T?>((_) => null, (value) => value);
}
