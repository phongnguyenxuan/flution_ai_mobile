import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/home/data/models/response_result.dart';

// API trả số thập phân khi là chuỗi, khi là số
double? _double(Object? value) => double.tryParse('$value');

int _int(Object? value) => _double(value)?.round() ?? 0;

DateTime? _date(Object? value) => DateTime.tryParse('${value ?? ''}');

Map<Object?, Object?> _map(Object? value) => value is Map ? value : const {};

List<Object?> _list(Object? value) => value is List ? value : const [];

CoachProfile coachProfileFromResponse(Object? body) {
  final json = responseResult(body);
  final trajectory = <BandPoint>[];
  for (final point in _list(json['trajectory']).map(_map)) {
    final date = _date(point['date']);
    final band = _double(point['band']);
    if (date != null && band != null) {
      trajectory.add((date: date, band: band));
    }
  }

  return CoachProfile(
    overallBand: _double(json['overall_band']),
    targetBand: _double(json['target_band']),
    daysToExam: _double(json['days_to_exam'])?.round(),
    scoredCount: _int(_map(json['calibration'])['scored_count']),
    trajectory: trajectory,
    retryImprovedCount: _int(_map(json['mock_record'])['retry_improved_count']),
    currentStreak: _int(json['current_streak']),
    longestStreak: _int(json['longest_streak']),
  );
}

SkillProgress skillProgressFromResponse(Object? body) {
  final json = responseResult(body);

  Map<String, double> scores(Object? value) => {
    for (final entry in _map(value).entries)
      if (entry.key != 'date' && entry.value is num)
        '${entry.key}': (entry.value! as num).toDouble(),
  };

  final history = <BandPoint>[];
  for (final point in _list(json['history']).map(_map)) {
    final date = _date(point['date']);
    final values = scores(point).values;
    if (date == null || values.isEmpty) continue;
    history.add((
      date: date,
      band: values.reduce((a, b) => a + b) / values.length,
    ));
  }
  return SkillProgress(current: scores(json['current']), history: history);
}

SourceCounts sourceCountsFromResponse(Object? body) {
  final json = _map(responseResult(body)['source_counts']);
  return SourceCounts(
    freeSpeaking: _int(json['free_speaking']),
    ieltsPractice: _int(json['ielts_practice']),
    ieltsWriting: _int(json['ielts_writing']),
    mockTest: _int(json['mock_test']),
  );
}

IeltsGoal ieltsGoalFromResponse(Object? body) {
  final json = responseResult(body);
  bool filled(Object? value) => value != null && '$value'.isNotEmpty;

  return IeltsGoal(
    targetBand: _double(json['target_band_score']),
    isSet: [
      json['target_band_score'],
      json['exam_date'],
      json['weakest_area'],
    ].any(filled),
  );
}

/// Còn từ 30% lượt dùng trở xuống, giống `useUsageNudgeState` bên web
bool lowUsageFromResponse(Object? body) {
  final usage = _map(responseResult(body)['usage']);
  if (usage.isEmpty || usage['unlimited'] == true) return false;
  return usage['depleted'] == true ||
      100 - (_double(usage['usagePercent']) ?? 0) <= 30;
}

CoachActivity coachActivityFromResponse(Object? body) {
  final json = responseResult(body);
  final days = <HeatDay>[];
  for (final day in _list(json['days']).map(_map)) {
    final date = _date(day['date']);
    if (date == null) continue;
    days.add((
      date: date,
      count: _int(day['count']),
      breakdown: {
        for (final entry in _map(day['breakdown']).entries)
          '${entry.key}': _int(entry.value),
      },
    ));
  }

  return CoachActivity(
    days: days,
    from: _date(json['from']),
    to: _date(json['to']),
    firstActivityDate: _date(json['first_activity_date']),
    activeDaysTotal: _int(json['active_days_total']),
  );
}
