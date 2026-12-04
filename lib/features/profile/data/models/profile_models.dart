import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/profile/data/models/mother_tongues.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';

String? _text(Object? value) =>
    value is num || (value is String && value.trim().isNotEmpty)
        ? '$value'.trim()
        : null;

int _int(Object? value) => double.tryParse('$value')?.round() ?? 0;

/// Band ngoài khoảng 0–9 (hoặc bằng 0) coi như chưa chấm
double? _band(Object? value) {
  final band = double.tryParse('$value');
  return band != null && band > 0 && band <= 9 ? band : null;
}

DateTime? _date(Object? value) => DateTime.tryParse('$value')?.toLocal();

Iterable<Map<Object?, Object?>> _items(Object? body, String key) {
  final list = responseResult(body)[key];
  if (list is! List) throw FormatException('Missing $key');
  return list.whereType<Map<Object?, Object?>>();
}

PastSessionStatus _status(Object? value) {
  final index = int.tryParse('$value');
  return index != null && index >= 0 && index < PastSessionStatus.values.length
      ? PastSessionStatus.values[index]
      : PastSessionStatus.finished;
}

ProfileInfo profileInfoFromResponse(Object? body) {
  final json = responseResult(body);
  final plan = json['practice_plan'];
  final weakest = _text(json['weakest_area']);

  return ProfileInfo(
    name: [
      _text(json['first_name']),
      _text(json['last_name']),
    ].nonNulls.join(' '),
    email: _text(json['email']) ?? '',
    avatarUrl: _text(json['avatarUrl']),
    motherTongue: motherTongueLabels[json['mother_tongue']],
    targetBand: _band(json['target_band_score']),
    // Chỉ lấy ngày để không lệch múi giờ
    examDate: DateTime.tryParse(
      '${json['exam_date']}'.split('T').first,
    ),
    weakestArea:
        weakest == null
            ? null
            : weakest[0].toUpperCase() + weakest.substring(1),
    plan:
        plan is Map
            ? PracticePlan(
              goal: _text(plan['goal']) ?? '',
              minutesPerDay: _int(plan['minutes_per_day']),
              reminder: _text(plan['reminder_time_local']) ?? '—',
              isActive: plan['is_active'] != false,
            )
            : null,
  );
}

int streakDaysFromResponse(Object? body) =>
    _int(responseResult(body)['currentStreak']);

String tierFromResponse(Object? body) {
  final plan = responseResult(body)['plan'];
  final tier = plan is Map ? '${plan['tier']}'.toLowerCase() : '';
  return tier == 'plus' || tier == 'pro' ? tier : 'free';
}

ReferralSummary referralsFromResponse(Object? body) {
  final json = responseResult(body);
  return ReferralSummary(
    invited: _int(json['invitedCount']),
    activated: _int(json['activatedCount']),
  );
}

SpeakingHistory speakingHistoryFromResponse(Object? body) {
  final pagination = responseResult(body)['pagination'];
  return SpeakingHistory(
    total: pagination is Map ? _int(pagination['total']) : 0,
    recent: [
      for (final session in _items(body, 'data'))
        PastSession(
          kind: PastSessionKind.speaking,
          title: switch (session['topic']) {
            final Map<Object?, Object?> topic =>
              _text(topic['title']) ?? 'Speaking session',
            _ => 'Speaking session',
          },
          emoji: switch (session['topic']) {
            final Map<Object?, Object?> topic => _text(topic['emoji']),
            _ => null,
          },
          date: _date(session['created_at']),
          status: _status(session['status']),
        ),
    ],
  );
}

List<PastSession> writingSessionsFromResponse(Object? body) => [
  for (final session in _items(body, 'data'))
    if (_text(session['public_id']) != null)
      PastSession(
        kind: PastSessionKind.writing,
        title: _text(session['question']) ?? 'Writing practice',
        date: _date(session['created_at']),
        band: _band(session['score']),
        status:
            session['status'] == null
                ? PastSessionStatus.inProgress
                : _status(session['status']),
      ),
];

List<PastSession> drillAttemptsFromResponse(Object? body) => [
  for (final attempt in _items(body, 'items'))
    PastSession(
      kind: PastSessionKind.drill,
      title: _text(attempt['question_text']) ?? 'Speaking drill',
      date: _date(attempt['created_at']),
      band: _band(attempt['estimated_band']),
    ),
];

List<PastSession> mockTestsFromResponse(Object? body) => [
  for (final test in _items(body, 'items'))
    PastSession(
      kind: PastSessionKind.mock,
      title: _text(test['test_set_title']) ?? 'Speaking Mock Test',
      date: _date(test['finished_at']),
      band: _band(test['estimated_band']),
    ),
];
