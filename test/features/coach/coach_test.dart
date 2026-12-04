import 'dart:convert';

import 'package:flution_ai/features/coach/data/models/coach_models.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flutter_test/flutter_test.dart';

/// Giải mã qua JSON để kiểu dữ liệu giống response thật của Dio
Object? body(Map<String, Object?> result) =>
    jsonDecode(jsonEncode({'result': result}));

void main() {
  test('thiếu result thì ném FormatException', () {
    for (final parse in <Object? Function(Object?)>[
      coachProfileFromResponse,
      skillProgressFromResponse,
      sourceCountsFromResponse,
      ieltsGoalFromResponse,
      lowUsageFromResponse,
      coachActivityFromResponse,
    ]) {
      expect(() => parse(null), throwsFormatException);
    }
  });

  test('coach profile', () {
    final coach = coachProfileFromResponse(
      body({
        'overall_band': 6,
        'target_band': '7.0',
        'days_to_exam': null,
        'calibration': {'scored_count': 6},
        'trajectory': [
          {'date': '2026-11-01', 'band': 5.5},
          {'date': 'x', 'band': 6},
        ],
      }),
    );
    expect(coach.overallBand, 6);
    expect(coach.targetBand, 7);
    expect(coach.daysToExam, isNull);
    expect(coach.isConfident, isTrue);
    expect(coach.trajectory, hasLength(1));
  });

  test('band kỹ năng, điểm cuối và tiêu chí yếu nhất', () {
    final speaking = skillProgressFromResponse(
      body({
        'current': {'fluency': 6.5, 'grammar': 5.5, 'vocabulary': null},
        'history': [
          {'date': '2026-11-01', 'fluency': 5, 'grammar': 4},
          {'date': '2026-11-08', 'fluency': null},
          {'date': '2026-11-09', 'fluency': 6, 'grammar': 5},
        ],
      }),
    );
    expect(speaking.band, 6);
    expect(speaking.history.map((p) => p.band), [4.5, 5.5]);
    expect(speaking.climb.map((p) => p.band), [4.5, 6]);

    const writing = SkillProgress(current: {'grammar': 5.5});
    expect(findWeakestSkill(speaking, writing)?.skill, CoachSkill.speaking);
    expect(findWeakestSkill(null, null), isNull);
  });

  test('pill chỉ hiện khi sắp hết lượt', () {
    bool low(Map<String, Object?> usage) =>
        lowUsageFromResponse(body({'usage': usage}));
    expect(low({'usagePercent': 69}), isFalse);
    expect(low({'usagePercent': 70}), isTrue);
    expect(low({'depleted': true}), isTrue);
    expect(low({'unlimited': true, 'depleted': true}), isFalse);
    expect(low({}), isFalse);
  });

  test('còn khung cũ hơn để lùi', () {
    CoachActivity activity(String first) => coachActivityFromResponse(
      body({'from': '2026-09-06', 'first_activity_date': first}),
    );
    expect(activity('2026-01-01').hasOlder, isTrue);
    expect(activity('2026-10-01').hasOlder, isFalse);
  });
}
