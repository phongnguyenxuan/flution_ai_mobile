import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_detail.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/create_session_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_live_kit_access_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_session_detail_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_session_messages_use_case.dart';
import 'package:injectable/injectable.dart';

/// Tải dữ liệu cần có trước khi vào phòng
@injectable
class SessionLoader {
  final CreateSessionUseCase _create;
  final LoadSessionDetailUseCase _detail;
  final LoadSessionMessagesUseCase _messages;
  final LoadLiveKitAccessUseCase _access;

  SessionLoader(this._create, this._detail, this._messages, this._access);

  /// Mở cuộc [sessionId]; `null` thì tạo mới theo [topicId]
  Future<Either<ApiFailure, (String, SessionDetail)>> open({
    String? sessionId,
    int? topicId,
    required void Function(String id) onCreated,
  }) async {
    var id = sessionId;
    if (id == null) {
      final created = await _create(topicId: topicId);
      final failure = created.fold((failure) => failure, (_) => null);
      if (failure != null) return left(failure);
      id = created.getOrElse(() => '');
      onCreated(id);
    }
    final detail = await _detail(id);
    return detail.map((info) => (id!, info));
  }

  Future<Either<ApiFailure, List<SessionMessage>>> history(String id) =>
      _messages(id);

  Future<Either<ApiFailure, LiveKitAccess>> access(String id) => _access(id);
}
