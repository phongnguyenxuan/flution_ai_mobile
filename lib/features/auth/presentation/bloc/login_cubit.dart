import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:flution_ai/features/auth/domain/usecases/login_use_case.dart';
import 'package:flution_ai/features/auth/domain/usecases/login_with_google_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'login_cubit.freezed.dart';
part 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _login;
  final LoginWithGoogleUseCase _loginWithGoogle;

  LoginCubit(this._login, this._loginWithGoogle) : super(const LoginState());

  Future<void> submit({required String email, required String password}) async {
    if (state.isSubmitting) return;
    const method = LoginMethod.email;
    emit(const LoginState(status: LoginStatus.submitting, method: method));

    final result = await _login(email: email.trim(), password: password);
    if (isClosed) return;

    emit(
      result.fold(
        (failure) => LoginState(
          status: LoginStatus.failure,
          method: method,
          failure: failure,
        ),
        (_) => const LoginState(status: LoginStatus.success, method: method),
      ),
    );
  }

  Future<void> submitGoogle() async {
    if (state.isSubmitting) return;
    const method = LoginMethod.google;
    emit(const LoginState(status: LoginStatus.submitting, method: method));

    final result = await _loginWithGoogle();
    if (isClosed) return;

    emit(
      result.fold(
        (failure) => LoginState(
          status: LoginStatus.failure,
          method: method,
          failure: failure,
        ),
        (outcome) => switch (outcome) {
          SocialLoginResult.success => const LoginState(
            status: LoginStatus.success,
            method: method,
          ),
          SocialLoginResult.cancelled => const LoginState(),
        },
      ),
    );
  }
}
