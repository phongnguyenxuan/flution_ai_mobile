// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_attempt_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecentAttemptModel _$RecentAttemptModelFromJson(Map<String, dynamic> json) =>
    _RecentAttemptModel(
      question: json['question_text'] as String? ?? '',
      topic: json['topic_name'] as String?,
      part: json['part'],
      band: json['estimated_band'] as num?,
      createdAt: json['created_at'],
    );

_RecentAttemptsModel _$RecentAttemptsModelFromJson(Map<String, dynamic> json) =>
    _RecentAttemptsModel(
      items:
          (_firstThree(json, 'items') as List<dynamic>?)
              ?.map(
                (e) => RecentAttemptModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );
