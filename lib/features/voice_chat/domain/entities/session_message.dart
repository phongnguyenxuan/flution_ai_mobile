import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_message.freezed.dart';

@freezed
abstract class SessionMessage with _$SessionMessage {
  const factory SessionMessage({
    /// Id của server, hoặc id tạm khi chưa lưu xong
    required String id,
    required String text,
    required bool fromAi,
  }) = _SessionMessage;
}
