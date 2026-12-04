part of 'login_cubit.dart';

enum LoginStatus { initial, submitting, success, failure }

enum LoginMethod { email, google }

class LoginState extends Equatable {
  final LoginStatus status;

  /// Cách đăng nhập đang chạy hoặc vừa chạy xong
  final LoginMethod? method;

  /// Chỉ có khi [status] là [LoginStatus.failure]
  final ApiFailure? failure;

  const LoginState({
    this.status = LoginStatus.initial,
    this.method,
    this.failure,
  });

  bool get isSubmitting => status == LoginStatus.submitting;

  @override
  List<Object?> get props => [status, method, failure];
}
