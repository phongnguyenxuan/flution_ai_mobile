// ignore_for_file: invalid_annotation_target
import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/home/domain/entities/band_progress.dart';
import 'package:flution_ai/features/home/domain/entities/today_action.dart';
import 'package:flution_ai/features/home/domain/entities/today_pick.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'today_pick_model.freezed.dart';
part 'today_pick_model.g.dart';

/// Câu đầu của đề, giống `heroHeadline` bên web
String heroHeadline(String prompt) {
  final text = prompt.trim();
  final match = RegExp(r'[.?!](?=\s|$)').firstMatch(text);
  return match == null ? text : text.substring(0, match.end);
}

TodayPick todayFromResponse(Object? body) =>
    TodayPickModel.fromJson(responseResult(body)).toEntity();

@Freezed(toJson: false)
abstract class TodayActionModel with _$TodayActionModel {
  const TodayActionModel._();

  const factory TodayActionModel({
    @Default('') String mode,
    @Default('') String tab,
    @Default('') String prompt,
    @Default('') String verb,
    @JsonKey(name: 'no_score') Object? noScore,
  }) = _TodayActionModel;

  factory TodayActionModel.fromJson(Map<String, dynamic> json) =>
      _$TodayActionModelFromJson(json);

  TodayAction toEntity() => TodayAction(
    mode: mode,
    tab: tab,
    prompt: heroHeadline(prompt),
    verb: verb,
    noScore: noScore == true,
  );
}

@Freezed(toJson: false)
abstract class TodayPickModel with _$TodayPickModel {
  const TodayPickModel._();

  const factory TodayPickModel({
    Object? state,
    @Default([]) List<TodayActionModel> actions,

    /// Có nhiều loại, chỉ đọc loại `band` nên giữ nguyên JSON
    Object? progress,
  }) = _TodayPickModel;

  factory TodayPickModel.fromJson(Map<String, dynamic> json) =>
      _$TodayPickModelFromJson(json);

  TodayPick toEntity() => TodayPick(
    isDone: state == 'done',
    action: actions.elementAtOrNull(0)?.toEntity(),
    switchAction: actions.elementAtOrNull(1)?.toEntity(),
    band: _band,
  );

  BandProgress? get _band {
    final json = progress;
    if (json is! Map || json['kind'] != 'band') return null;
    return BandProgressModel.fromJson(json.cast<String, dynamic>()).toEntity();
  }
}

@Freezed(toJson: false)
abstract class BandProgressModel with _$BandProgressModel {
  const BandProgressModel._();

  const factory BandProgressModel({
    num? current,
    @Default(0) num target,
    Object? label,
    Object? targetLabel,
    num? examInDays,
  }) = _BandProgressModel;

  factory BandProgressModel.fromJson(Map<String, dynamic> json) =>
      _$BandProgressModelFromJson(json);

  BandProgress toEntity() => BandProgress(
    current: current?.toDouble(),
    target: target.toDouble(),
    label: label?.toString() ?? '',
    targetLabel: targetLabel?.toString() ?? '',
    examInDays: examInDays?.toInt(),
  );
}
