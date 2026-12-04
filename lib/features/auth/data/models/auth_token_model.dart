/// Token trả về trong `result` của API đăng nhập
class AuthTokenModel {
  final String accessToken;
  final String? refreshToken;

  const AuthTokenModel({required this.accessToken, this.refreshToken});

  /// Ném [FormatException] nếu response không có access token
  factory AuthTokenModel.fromResponse(Object? body) {
    final result = body is Map ? body['result'] : null;
    final accessToken = result is Map ? result['access_token'] : null;
    if (accessToken is! String || accessToken.isEmpty) {
      throw const FormatException('Login response has no access token');
    }
    final refreshToken = (result as Map)['refresh_token'];
    return AuthTokenModel(
      accessToken: accessToken,
      refreshToken: refreshToken is String ? refreshToken : null,
    );
  }
}
