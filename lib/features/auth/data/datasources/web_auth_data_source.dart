import 'package:flutter/services.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:injectable/injectable.dart';

/// Mở trang đăng nhập trong trình duyệt hệ thống và chờ link callback.
///
/// Không dùng WebView nhúng vì Google chặn đăng nhập trong đó.
@lazySingleton
class WebAuthDataSource {
  static const String _canceledCode = 'CANCELED';

  /// Trả về URL callback, hoặc null khi người dùng đóng trình duyệt
  Future<Uri?> authenticate({
    required Uri url,
    required Uri redirectUri,
  }) async {
    try {
      final result = await FlutterWebAuth2.authenticate(
        url: url.toString(),
        callbackUrlScheme: redirectUri.scheme,
        options: FlutterWebAuth2Options(
          httpsHost: redirectUri.host,
          httpsPath: redirectUri.path,
        ),
      );
      return Uri.parse(result);
    } on PlatformException catch (e) {
      if (e.code == _canceledCode) return null;
      rethrow;
    }
  }
}
