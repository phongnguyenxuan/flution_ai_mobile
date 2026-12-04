import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_profile.freezed.dart';

@freezed
abstract class HomeProfile with _$HomeProfile {
  const factory HomeProfile({
    /// Tên dùng để chào, giống `displayNameOrNull` bên web: không dùng email
    String? name,
    double? targetBand,
  }) = _HomeProfile;
}
