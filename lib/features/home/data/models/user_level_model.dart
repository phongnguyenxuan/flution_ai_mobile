import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/home/domain/entities/user_level.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_level_model.freezed.dart';
part 'user_level_model.g.dart';

UserLevel levelFromResponse(Object? body) =>
    UserLevelModel.fromJson(responseResult(body)).toEntity();

@Freezed(toJson: false)
abstract class UserLevelModel with _$UserLevelModel {
  const UserLevelModel._();

  const factory UserLevelModel({
    @Default('') String currentLevel,
    @Default('') String levelLabel,
    String? nextLevel,
    @Default(0) num progressPercent,
  }) = _UserLevelModel;

  factory UserLevelModel.fromJson(Map<String, dynamic> json) =>
      _$UserLevelModelFromJson(json);

  UserLevel toEntity() => UserLevel(
    currentLevel: currentLevel,
    levelLabel: levelLabel,
    nextLevel: nextLevel,
    progressPercent: progressPercent.round(),
  );
}
