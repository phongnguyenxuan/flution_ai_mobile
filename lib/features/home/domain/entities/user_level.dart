import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_level.freezed.dart';

@freezed
abstract class UserLevel with _$UserLevel {
  const UserLevel._();

  const factory UserLevel({
    required String currentLevel,
    required String levelLabel,
    String? nextLevel,
    @Default(0) int progressPercent,
  }) = _UserLevel;

  /// `null` khi đã ở mức cao nhất
  String? get next =>
      nextLevel == null ||
              nextLevel!.isEmpty ||
              nextLevel == currentLevel ||
              currentLevel == 'C2'
          ? null
          : nextLevel;
}
