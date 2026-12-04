import 'package:freezed_annotation/freezed_annotation.dart';

part 'streak_day.freezed.dart';

enum StreakStatus { completed, missed, today, upcoming }

@freezed
abstract class StreakDay with _$StreakDay {
  const factory StreakDay({
    /// Thứ trong tuần do backend trả, ví dụ "Mon"
    required String day,
    required int date,
    required StreakStatus status,
  }) = _StreakDay;
}
