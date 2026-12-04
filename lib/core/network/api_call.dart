import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/utils/logger.dart';

extension DioExceptionFailure on DioException {
  /// [ApiFailure] đã được `ErrorInterceptor` gắn vào exception
  ApiFailure get failure {
    final value = error;
    if (value is ApiFailure) return value;
    return ApiFailure.other(message ?? 'Something went wrong');
  }
}

/// Bọc một lời gọi API ở repository
///
/// ```dart
/// final result = await guardApiCall(() => dio.get('client/...'));
/// ```
Future<Either<ApiFailure, T>> guardApiCall<T>(Future<T> Function() call) async {
  try {
    return right(await call());
  } on DioException catch (e) {
    return left(e.failure);
  } catch (e, stackTrace) {
    logger.e('API call failed', error: e, stackTrace: stackTrace);
    return left(const ApiFailure.other('Something went wrong'));
  }
}
