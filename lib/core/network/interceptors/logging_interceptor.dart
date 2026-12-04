import 'package:dio/dio.dart';
import 'package:flution_ai/core/utils/logger.dart';

/// Log request / response, che các field nhạy cảm
class LoggingInterceptor extends Interceptor {
  static const String _startedAtKey = 'logging_started_at';
  static const String _mask = '***';
  static const Set<String> _sensitiveKeys = {
    'password',
    'client_secret',
    'access_token',
    'refresh_token',
    'token',
    'code',
    'authorization',
  };

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startedAtKey] = DateTime.now();
    logger.d({
      'request': '${options.method} ${_safeUri(options.uri)}',
      if (options.data != null) 'body': _redact(options.data),
    });
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final options = response.requestOptions;
    logger.d({
      'response':
          '${response.statusCode} ${options.method} ${_safeUri(options.uri)}'
          '${_elapsed(options)}',
      'body': _redact(response.data),
    });
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    logger.w({
      'error':
          '${err.response?.statusCode ?? err.type.name} ${options.method} '
          '${_safeUri(options.uri)}${_elapsed(options)}',
      if (err.response?.data != null) 'body': _redact(err.response?.data),
    });
    handler.next(err);
  }

  String _elapsed(RequestOptions options) {
    final startedAt = options.extra[_startedAtKey];
    if (startedAt is! DateTime) return '';
    return ' (${DateTime.now().difference(startedAt).inMilliseconds}ms)';
  }

  Uri _safeUri(Uri uri) {
    if (!uri.queryParameters.keys.any(_isSensitive)) return uri;
    return uri.replace(
      queryParameters: {
        for (final entry in uri.queryParametersAll.entries)
          entry.key: _isSensitive(entry.key) ? _mask : entry.value,
      },
    );
  }

  Object? _redact(Object? data) {
    if (data is Map) {
      return {
        for (final entry in data.entries)
          '${entry.key}':
              _isSensitive('${entry.key}') ? _mask : _redact(entry.value),
      };
    }
    if (data is List<int>) return '<${data.length} bytes>';
    if (data is List) return data.map(_redact).toList();
    if (data is FormData) return '<form data>';
    return data;
  }

  bool _isSensitive(String key) => _sensitiveKeys.contains(key.toLowerCase());
}
