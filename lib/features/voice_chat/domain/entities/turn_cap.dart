import 'package:freezed_annotation/freezed_annotation.dart';

part 'turn_cap.freezed.dart';

@freezed
abstract class TurnCap with _$TurnCap {
  const TurnCap._();

  const factory TurnCap({
    required int turnsRemaining,

    /// Số lượt cuối bắt đầu báo sắp hết
    required int windowSize,
  }) = _TurnCap;

  bool get isReached => turnsRemaining <= 0;
  bool get isWrappingUp => !isReached && turnsRemaining <= windowSize;
}
