import 'package:dio/dio.dart';
import 'package:flution_ai/core/error/api_failures.dart';

/// Error code backend trả về khi tài khoản bị khoá (giống web)
const String accountSuspendedCode = 'ACCOUNT_SUSPENDED';

const String _connectionErrorMessage = 'Unable to connect to the server';
const String _unknownErrorMessage = 'Something went wrong';

/// Chuyển [DioException] thành [ApiFailure]
ApiFailure mapDioException(DioException error, {required bool isConnected}) {
  final existing = error.error;
  if (existing is ApiFailure) return existing;

  if (error.type == DioExceptionType.cancel) {
    return const ApiFailure.other('Request cancelled');
  }

  if (error.type == DioExceptionType.badResponse) {
    return _mapResponse(error);
  }

  if (!isConnected) return const ApiFailure.noInternet();

  return switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout => const ApiFailure.poorConnection(),
    DioExceptionType.receiveTimeout => const ApiFailure.serverTimeout(),
    DioExceptionType.connectionError || DioExceptionType.badCertificate =>
      const ApiFailure.serverError(_connectionErrorMessage),
    _ => const ApiFailure.other(_unknownErrorMessage),
  };
}

ApiFailure _mapResponse(DioException error) {
  final status = error.response?.statusCode ?? 0;
  final data = error.response?.data;
  final message = extractErrorMessage(data);

  // 401 của request không gắn token (vd. login sai mật khẩu) thì giữ
  // message của server thay vì báo hết phiên.
  if (status == 401 && error.requestOptions.headers['Authorization'] != null) {
    return const ApiFailure.authenticationFailed();
  }
  if (status == 403 && isAccountSuspended(data)) {
    return const ApiFailure.accountBlocked();
  }
  if (status >= 500) {
    return ApiFailure.serverError(message ?? _unknownErrorMessage);
  }
  return ApiFailure.other(message ?? _unknownErrorMessage);
}

/// Backend trả lỗi dạng `{ error: { message, errors: { field: {...} }, code } }`
String? extractErrorMessage(Object? data) {
  if (data is! Map) return null;

  final error = data['error'];
  if (error is Map) {
    final errors = error['errors'];
    if (errors is Map && errors.isNotEmpty) {
      final first = errors.values.first;
      if (first is Map) {
        final message = _asMessage(first['message'] ?? first['msg']);
        if (message != null) return message;
      }
    }
    final message = _asMessage(error['message']);
    if (message != null) return message;
  }

  return _asMessage(data['message']) ?? _asMessage(data['detail']);
}

bool isAccountSuspended(Object? data) {
  if (data is! Map) return false;
  final error = data['error'];
  return data['code'] == accountSuspendedCode ||
      (error is Map && error['code'] == accountSuspendedCode);
}

String? _asMessage(Object? value) =>
    value is String && value.isNotEmpty ? value : null;
