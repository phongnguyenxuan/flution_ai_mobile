import 'package:flution_ai/features/home/domain/entities/streak_day.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'weekly_streak.freezed.dart';

@freezed
abstract class WeeklyStreak with _$WeeklyStreak {
  const factory WeeklyStreak({
    @Default(0) int currentStreak,
    @Default([]) List<StreakDay> days,
  }) = _WeeklyStreak;
}
