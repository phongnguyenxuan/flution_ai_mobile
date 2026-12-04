import 'package:dio/dio.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/network/api_endpoints.dart';
import 'package:flution_ai/core/network/api_error_mapper.dart';
import 'package:flution_ai/core/network/auth_session.dart';
import 'package:flution_ai/core/network/jwt.dart';
import 'package:flution_ai/core/network/network_info.dart';
import 'package:flution_ai/local_storage/storage/token_storage.dart';

/// Gắn Bearer token và tự refresh khi token hết hạn hoặc gặp 401.
///
/// Các request đồng thời dùng chung một lần refresh.
class AuthInterceptor extends Interceptor {
  static const String _retriedKey = 'auth_retried';
  static const String _authorization = 'Authorization';

  /// Dio chính, dùng để gọi lại request sau khi refresh
  final Dio _dio;

  /// Dio riêng không có [AuthInterceptor], dùng để gọi refresh
  final Dio _refreshDio;
  final TokenStorage _tokenStorage;
  final AuthSession _session;
  final NetworkInfo _networkInfo;

  Future<_RefreshResult>? _refreshing;

  AuthInterceptor({
    required Dio dio,
    required Dio refreshDio,
    required TokenStorage tokenStorage,
    required AuthSession session,
    required NetworkInfo networkInfo,
  }) : _dio = dio,
       _refreshDio = refreshDio,
       _tokenStorage = tokenStorage,
       _session = session,
       _networkInfo = networkInfo;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (_isPublic(options)) return handler.next(options);

    try {
      await _refreshing;
      var token = await _tokenStorage.readAccessToken();
      if (token == null) return handler.next(options);

      // Request gọi lại sau refresh thì gắn token luôn, tránh lặp refresh
      // khi đồng hồ thiết bị bị lệch.
      if (options.extra[_retriedKey] != true && isTokenExpired(token)) {
        final result = await _refresh();
        if (result.accessToken == null) {
          return handler.reject(
            DioException(requestOptions: options, error: result.failure),
            true,
          );
        }
        token = result.accessToken;
      }

      options.headers[_authorization] = 'Bearer $token';
      handler.next(options);
    } catch (e, stackTrace) {
      handler.reject(
        DioException(requestOptions: options, error: e, stackTrace: stackTrace),
        true,
      );
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final status = err.response?.statusCode;
    final sentToken = options.headers[_authorization];

    try {
      if (status == 403 && isAccountSuspended(err.response?.data)) {
        await _endSession();
        return handler.next(err);
      }

      if (status != 401 ||
          sentToken == null ||
          _isPublic(options) ||
          options.extra[_retriedKey] == true) {
        return handler.next(err);
      }

      // Token đã được request khác refresh thì chỉ cần gọi lại
      final currentToken = await _tokenStorage.readAccessToken();
      if (currentToken == null) return handler.next(err);

      if (sentToken == 'Bearer $currentToken') {
        final result = await _refresh();
        if (result.accessToken == null) {
          return handler.next(err.copyWith(error: result.failure));
        }
      }

      options.extra[_retriedKey] = true;
      final data = options.data;
      if (data is FormData) options.data = data.clone();

      handler.resolve(await _dio.fetch<dynamic>(options));
    } on DioException catch (retryError) {
      // Lỗi của lần gọi lại đã đi qua đủ interceptor
      handler.reject(retryError);
    } catch (e, stackTrace) {
      handler.next(err.copyWith(error: e, stackTrace: stackTrace));
    }
  }

  bool _isPublic(RequestOptions options) {
    final path = options.path.replaceFirst(RegExp('^/'), '');
    return ApiEndpoints.public.contains(path);
  }

  Future<_RefreshResult> _refresh() =>
      _refreshing ??= _performRefresh().whenComplete(() => _refreshing = null);

  Future<_RefreshResult> _performRefresh() async {
    final refreshToken = await _tokenStorage.readRefreshToken();

    if (refreshToken == null || isTokenExpired(refreshToken)) {
      return _endSession();
    }

    try {
      final response = await _refreshDio.post<dynamic>(
        ApiEndpoints.refreshToken,
        data: {'grant_type': 'refresh_token', 'refresh_token': refreshToken},
        options: Options(headers: {_authorization: 'Bearer $refreshToken'}),
      );

      final body = response.data;
      final result = body is Map ? body['result'] : null;
      final accessToken = result is Map ? result['access_token'] : null;
      if (accessToken is! String || accessToken.isEmpty) {
        return const _RefreshResult.failed(
          ApiFailure.serverError('Unable to refresh your session'),
        );
      }

      // Đã logout hoặc đăng nhập lại trong lúc chờ thì bỏ kết quả này
      if (await _tokenStorage.readRefreshToken() != refreshToken) {
        return const _RefreshResult.failed(ApiFailure.authenticationFailed());
      }

      final newRefreshToken = (result as Map)['refresh_token'];
      await _tokenStorage.save(
        accessToken: accessToken,
        refreshToken: newRefreshToken is String ? newRefreshToken : null,
      );
      return _RefreshResult.success(accessToken);
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      // Chỉ kết thúc phiên khi server từ chối (4xx). Lỗi mạng và 5xx giữ phiên.
      if (status != null && status >= 400 && status < 500) {
        if (await _tokenStorage.readRefreshToken() == refreshToken) {
          return _endSession();
        }
        return const _RefreshResult.failed(ApiFailure.authenticationFailed());
      }
      return _RefreshResult.failed(
        mapDioException(e, isConnected: await _networkInfo.isConnected),
      );
    }
  }

  Future<_RefreshResult> _endSession() async {
    await _tokenStorage.clear();
    _session.notifyExpired();
    return const _RefreshResult.failed(ApiFailure.authenticationFailed());
  }
}

class _RefreshResult {
  final String? accessToken;
  final ApiFailure? failure;

  const _RefreshResult.success(String this.accessToken) : failure = null;

  const _RefreshResult.failed(ApiFailure this.failure) : accessToken = null;
}
