// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_pick_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TodayActionModel _$TodayActionModelFromJson(Map<String, dynamic> json) =>
    _TodayActionModel(
      mode: json['mode'] as String? ?? '',
      tab: json['tab'] as String? ?? '',
      prompt: json['prompt'] as String? ?? '',
      verb: json['verb'] as String? ?? '',
      noScore: json['no_score'],
    );

_TodayPickModel _$TodayPickModelFromJson(Map<String, dynamic> json) =>
    _TodayPickModel(
      state: json['state'],
      actions:
          (json['actions'] as List<dynamic>?)
              ?.map((e) => TodayActionModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      progress: json['progress'],
    );

_BandProgressModel _$BandProgressModelFromJson(Map<String, dynamic> json) =>
    _BandProgressModel(
      current: json['current'] as num?,
      target: json['target'] as num? ?? 0,
      label: json['label'],
      targetLabel: json['targetLabel'],
      examInDays: json['examInDays'] as num?,
    );
