import 'package:flution_ai/apps/app.dart';
import 'package:flution_ai/core/config/base_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env.dev');
  await initialSetup(DevConfig());
}

class DevConfig extends BaseConfig {
  DevConfig() : super(flavor: AppFlavor.dev);
}
