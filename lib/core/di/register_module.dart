import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flution_ai/core/config/base_config.dart';
import 'package:flution_ai/core/network/auth_session.dart';
import 'package:flution_ai/core/network/dio_factory.dart';
import 'package:flution_ai/core/network/network_info.dart';
import 'package:flution_ai/local_storage/storage/token_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

/// Đăng ký các dependency từ package bên ngoài
@module
abstract class RegisterModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @lazySingleton
  Connectivity get connectivity => Connectivity();

  @lazySingleton
  Dio dio(
    BaseConfig config,
    TokenStorage tokenStorage,
    AuthSession session,
    NetworkInfo networkInfo,
  ) => createDio(
    config: config,
    tokenStorage: tokenStorage,
    session: session,
    networkInfo: networkInfo,
  );
}
