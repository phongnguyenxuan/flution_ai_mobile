import 'package:freezed_annotation/freezed_annotation.dart';

part 'today_action.freezed.dart';

/// Một hoạt động trong `actions` của `client/home/today`
@freezed
abstract class TodayAction with _$TodayAction {
  const factory TodayAction({
    /// `speaking_part1..3`, `writing_task2`, `pronunciation`, `free_speaking`
    required String mode,
    required String tab,
    required String prompt,

    /// `answer_out_loud`, `start_writing`, `read_aloud`, `start_talking`
    required String verb,
    @Default(false) bool noScore,
  }) = _TodayAction;
}
