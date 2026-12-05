// ignore_for_file: invalid_annotation_target
import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/home/domain/entities/activity_heatmap.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_heatmap_model.freezed.dart';
part 'activity_heatmap_model.g.dart';

ActivityHeatmap activityFromResponse(Object? body) =>
    ActivityHeatmapModel.fromJson(responseResult(body)).toEntity();

@Freezed(toJson: false)
abstract class ActivityDayModel with _$ActivityDayModel {
  const ActivityDayModel._();

  const factory ActivityDayModel({
    required DateTime date,
    @Default(0) num count,
    @Default({}) Map<String, num> breakdown,
  }) = _ActivityDayModel;

  factory ActivityDayModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityDayModelFromJson(json);
}

@Freezed(toJson: false)
abstract class ActivityHeatmapModel with _$ActivityHeatmapModel {
  const ActivityHeatmapModel._();

  const factory ActivityHeatmapModel({
    @Default([]) List<ActivityDayModel> days,
    @JsonKey(name: 'active_days_total') @Default(0) num activeDaysTotal,
    @JsonKey(name: 'first_activity_date') Object? firstActivityDate,
  }) = _ActivityHeatmapModel;

  factory ActivityHeatmapModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityHeatmapModelFromJson(json);

  ActivityHeatmap toEntity() => ActivityHeatmap(
    days: [
      for (final day in days)
        (
          date: day.date,
          count: day.count.toInt(),
          breakdown: {
            for (final entry in day.breakdown.entries)
              entry.key: entry.value.toInt(),
          },
        ),
    ],
    activeDaysTotal: activeDaysTotal.toInt(),
    hasActivity: firstActivityDate != null,
  );
}
