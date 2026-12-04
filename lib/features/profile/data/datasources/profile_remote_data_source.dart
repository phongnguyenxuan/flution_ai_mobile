import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flution_ai/core/network/api_endpoints.dart';
import 'package:flution_ai/features/profile/data/models/profile_models.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';
import 'package:injectable/injectable.dart';

/// Các API mà `/profile` bên web đang gọi
@lazySingleton
class ProfileRemoteDataSource {
  /// Mỗi nguồn lấy 3 mục, giống web
  static const int _pageSize = 3;

  final Dio _dio;

  ProfileRemoteDataSource(this._dio);

  Future<ProfileInfo> profile() =>
      _get(ApiEndpoints.profile, profileInfoFromResponse);

  Future<int> streakDays() =>
      _get(ApiEndpoints.homeWeeklyStreak, streakDaysFromResponse);

  Future<String> tier() => _get(ApiEndpoints.subscription, tierFromResponse);

  Future<ReferralSummary> referrals() =>
      _get(ApiEndpoints.referrals, referralsFromResponse);

  Future<SpeakingHistory> speakingHistory() => _get(
    ApiEndpoints.speakingSessions,
    speakingHistoryFromResponse,
    query: {
      'page': 1,
      'limit': _pageSize,
      'order': jsonEncode({'created_at': 'DESC'}),
      'filter': '{}',
    },
  );

  Future<List<PastSession>> writingSessions() => _get(
    ApiEndpoints.writingSessions,
    writingSessionsFromResponse,
    query: {
      'limit': _pageSize,
      'order': jsonEncode({'created_at': 'DESC'}),
    },
  );

  Future<List<PastSession>> drillAttempts() => _get(
    ApiEndpoints.recentAttempts,
    drillAttemptsFromResponse,
    query: {'page': 1, 'pageSize': _pageSize},
  );

  Future<List<PastSession>> mockTests() => _get(
    ApiEndpoints.completedMockTests,
    mockTestsFromResponse,
    query: {'page': 1, 'pageSize': _pageSize},
  );

  Future<T> _get<T>(
    String path,
    T Function(Object? body) parse, {
    Map<String, dynamic>? query,
  }) async {
    final response = await _dio.get<dynamic>(path, queryParameters: query);
    return parse(response.data);
  }
}
