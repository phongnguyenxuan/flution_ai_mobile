// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_streak_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StreakDayModel _$StreakDayModelFromJson(Map<String, dynamic> json) =>
    _StreakDayModel(
      day: json['day'] as String? ?? '',
      date: json['date'] as num? ?? 0,
      status:
          $enumDecodeNullable(
            _$StreakStatusEnumMap,
            json['status'],
            unknownValue: StreakStatus.upcoming,
          ) ??
          StreakStatus.upcoming,
    );

const _$StreakStatusEnumMap = {
  StreakStatus.completed: 'completed',
  StreakStatus.missed: 'missed',
  StreakStatus.today: 'today',
  StreakStatus.upcoming: 'upcoming',
};

_WeeklyStreakModel _$WeeklyStreakModelFromJson(Map<String, dynamic> json) =>
    _WeeklyStreakModel(
      currentStreak: json['currentStreak'] as num? ?? 0,
      days:
          (json['days'] as List<dynamic>?)
              ?.map((e) => StreakDayModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
