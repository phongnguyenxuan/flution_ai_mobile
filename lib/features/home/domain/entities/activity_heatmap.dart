import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_heatmap.freezed.dart';

@freezed
abstract class ActivityHeatmap with _$ActivityHeatmap {
  const factory ActivityHeatmap({
    /// Số buổi luyện từng ngày, liên tục và bắt đầu từ Chủ nhật
    @Default([])
    List<({DateTime date, int count, Map<String, int> breakdown})> days,
    @Default(0) int activeDaysTotal,

    /// Chưa luyện lần nào thì không hiện lưới
    @Default(false) bool hasActivity,
  }) = _ActivityHeatmap;
}
