import 'package:flution_ai/apps/routes/app_router.dart';
import 'package:flution_ai/core/config/base_config.dart';
import 'package:flution_ai/core/di/injection.dart';
import 'package:flution_ai/design_system/theme/dark_theme.dart';
import 'package:flution_ai/design_system/theme/light_theme.dart';
import 'package:flution_ai/design_system/theme/theme_provider.dart';
import 'package:flution_ai/local_storage/storage/theme_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> initialSetup(
  BaseConfig config,
  // FirebaseOptions? firebaseOptions,
) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Đăng ký cả network layer (Dio, interceptors, token storage)
  await DependencyManager.inject(config);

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

  // if (kDebugMode) configForDebug();

  final themeStorage = ThemeStorage(await SharedPreferences.getInstance());

  runApp(
    BlocProvider(create: (_) => ThemeCubit(themeStorage), child: const MyApp()),
  );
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
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder:
          (context, themeMode) => MaterialApp.router(
            debugShowCheckedModeBanner: false,
            theme: AppLightTheme.theme,
            darkTheme: AppDarkTheme.theme,
            themeMode: themeMode,
            routerConfig: _router,
          ),
    );
  }
}
