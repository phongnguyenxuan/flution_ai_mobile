import 'package:dio/dio.dart';
import 'package:flution_ai/core/network/api_endpoints.dart';
import 'package:flution_ai/features/home/data/models/home_models.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:injectable/injectable.dart';

/// Các API mà Home bên web đang gọi
@lazySingleton
class HomeRemoteDataSource {
  final Dio _dio;

  HomeRemoteDataSource(this._dio);

  Future<TodayPick> today() => _get(ApiEndpoints.homeToday, todayFromResponse);

  Future<WeeklyStreak> weeklyStreak() =>
      _get(ApiEndpoints.homeWeeklyStreak, weeklyStreakFromResponse);

  Future<HomeProfile> profile() =>
      _get(ApiEndpoints.profile, profileFromResponse);

  Future<UserLevel> level() => _get(ApiEndpoints.homeLevel, levelFromResponse);

  Future<ActivityHeatmap> activity() => _get(
    ApiEndpoints.activityHeatmap,
    activityFromResponse,
    query: {'weeks': 24},
  );

  Future<List<RecentAttempt>> recentAttempts() => _get(
    ApiEndpoints.recentAttempts,
    recentAttemptsFromResponse,
    query: {'page': 1, 'pageSize': 3},
  );

  Future<bool> hasWritingDraft() =>
      _get(ApiEndpoints.writingSessions, hasWritingDraftFromResponse);

  Future<T> _get<T>(
    String path,
    T Function(Object? body) parse, {
    Map<String, dynamic>? query,
  }) async {
    final response = await _dio.get<dynamic>(path, queryParameters: query);
    return parse(response.data);
  }
}
