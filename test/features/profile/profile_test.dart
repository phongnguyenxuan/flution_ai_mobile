import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/profile/data/models/profile_models.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';
import 'package:flution_ai/features/profile/domain/repositories/profile_repository.dart';
import 'package:flution_ai/features/profile/domain/usecases/load_profile_use_case.dart';
import 'package:flution_ai/features/profile/presentation/widgets/activity_cards.dart';
import 'package:flutter_test/flutter_test.dart';

/// Giải mã qua JSON để kiểu dữ liệu giống response thật của Dio
Object? body(Object? result) => jsonDecode(jsonEncode({'result': result}));

/// Hai nguồn có dữ liệu, các phần còn lại đều lỗi
class _Repository implements ProfileRepository {
  final List<PastSession> writing;
  final List<PastSession> mocks;

  _Repository({this.writing = const [], this.mocks = const []});

  Future<Either<ApiFailure, T>> _fail<T>() async =>
      left(const ApiFailure.serverError('x'));

  @override
  Future<Either<ApiFailure, ProfileInfo>> profile() => _fail();

  @override
  Future<Either<ApiFailure, int>> streakDays() => _fail();

  @override
  Future<Either<ApiFailure, String>> tier() => _fail();

  @override
  Future<Either<ApiFailure, ReferralSummary>> referrals() => _fail();

  @override
  Future<Either<ApiFailure, SpeakingHistory>> speakingHistory() => _fail();

  @override
  Future<Either<ApiFailure, List<PastSession>>> drillAttempts() => _fail();

  @override
  Future<Either<ApiFailure, List<PastSession>>> writingSessions() async =>
      right(writing);

  @override
  Future<Either<ApiFailure, List<PastSession>>> mockTests() async =>
      right(mocks);
}

PastSession session(String title, int day) => PastSession(
  kind: PastSessionKind.writing,
  title: title,
  date: DateTime(2026, 12, day),
);

void main() {
  test('đọc hồ sơ', () {
    final profile = profileInfoFromResponse(
      body({
        'first_name': 'Alex',
        'last_name': 'Tran',
        'mother_tongue': 'vi',
        'target_band_score': '7.0',
        'exam_date': '2027-01-15T00:00:00.000Z',
        'weakest_area': 'grammar',
        'practice_plan': {
          'goal': 'ielts',
          'minutes_per_day': 20,
          'reminder_time_local': '20:00',
          'is_active': false,
        },
      }),
    );
    expect(profile.name, 'Alex Tran');
    expect(profile.motherTongue, endsWith('Vietnamese'));
    expect(profile.targetBand, 7);
    expect(profile.examDate, DateTime(2027, 1, 15));
    expect(profile.weakestArea, 'Grammar');
    expect(profile.plan?.isActive, isFalse);

    final empty = profileInfoFromResponse(body({}));
    expect(empty.hasIeltsGoal, isFalse);
    expect(empty.plan, isNull);
  });

  test('gói, buổi viết và band ngoài thang', () {
    expect(tierFromResponse(body({})), 'free');
    expect(
      tierFromResponse(
        body({
          'plan': {'tier': 'PLUS'},
        }),
      ),
      'plus',
    );

    final sessions = writingSessionsFromResponse(
      body({
        'data': [
          {'public_id': 'a', 'status': 0, 'score': 0},
          {'public_id': 'b', 'status': 2, 'score': 6.5},
          {'status': 2},
        ],
      }),
    );
    expect(sessions.map((s) => s.band), [null, 6.5]);
    expect(sessions.first.status, PastSessionStatus.inProgress);
  });

  test('gộp lịch sử: mới nhất trước, tối đa 5 dòng', () async {
    final hub =
        await LoadProfileUseCase(
          _Repository(
            writing: [session('d1', 1), session('d5', 5), session('d3', 3)],
            mocks: [session('d6', 6), session('d2', 2), session('d4', 4)],
          ),
        )();
    expect(hub.sessions?.map((s) => s.title), ['d6', 'd5', 'd4', 'd3', 'd2']);
    expect(hub.profile, isNull);
  });

  test('rỗng mà có nguồn lỗi thì không coi là chưa luyện', () async {
    final hub = await LoadProfileUseCase(_Repository())();
    expect(hub.sessions, isNull);
  });

  test('nhãn ngày', () {
    final now = DateTime(2026, 12, 4, 10);
    expect(dayLabel(DateTime(2026, 12, 4, 1), now: now), 'Today');
    expect(dayLabel(DateTime(2026, 12, 3, 23), now: now), 'Yesterday');
    expect(dayLabel(DateTime(2026, 11, 28), now: now), 'Nov 28');
    expect(dayLabel(DateTime(2025, 11, 28), now: now), 'Nov 28, 2025');
  });
}
