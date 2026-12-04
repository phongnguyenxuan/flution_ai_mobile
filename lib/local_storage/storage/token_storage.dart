import 'package:flution_ai/core/network/jwt.dart';
import 'package:flution_ai/core/utils/logger.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

/// Lưu access / refresh token trong secure storage (Keychain / Keystore)
@lazySingleton
class TokenStorage {
  static const String _accessTokenKey = 'auth_access_token';
  static const String _refreshTokenKey = 'auth_refresh_token';

  final FlutterSecureStorage _storage;

  TokenStorage(this._storage);

  Future<String?> readAccessToken() => _storage.read(key: _accessTokenKey);

  Future<String?> readRefreshToken() => _storage.read(key: _refreshTokenKey);

  /// Còn phiên đăng nhập khi access hoặc refresh token chưa hết hạn.
  /// Không đọc được storage thì xem như chưa đăng nhập.
  Future<bool> hasSession() async {
    try {
      for (final token in [await readRefreshToken(), await readAccessToken()]) {
        if (token != null && !isTokenExpired(token)) return true;
      }
    } catch (e, stackTrace) {
      logger.e('Cannot read session', error: e, stackTrace: stackTrace);
    }
    return false;
  }

  /// [refreshToken] là null thì giữ nguyên refresh token đang lưu
  Future<void> save({required String accessToken, String? refreshToken}) async {
    await _storage.write(key: _accessTokenKey, value: accessToken);
    if (refreshToken != null) {
      await _storage.write(key: _refreshTokenKey, value: refreshToken);
    }
  }

  Future<void> clear() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
  }
}
