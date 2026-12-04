import 'package:flution_ai/core/config/base_config.dart';
import 'package:flution_ai/core/di/injection.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final GetIt locator = GetIt.instance;

abstract final class DependencyManager {
  static Future<void> inject(BaseConfig config) async {
    // BaseConfig khác nhau theo flavor nên đăng ký thủ công trước
    locator.registerSingleton<BaseConfig>(config);
    _configureDependencies();
  }
}

@InjectableInit(ignoreUnregisteredTypes: [BaseConfig])
void _configureDependencies() => locator.init();
