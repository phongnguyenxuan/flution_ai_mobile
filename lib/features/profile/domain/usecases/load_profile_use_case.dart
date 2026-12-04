import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';
import 'package:flution_ai/features/profile/domain/repositories/profile_repository.dart';
import 'package:injectable/injectable.dart';

T? _valueOrNull<T>(Either<ApiFailure, T> result) =>
    result.fold<T?>((_) => null, (value) => value);

@injectable
class LoadProfileUseCase {
  /// Số dòng "Past sessions", giống web
  static const int _limit = 5;

  final ProfileRepository _repository;

  LoadProfileUseCase(this._repository);

  Future<ProfileHub> call() async {
    final (profile, streak, tier, referrals) =
        await (
          _repository.profile(),
          _repository.streakDays(),
          _repository.tier(),
          _repository.referrals(),
        ).wait;
    final (speaking, writing, drills, mocks) =
        await (
          _repository.speakingHistory(),
          _repository.writingSessions(),
          _repository.drillAttempts(),
          _repository.mockTests(),
        ).wait;

    final history = _valueOrNull(speaking);
    final sources = [
      history?.recent,
      _valueOrNull(writing),
      _valueOrNull(drills),
      _valueOrNull(mocks),
    ];

    return ProfileHub(
      profile: _valueOrNull(profile),
      streakDays: _valueOrNull(streak),
      totalSessions: history?.total,
      tier: _valueOrNull(tier),
      referrals: _valueOrNull(referrals),
      sessions: _merge(sources),
    );
  }

  /// Gộp bốn nguồn, mới nhất trước. `null` khi không nguồn nào cho kết quả và
  /// có nguồn bị lỗi, để không báo nhầm là chưa luyện lần nào.
  List<PastSession>? _merge(List<List<PastSession>?> sources) {
    final all = [for (final source in sources) ...?source];
    if (all.isEmpty && sources.contains(null)) return null;

    final epoch = DateTime.fromMillisecondsSinceEpoch(0);
    all.sort((a, b) => (b.date ?? epoch).compareTo(a.date ?? epoch));
    return all.take(_limit).toList();
  }
}
