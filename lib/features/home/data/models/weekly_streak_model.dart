// ignore_for_file: invalid_annotation_target
import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/home/domain/entities/streak_day.dart';
import 'package:flution_ai/features/home/domain/entities/weekly_streak.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'weekly_streak_model.freezed.dart';
part 'weekly_streak_model.g.dart';

WeeklyStreak weeklyStreakFromResponse(Object? body) =>
    WeeklyStreakModel.fromJson(responseResult(body)).toEntity();

@Freezed(toJson: false)
abstract class StreakDayModel with _$StreakDayModel {
  const StreakDayModel._();

  const factory StreakDayModel({
    @Default('') String day,
    @Default(0) num date,
    @Default(StreakStatus.upcoming)
    @JsonKey(unknownEnumValue: StreakStatus.upcoming)
    StreakStatus status,
  }) = _StreakDayModel;

  factory StreakDayModel.fromJson(Map<String, dynamic> json) =>
      _$StreakDayModelFromJson(json);

  StreakDay toEntity() =>
      StreakDay(day: day, date: date.toInt(), status: status);
}

@Freezed(toJson: false)
abstract class WeeklyStreakModel with _$WeeklyStreakModel {
  const WeeklyStreakModel._();

  const factory WeeklyStreakModel({
    @Default(0) num currentStreak,
    @Default([]) List<StreakDayModel> days,
  }) = _WeeklyStreakModel;

  factory WeeklyStreakModel.fromJson(Map<String, dynamic> json) =>
      _$WeeklyStreakModelFromJson(json);

  WeeklyStreak toEntity() => WeeklyStreak(
    currentStreak: currentStreak.toInt(),
    days: [for (final day in days) day.toEntity()],
  );
}
