import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_detail.freezed.dart';

@freezed
abstract class SessionDetail with _$SessionDetail {
  const factory SessionDetail({
    @Default(false) bool ended,
    @Default(false) bool tutored,

    /// Ba trường giới hạn lượt có thể vắng
    int? turnLimit,
    int? wrapUpTurns,
    int? turnsUsed,
  }) = _SessionDetail;
}
