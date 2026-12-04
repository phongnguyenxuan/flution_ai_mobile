import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';

enum SocialLoginResult { success, cancelled }

abstract interface class AuthRepository {
  /// Đăng nhập bằng email và lưu token vào secure storage
  Future<Either<ApiFailure, Unit>> login({
    required String email,
    required String password,
  });

  /// Đăng nhập Google qua trình duyệt (giống web) rồi lưu token
  Future<Either<ApiFailure, SocialLoginResult>> loginWithGoogle();

  /// Xoá token trên máy. Web cũng không gọi API khi đăng xuất.
  Future<void> logout();
}
