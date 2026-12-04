import 'dart:async';

import 'package:flution_ai/core/di/injection.dart';
import 'package:flution_ai/core/network/auth_session.dart';
import 'package:flution_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:flution_ai/features/auth/presentation/bloc/login_cubit.dart';
import 'package:flution_ai/features/auth/presentation/pages/login_page.dart';
import 'package:flution_ai/features/home/presentation/bloc/home_cubit.dart';
import 'package:flution_ai/features/home/presentation/pages/home_page.dart';
import 'package:flution_ai/features/home/presentation/pages/main_shell.dart';
import 'package:flution_ai/features/home/presentation/pages/placeholder_page.dart';
import 'package:flution_ai/local_storage/storage/token_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static const String loginPath = '/login';
  static const String homePath = '/home';
  static const String ieltsPath = '/ielts';
  static const String voiceChatPath = '/voice-chat';
  static const String coachPath = '/coach';
  static const String profilePath = '/profile';

  static GoRouter createRouter() {
    return GoRouter(
      debugLogDiagnostics: true,
      initialLocation: loginPath,
      // Chạy lại `redirect` khi network layer kết thúc phiên
      refreshListenable: GoRouterRefreshStream(
        locator<AuthSession>().onExpired,
      ),
      redirect: (context, state) async {
        final loggedIn = await locator<TokenStorage>().hasSession();
        final atLogin = state.matchedLocation == loginPath;
        if (!loggedIn) return atLogin ? null : loginPath;
        return atLogin ? homePath : null;
      },
      routes: [
        GoRoute(
          path: loginPath,
          pageBuilder:
              (context, state) => _buildPageWithTransition(
                key: state.pageKey,
                child: BlocProvider(
                  create: (_) => locator<LoginCubit>(),
                  child: const LoginPage(),
                ),
              ),
        ),
        // Mỗi tab giữ navigation stack riêng
        StatefulShellRoute.indexedStack(
          pageBuilder:
              (context, state, navigationShell) => _buildPageWithTransition(
                key: state.pageKey,
                child: MainShell(navigationShell: navigationShell),
              ),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: homePath,
                  pageBuilder:
                      (context, state) => _buildPageWithTransition(
                        key: state.pageKey,
                        child: BlocProvider(
                          create: (_) => locator<HomeCubit>()..load(),
                          child: Builder(
                            builder:
                                (context) => HomePage(
                                  onStartMode:
                                      (mode) => context.go(_tabForMode(mode)),
                                ),
                          ),
                        ),
                      ),
                ),
              ],
            ),
            _buildTab(ieltsPath, 'IELTS'),
            _buildTab(voiceChatPath, 'Voice chat'),
            _buildTab(coachPath, 'Your coach'),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: profilePath,
                  builder:
                      (context, _) => PlaceholderPage(
                        title: 'Profile',
                        onLogout: () async {
                          await locator<AuthRepository>().logout();
                          if (context.mounted) context.go(loginPath);
                        },
                      ),
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder:
          (context, state) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
    );
  }

  /// Màn luyện tập riêng chưa có, tạm mở tab tương ứng
  static String _tabForMode(String mode) => switch (mode) {
    'free_speaking' || 'pronunciation' => voiceChatPath,
    _ => ieltsPath,
  };

  static StatefulShellBranch _buildTab(String path, String title) {
    return StatefulShellBranch(
      routes: [
        GoRoute(path: path, builder: (_, _) => PlaceholderPage(title: title)),
      ],
    );
  }

  /// Build page with custom transition animation
  static Page<dynamic> _buildPageWithTransition({
    required LocalKey key,
    required Widget child,
    Duration duration = const Duration(milliseconds: 300),
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      transitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Fade transition
        return FadeTransition(
          opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
          child: child,
        );
      },
    );
  }

  /// Build page with slide transition
  // ignore: unused_element
  static Page<dynamic> _buildPageWithSlideTransition({
    required LocalKey key,
    required Widget child,
    bool fromRight = true,
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final begin =
            fromRight ? const Offset(1.0, 0.0) : const Offset(-1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }

  /// Build page with no transition (instant)
  // ignore: unused_element
  static Page<dynamic> _buildPageWithNoTransition({
    required LocalKey key,
    required Widget child,
  }) {
    return NoTransitionPage(key: key, child: child);
  }
}

/// Helper class to convert a Stream into a Listenable for GoRouter
/// This allows the router to refresh when the auth state changes
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
      (dynamic _) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
