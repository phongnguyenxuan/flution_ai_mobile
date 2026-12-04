import 'package:dio/dio.dart';
import 'package:flution_ai/core/config/base_config.dart';
import 'package:flution_ai/core/network/auth_session.dart';
import 'package:flution_ai/core/network/interceptors/auth_interceptor.dart';
import 'package:flution_ai/core/network/interceptors/error_interceptor.dart';
import 'package:flution_ai/core/network/interceptors/logging_interceptor.dart';
import 'package:flution_ai/core/network/network_info.dart';
import 'package:flution_ai/local_storage/storage/token_storage.dart';
import 'package:flutter/foundation.dart';

/// Tạo Dio đã cấu hình từ [BaseConfig]
Dio createDio({
  required BaseConfig config,
  required TokenStorage tokenStorage,
  required AuthSession session,
  required NetworkInfo networkInfo,
}) {
  final dio = _createBaseDio(config);
  final refreshDio = _createBaseDio(config);

  // Interceptor chạy theo thứ tự thêm vào, cả khi request lẫn khi lỗi
  dio.interceptors.addAll([
    if (!kReleaseMode) LoggingInterceptor(),
    AuthInterceptor(
      dio: dio,
      refreshDio: refreshDio,
      tokenStorage: tokenStorage,
      session: session,
      networkInfo: networkInfo,
    ),
    ErrorInterceptor(networkInfo),
  ]);
  if (!kReleaseMode) refreshDio.interceptors.add(LoggingInterceptor());

  return dio;
}

Dio _createBaseDio(BaseConfig config) {
  if (config.baseUrl.isEmpty) {
    throw StateError('BASE_URL is missing from the .env file');
  }
  return Dio(
    BaseOptions(
      baseUrl: config.baseUrl,
      contentType: config.contentType,
      connectTimeout: Duration(milliseconds: config.httpConnectTimeout),
      sendTimeout: Duration(milliseconds: config.httpSendTimeout),
      receiveTimeout: Duration(milliseconds: config.httpReceiveTimeout),
    ),
  );
}
