import 'dart:convert';

import 'package:flution_ai/features/home/data/models/home_models.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flutter_test/flutter_test.dart';

/// Giải mã qua JSON để kiểu dữ liệu giống response thật của Dio
Object? body(Map<String, Object?> result) =>
    jsonDecode(jsonEncode({'result': result}));

void main() {
  test('thiếu result thì ném FormatException', () {
    for (final parse in <Object? Function(Object?)>[
      todayFromResponse,
      weeklyStreakFromResponse,
      profileFromResponse,
      levelFromResponse,
      activityFromResponse,
      recentAttemptsFromResponse,
      hasWritingDraftFromResponse,
    ]) {
      expect(() => parse(null), throwsFormatException);
      expect(() => parse({'result': 1}), throwsFormatException);
    }
  });

  test('today', () {
    final pick = todayFromResponse(
      body({
        'state': 'done',
        'actions': [
          {
            'mode': 'writing_task2',
            'tab': 'writing',
            'prompt': ' Is it good? Discuss. ',
            'verb': 'start_writing',
            'no_score': true,
          },
          <String, Object?>{},
        ],
        'progress': {
          'kind': 'band',
          'current': 6,
          'target': 7.5,
          'label': 6,
          'targetLabel': '7.5',
          'examInDays': 12.0,
        },
      }),
    );
    expect(
      pick,
      const TodayPick(
        isDone: true,
        action: TodayAction(
          mode: 'writing_task2',
          tab: 'writing',
          prompt: 'Is it good?',
          verb: 'start_writing',
          noScore: true,
        ),
        switchAction: TodayAction(mode: '', tab: '', prompt: '', verb: ''),
        band: BandProgress(
          current: 6,
          target: 7.5,
          label: '6',
          targetLabel: '7.5',
          examInDays: 12,
        ),
      ),
    );
  });

  test('today rỗng, no_score và progress sai loại', () {
    expect(todayFromResponse(body({})), const TodayPick());
    expect(todayFromResponse(body({'progress': 'x'})).band, isNull);
    expect(
      todayFromResponse(
        body({
          'progress': {'kind': 'other'},
        }),
      ).band,
      isNull,
    );
    expect(
      todayFromResponse(
        body({
          'progress': {'kind': 'band'},
        }),
      ).band,
      const BandProgress(target: 0),
    );
    final pick = todayFromResponse(
      body({
        'actions': [
          {'no_score': 'true'},
        ],
      }),
    );
    expect(pick.action!.noScore, isFalse);
  });

  test('weekly streak', () {
    expect(weeklyStreakFromResponse(body({})), const WeeklyStreak());
    expect(
      weeklyStreakFromResponse(
        body({
          'currentStreak': 3.0,
          'days': [
            {'day': 'Mon', 'date': 1, 'status': 'completed'},
            {'status': 'unknown'},
            <String, Object?>{},
          ],
        }),
      ),
      const WeeklyStreak(
        currentStreak: 3,
        days: [
          StreakDay(day: 'Mon', date: 1, status: StreakStatus.completed),
          StreakDay(day: '', date: 0, status: StreakStatus.upcoming),
          StreakDay(day: '', date: 0, status: StreakStatus.upcoming),
        ],
      ),
    );
  });

  test('profile', () {
    HomeProfile parse(Map<String, Object?> r) => profileFromResponse(body(r));
    expect(parse({}), const HomeProfile());
    expect(
      parse({'first_name': ' An ', 'target_band_score': '7.5'}),
      const HomeProfile(name: 'An', targetBand: 7.5),
    );
    expect(parse({'first_name': ' ', 'displayName': 'Bo'}).name, 'Bo');
    expect(parse({'first_name': 1, 'displayName': 'Bo'}).name, 'Bo');
    expect(parse({'first_name': 'a@b.c', 'displayName': 'Bo'}).name, isNull);
    expect(parse({'target_band_score': 7}).targetBand, 7);
    expect(parse({'target_band_score': 'x'}).targetBand, isNull);
  });

  test('level', () {
    expect(
      levelFromResponse(body({})),
      const UserLevel(currentLevel: '', levelLabel: ''),
    );
    expect(
      levelFromResponse(
        body({
          'currentLevel': 'B1',
          'levelLabel': 'Intermediate',
          'nextLevel': 'B2',
          'progressPercent': 41.6,
        }),
      ),
      const UserLevel(
        currentLevel: 'B1',
        levelLabel: 'Intermediate',
        nextLevel: 'B2',
        progressPercent: 42,
      ),
    );
  });

  test('activity', () {
    expect(activityFromResponse(body({})), const ActivityHeatmap());
    final activity = activityFromResponse(
      body({
        'days': [
          {
            'date': '2026-01-04',
            'count': 2,
            'breakdown': {'mock_test': 2},
          },
          {'date': '2026-01-05'},
        ],
        'active_days_total': 1,
        'first_activity_date': '2026-01-04',
      }),
    );
    expect(activity.days.map((d) => (d.date, d.count)), [
      (DateTime(2026, 1, 4), 2),
      (DateTime(2026, 1, 5), 0),
    ]);
    expect(activity.days.map((d) => d.breakdown), [
      {'mock_test': 2},
      <String, int>{},
    ]);
    expect(activity.activeDaysTotal, 1);
    expect(activity.hasActivity, isTrue);
  });

  test('recent attempts chỉ đọc 3 mục đầu', () {
    expect(recentAttemptsFromResponse(body({})), isEmpty);
    final attempts = recentAttemptsFromResponse(
      body({
        'items': [
          {
            'question_text': 'Q',
            'topic_name': 'T',
            'part': '2',
            'estimated_band': 6,
            'created_at': '2026-01-04T00:00:00Z',
          },
          {'part': 1, 'created_at': 'x'},
          <String, Object?>{},
          'hỏng',
        ],
      }),
    );
    expect(attempts, [
      RecentAttempt(
        question: 'Q',
        topic: 'T',
        part: 2,
        band: 6,
        createdAt: DateTime.utc(2026, 1, 4),
      ),
      const RecentAttempt(question: '', part: 1),
      const RecentAttempt(question: ''),
    ]);
  });

  test('writing draft', () {
    bool parse(Map<String, Object?> r) => hasWritingDraftFromResponse(body(r));
    expect(parse({}), isFalse);
    expect(
      parse({
        'data': [
          'x',
          {'status': 1},
        ],
      }),
      isFalse,
    );
    expect(
      parse({
        'data': [
          'x',
          {'status': 0},
        ],
      }),
      isTrue,
    );
  });
}
