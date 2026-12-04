// ignore_for_file: invalid_annotation_target
import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/home/domain/entities/recent_attempt.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'recent_attempt_model.freezed.dart';
part 'recent_attempt_model.g.dart';

List<RecentAttempt> recentAttemptsFromResponse(Object? body) =>
    RecentAttemptsModel.fromJson(responseResult(body)).toEntities();

/// Chỉ đọc 3 mục đầu, mục sau có hỏng cũng không ảnh hưởng
Object? _firstThree(Map<dynamic, dynamic> json, String key) =>
    (json[key] as List?)?.take(3).toList();

@Freezed(toJson: false)
abstract class RecentAttemptModel with _$RecentAttemptModel {
  const RecentAttemptModel._();

  const factory RecentAttemptModel({
    @JsonKey(name: 'question_text') @Default('') String question,
    @JsonKey(name: 'topic_name') String? topic,
    Object? part,
    @JsonKey(name: 'estimated_band') num? band,
    @JsonKey(name: 'created_at') Object? createdAt,
  }) = _RecentAttemptModel;

  factory RecentAttemptModel.fromJson(Map<String, dynamic> json) =>
      _$RecentAttemptModelFromJson(json);

  RecentAttempt toEntity() => RecentAttempt(
    question: question,
    topic: topic,
    part: int.tryParse('$part'),
    band: band?.toDouble(),
    createdAt: DateTime.tryParse('$createdAt'),
  );
}

@Freezed(toJson: false)
abstract class RecentAttemptsModel with _$RecentAttemptsModel {
  const RecentAttemptsModel._();

  const factory RecentAttemptsModel({
    @JsonKey(readValue: _firstThree)
    @Default([])
    List<RecentAttemptModel> items,
  }) = _RecentAttemptsModel;

  factory RecentAttemptsModel.fromJson(Map<String, dynamic> json) =>
      _$RecentAttemptsModelFromJson(json);

  List<RecentAttempt> toEntities() => [
    for (final item in items) item.toEntity(),
  ];
}
