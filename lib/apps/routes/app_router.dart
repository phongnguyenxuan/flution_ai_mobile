import 'dart:async';

import 'package:flution_ai/core/di/injection.dart';
import 'package:flution_ai/core/network/auth_session.dart';
import 'package:flution_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:flution_ai/features/auth/presentation/bloc/login_cubit.dart';
import 'package:flution_ai/features/auth/presentation/pages/login_page.dart';
import 'package:flution_ai/features/coach/presentation/bloc/coach_cubit.dart';
import 'package:flution_ai/features/coach/presentation/pages/coach_page.dart';
import 'package:flution_ai/features/coach/presentation/widgets/habit_card.dart';
import 'package:flution_ai/features/home/presentation/bloc/home_cubit.dart';
import 'package:flution_ai/features/home/presentation/pages/home_page.dart';
import 'package:flution_ai/features/home/presentation/pages/main_shell.dart';
import 'package:flution_ai/features/ielts/presentation/bloc/ielts_cubit.dart';
import 'package:flution_ai/features/ielts/presentation/pages/ielts_page.dart';
import 'package:flution_ai/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:flution_ai/features/profile/presentation/pages/profile_page.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_chat_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/pages/voice_chat_page.dart';
import 'package:flution_ai/features/voice_chat/presentation/pages/voice_session_page.dart';
import 'package:flution_ai/local_storage/storage/token_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static const String loginPath = '/login';
  static const String homePath = '/home';
  static const String ieltsPath = '/ielts';
  static const String voiceChatPath = '/voice-chat';
  static const String voiceSessionPath = '/voice-chat/session';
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
        // Ngoài shell để cuộc nói chuyện chiếm cả màn hình
        GoRoute(
          path: voiceSessionPath,
          pageBuilder:
              (context, state) => _buildPageWithTransition(
                key: state.pageKey,
                child: BlocProvider(
                  create:
                      (_) => locator<VoiceSessionCubit>(
                        param1: state.uri.queryParameters['id'],
                        param2: int.tryParse(
                          state.uri.queryParameters['topic'] ?? '',
                        ),
                      )..connect(),
                  child: Builder(
                    builder:
                        (context) => VoiceSessionPage(
                          // TODO: mở màn nhận xét khi có
                          onCompleted: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Session ended. See your feedback on the web.',
                                ),
                              ),
                            );
                            context.pop();
                          },
                        ),
                  ),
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
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: ieltsPath,
                  builder:
                      (context, _) => BlocProvider(
                        create: (_) => locator<IeltsCubit>()..load(),
                        child: const IeltsPage(),
                      ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: voiceChatPath,
                  builder:
                      (context, _) => BlocProvider(
                        create: (_) => locator<VoiceChatCubit>()..load(),
                        child: Builder(
                          builder:
                              (context) => VoiceChatPage(
                                onStartSession: ({sessionId, topicId}) async {
                                  final cubit = context.read<VoiceChatCubit>();
                                  await context.push(
                                    Uri(
                                      path: voiceSessionPath,
                                      queryParameters: {
                                        if (sessionId != null) 'id': sessionId,
                                        if (topicId != null)
                                          'topic': '$topicId',
                                      },
                                    ).toString(),
                                  );
                                  // Cuộc dở và số cuộc đã đổi
                                  if (!cubit.isClosed) await cubit.load();
                                },
                              ),
                        ),
                      ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: coachPath,
                  builder:
                      (context, _) => BlocProvider(
                        create: (_) => locator<CoachCubit>()..load(),
                        // Màn luyện tập riêng chưa có, tạm mở tab tương ứng
                        child: CoachPage(
                          onPractice: (_) => context.go(ieltsPath),
                          onSource:
                              (source) => context.go(
                                source == PracticeSource.freeSpeaking
                                    ? voiceChatPath
                                    : ieltsPath,
                              ),
                          onOpenProfile: () => context.go(profilePath),
                        ),
                      ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: profilePath,
                  builder:
                      (context, _) => BlocProvider(
                        create: (_) => locator<ProfileCubit>()..load(),
                        child: ProfilePage(
                          onLogout: () async {
                            await locator<AuthRepository>().logout();
                            if (context.mounted) context.go(loginPath);
                          },
                        ),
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
