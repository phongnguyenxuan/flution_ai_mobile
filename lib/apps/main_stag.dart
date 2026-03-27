import 'package:flution_ai/apps/app.dart';
import 'package:flution_ai/core/config/base_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env.stag');
  await initialSetup(StagConfig());
}

class StagConfig extends BaseConfig {
  StagConfig() : super(flavor: AppFlavor.stag);
}
