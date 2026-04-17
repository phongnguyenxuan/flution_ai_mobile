import 'package:flution_ai/apps/routes/app_router.dart';
import 'package:flution_ai/core/config/base_config.dart';
import 'package:flution_ai/design_system/theme/dark_theme.dart';
import 'package:flution_ai/design_system/theme/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Future<void> initialSetup(
  BaseConfig config,
  // FirebaseOptions? firebaseOptions,
) async {
  WidgetsFlutterBinding.ensureInitialized();

  // await DependencyManager.inject(config);

  // await Firebase.initializeApp(options: firebaseOptions);

  // await locator<LocalNotificationService>().initFirebaseMessaging();
  // await locator<RemoteConfigService>().init();

  // if (kDebugMode) {
  //   await Upgrader.clearSavedSettings();
  // } else {
  //   FlutterError.onError = (errorDetails) {
  //     _crashlytics.recordFlutterFatalError(errorDetails);
  //   };
  //   PlatformDispatcher.instance.onError = (error, stack) {
  //     if (!kIsWeb) {
  //       _crashlytics.recordError(error, stack);

  //       return true;
  //     }

  //     return false;
  //   };
  // }

  // _initializeNetworkLayer();

  // if (kDebugMode) configForDebug();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = AppRouter.createRouter();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: AppLightTheme.theme,
      darkTheme: AppDarkTheme.theme,
    );
  }
}
