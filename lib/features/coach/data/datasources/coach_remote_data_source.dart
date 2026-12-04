import 'package:dio/dio.dart';
import 'package:flution_ai/core/network/api_endpoints.dart';
import 'package:flution_ai/features/coach/data/models/coach_models.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

/// Các API mà `/progress` bên web đang gọi
@lazySingleton
class CoachRemoteDataSource {
  final Dio _dio;

  CoachRemoteDataSource(this._dio);

  /// Số tuần web dùng trên màn hẹp
  static const _weeks = 13;

  Future<CoachProfile> coachProfile() =>
      _get(ApiEndpoints.coachProfile, coachProfileFromResponse);

  Future<SkillProgress> skillProgress(CoachSkill skill) => _get(
    ApiEndpoints.progressSkills,
    skillProgressFromResponse,
    query: {'type': skill.name, 'range': 'all'},
  );

  Future<SourceCounts> sourceCounts() =>
      _get(ApiEndpoints.bandEstimate, sourceCountsFromResponse);

  Future<IeltsGoal> goal() => _get(ApiEndpoints.profile, ieltsGoalFromResponse);

  Future<bool> isUsageLow() =>
      _get(ApiEndpoints.subscription, lowUsageFromResponse);

  Future<CoachActivity> activity(DateTime? end) => _get(
    ApiEndpoints.activityHeatmap,
    coachActivityFromResponse,
    query: {
      'weeks': _weeks,
      if (end != null) 'end': DateFormat('yyyy-MM-dd').format(end),
    },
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
