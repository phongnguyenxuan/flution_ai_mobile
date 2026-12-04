import 'package:flution_ai/features/home/domain/entities/band_progress.dart';
import 'package:flution_ai/features/home/domain/entities/today_action.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'today_pick.freezed.dart';

@freezed
abstract class TodayPick with _$TodayPick {
  const factory TodayPick({
    /// Đã luyện xong hôm nay
    @Default(false) bool isDone,
    TodayAction? action,

    /// Gợi ý đổi sang hoạt động khác ("Rather write today?")
    TodayAction? switchAction,

    /// Tiến độ tới mục tiêu band, `null` nếu server không trả
    BandProgress? band,
  }) = _TodayPick;
}
