// ignore_for_file: invalid_annotation_target
import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/home/domain/entities/home_profile.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_profile_model.freezed.dart';
part 'home_profile_model.g.dart';

HomeProfile profileFromResponse(Object? body) =>
    HomeProfileModel.fromJson(responseResult(body)).toEntity();

@Freezed(toJson: false)
abstract class HomeProfileModel with _$HomeProfileModel {
  const HomeProfileModel._();

  const factory HomeProfileModel({
    @JsonKey(name: 'first_name') Object? firstName,
    Object? displayName,

    /// API trả số thập phân dạng chuỗi
    @JsonKey(name: 'target_band_score') Object? targetBandScore,
  }) = _HomeProfileModel;

  factory HomeProfileModel.fromJson(Map<String, dynamic> json) =>
      _$HomeProfileModelFromJson(json);

  HomeProfile toEntity() =>
      HomeProfile(name: _name, targetBand: double.tryParse('$targetBandScore'));

  /// Tên đầu tiên không rỗng; là email thì bỏ luôn
  String? get _name {
    for (final value in [firstName, displayName]) {
      if (value is String && value.trim().isNotEmpty) {
        return value.contains('@') ? null : value.trim();
      }
    }
    return null;
  }
}
