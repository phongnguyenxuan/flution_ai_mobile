import 'dart:convert';
import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/config/base_config.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/network/api_call.dart';
import 'package:flution_ai/core/utils/logger.dart';
import 'package:flution_ai/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flution_ai/features/auth/data/datasources/web_auth_data_source.dart';
import 'package:flution_ai/features/auth/data/models/auth_token_model.dart';
import 'package:flution_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:flution_ai/local_storage/storage/token_storage.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  static const ApiFailure _googleFailure = ApiFailure.other(
    'Login failed. Please try again.',
  );

  final AuthRemoteDataSource _remote;
  final WebAuthDataSource _webAuth;
  final TokenStorage _tokenStorage;
  final BaseConfig _config;

  AuthRepositoryImpl(
    this._remote,
    this._webAuth,
    this._tokenStorage,
    this._config,
  );

  @override
  Future<Either<ApiFailure, Unit>> login({
    required String email,
    required String password,
  }) => guardApiCall(() async {
    final token = await _remote.login(email: email, password: password);
    await _saveSession(token);
    return unit;
  });

  @override
  Future<Either<ApiFailure, SocialLoginResult>> loginWithGoogle() async {
    final redirectUri = Uri.tryParse(_config.googleRedirectUri);
    if (redirectUri == null ||
        !redirectUri.isScheme('https') ||
        redirectUri.host.isEmpty) {
      return left(const ApiFailure.other('Google Sign-In is not configured'));
    }

    final authUrl = await guardApiCall(
      () => _remote.googleAuthUrl(
        redirectUri: redirectUri.toString(),
        state: _generateState(),
      ),
    );
    return authUrl.fold(
      (failure) async => left(failure),
      (url) => _signInInBrowser(url, redirectUri),
    );
  }

  @override
  Future<void> logout() => _tokenStorage.clear();

  Future<Either<ApiFailure, SocialLoginResult>> _signInInBrowser(
    Uri authUrl,
    Uri redirectUri,
  ) async {
    final Uri? callback;
    try {
      callback = await _webAuth.authenticate(
        url: authUrl,
        redirectUri: redirectUri,
      );
    } catch (e, stackTrace) {
      logger.e('Google sign-in failed', error: e, stackTrace: stackTrace);
      return left(_googleFailure);
    }
    if (callback == null) return right(SocialLoginResult.cancelled);

    final params = callback.queryParameters;
    if (params['error'] == 'access_denied') {
      return right(SocialLoginResult.cancelled);
    }

    // Chỉ nhận callback đúng với `state` đã gửi cho Google (chống CSRF)
    final expectedState = authUrl.queryParameters['state'];
    final state = params['state'];
    final code = params['code'];
    if (code == null ||
        code.isEmpty ||
        (expectedState != null && state != expectedState)) {
      return left(_googleFailure);
    }

    return guardApiCall(() async {
      await _saveSession(
        await _remote.loginWithGoogle(code: code, state: state),
      );
      return SocialLoginResult.success;
    });
  }

  String _generateState() {
    final random = Random.secure();
    return base64Url.encode(List.generate(24, (_) => random.nextInt(256)));
  }

  Future<void> _saveSession(AuthTokenModel token) async {
    // Xoá trước để không giữ lại refresh token của phiên cũ
    await _tokenStorage.clear();
    await _tokenStorage.save(
      accessToken: token.accessToken,
      refreshToken: token.refreshToken,
    );
  }
}
