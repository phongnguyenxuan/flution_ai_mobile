import 'dart:convert';

import 'package:flution_ai/features/auth/data/models/auth_token_model.dart';
import 'package:flutter_test/flutter_test.dart';

/// Giải mã qua JSON để kiểu dữ liệu giống response thật của Dio
AuthTokenModel parse(Object? result) =>
    AuthTokenModel.fromResponse(jsonDecode(jsonEncode({'result': result})));

void main() {
  test('đọc access token và refresh token', () {
    expect(
      parse({'access_token': 'a', 'refresh_token': 'r'}),
      const AuthTokenModel(accessToken: 'a', refreshToken: 'r'),
    );
  });

  test('refresh token thiếu hoặc sai loại thì là null', () {
    expect(parse({'access_token': 'a'}).refreshToken, isNull);
    expect(
      parse({'access_token': 'a', 'refresh_token': 1}).refreshToken,
      isNull,
    );
  });

  test('không có access token hợp lệ thì ném FormatException', () {
    expect(() => AuthTokenModel.fromResponse(null), throwsFormatException);
    for (final result in [
      null,
      'x',
      <String, Object?>{},
      {'access_token': ''},
      {'access_token': 1},
    ]) {
      expect(() => parse(result), throwsFormatException);
    }
  });
}
