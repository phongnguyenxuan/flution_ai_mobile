import 'dart:async';

import 'package:flution_ai/core/di/injection.dart';
import 'package:flution_ai/features/auth/presentation/bloc/login_cubit.dart';
import 'package:flution_ai/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static const String loginPath = '/login';

  static GoRouter createRouter() {
    return GoRouter(
      debugLogDiagnostics: true,
      initialLocation: loginPath,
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
      ],
      errorBuilder:
          (context, state) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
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
