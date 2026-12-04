import 'package:dio/dio.dart';
import 'package:flution_ai/core/network/api_error_mapper.dart';
import 'package:flution_ai/core/network/network_info.dart';

/// Gắn `ApiFailure` vào [DioException.error]
class ErrorInterceptor extends Interceptor {
  final NetworkInfo _networkInfo;

  ErrorInterceptor(this._networkInfo);

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final failure = mapDioException(
      err,
      isConnected: await _networkInfo.isConnected,
    );
    handler.next(err.copyWith(error: failure));
  }
}
