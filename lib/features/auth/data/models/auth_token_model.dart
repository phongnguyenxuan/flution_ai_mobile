// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_token_model.freezed.dart';
part 'auth_token_model.g.dart';

/// Giá trị không phải chuỗi thì coi như không có
Object? _stringOrNull(Map<dynamic, dynamic> json, String key) {
  final value = json[key];
  return value is String ? value : null;
}

/// Token trả về trong `result` của API đăng nhập
@Freezed(toJson: false)
abstract class AuthTokenModel with _$AuthTokenModel {
  const factory AuthTokenModel({
    @JsonKey(name: 'access_token', readValue: _stringOrNull)
    @Default('')
    String accessToken,
    @JsonKey(name: 'refresh_token', readValue: _stringOrNull)
    String? refreshToken,
  }) = _AuthTokenModel;

  factory AuthTokenModel.fromJson(Map<String, dynamic> json) =>
      _$AuthTokenModelFromJson(json);

  /// Ném [FormatException] nếu response không có access token
  static AuthTokenModel fromResponse(Object? body) {
    final result = body is Map ? body['result'] : null;
    final token =
        result is Map
            ? AuthTokenModel.fromJson(result.cast<String, dynamic>())
            : null;
    if (token == null || token.accessToken.isEmpty) {
      throw const FormatException('Login response has no access token');
    }
    return token;
  }
}
