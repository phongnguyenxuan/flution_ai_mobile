import 'dart:async';

import 'package:injectable/injectable.dart';

/// Thông báo khi phiên đăng nhập bị network layer kết thúc
/// (refresh token bị từ chối, hết hạn hoặc tài khoản bị khoá).
@lazySingleton
class AuthSession {
  final StreamController<void> _expired = StreamController<void>.broadcast();

  /// UI / router lắng nghe stream này để điều hướng về màn đăng nhập
  Stream<void> get onExpired => _expired.stream;

  void notifyExpired() => _expired.add(null);

  @disposeMethod
  Future<void> dispose() => _expired.close();
}
