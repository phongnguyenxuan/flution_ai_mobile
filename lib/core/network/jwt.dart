import 'dart:convert';

/// Đọc claim `exp` của JWT. Token không đọc được thì xem như đã hết hạn
/// (giống web).
bool isTokenExpired(String token, {DateTime? now}) {
  try {
    final payload = jsonDecode(
      utf8.decode(base64Url.decode(base64Url.normalize(token.split('.')[1]))),
    );
    final exp = (payload as Map)['exp'] as num;
    final expiresAt = DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000);
    return expiresAt.isBefore(now ?? DateTime.now());
  } catch (_) {
    return true;
  }
}
