part of 'login_cubit.dart';

enum LoginStatus { initial, submitting, success, failure }

enum LoginMethod { email, google }

@freezed
abstract class LoginState with _$LoginState {
  const LoginState._();

  const factory LoginState({
    @Default(LoginStatus.initial) LoginStatus status,

    /// Cách đăng nhập đang chạy hoặc vừa chạy xong
    LoginMethod? method,

    /// Chỉ có khi [status] là [LoginStatus.failure]
    ApiFailure? failure,
  }) = _LoginState;

  bool get isSubmitting => status == LoginStatus.submitting;
}
