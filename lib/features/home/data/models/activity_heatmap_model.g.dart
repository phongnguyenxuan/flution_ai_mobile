// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_heatmap_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActivityDayModel _$ActivityDayModelFromJson(Map<String, dynamic> json) =>
    _ActivityDayModel(
      date: DateTime.parse(json['date'] as String),
      count: json['count'] as num? ?? 0,
      breakdown:
          (json['breakdown'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as num),
          ) ??
          const {},
    );

_ActivityHeatmapModel _$ActivityHeatmapModelFromJson(
  Map<String, dynamic> json,
) => _ActivityHeatmapModel(
  days:
      (json['days'] as List<dynamic>?)
          ?.map((e) => ActivityDayModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  activeDaysTotal: json['active_days_total'] as num? ?? 0,
  firstActivityDate: json['first_activity_date'],
);
