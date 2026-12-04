import 'package:dio/dio.dart';
import 'package:flution_ai/core/network/api_endpoints.dart';
import 'package:flution_ai/features/auth/data/models/auth_token_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSource(this._dio);

  Future<AuthTokenModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post<dynamic>(
      ApiEndpoints.login,
      data: {'email': email, 'password': password},
    );
    return AuthTokenModel.fromResponse(response.data);
  }

  /// URL trang đăng nhập Google do backend tạo
  Future<Uri> googleAuthUrl({
    required String redirectUri,
    required String state,
  }) async {
    final response = await _dio.get<dynamic>(
      ApiEndpoints.googleAuthUrl,
      queryParameters: {'redirect_uri': redirectUri, 'state': state},
    );
    final body = response.data;
    final result = body is Map ? body['result'] : null;
    final authUrl = result is Map ? result['auth_url'] : null;
    final uri = authUrl is String ? Uri.tryParse(authUrl) : null;
    if (uri == null || !uri.isScheme('https')) {
      throw const FormatException('Invalid Google auth URL');
    }
    return uri;
  }

  Future<AuthTokenModel> loginWithGoogle({
    required String code,
    String? state,
  }) async {
    final response = await _dio.post<dynamic>(
      ApiEndpoints.googleLogin,
      data: {'code': code, if (state != null) 'state': state},
    );
    return AuthTokenModel.fromResponse(response.data);
  }
}
