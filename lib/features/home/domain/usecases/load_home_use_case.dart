import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/features/home/domain/repositories/home_repository.dart';
import 'package:injectable/injectable.dart';

/// Tải song song mọi phần của Home, phần nào lỗi thì để `null`
@lazySingleton
class LoadHomeUseCase {
  final HomeRepository _repository;

  LoadHomeUseCase(this._repository);

  Future<HomeDashboard> call() async {
    final (today, streak, profile, level, activity, attempts, hasDraft) =
        await (
          _repository.today(),
          _repository.weeklyStreak(),
          _repository.profile(),
          _repository.level(),
          _repository.activity(),
          _repository.recentAttempts(),
          _repository.hasWritingDraft(),
        ).wait;

    return HomeDashboard(
      today: _valueOrNull(today),
      streak: _valueOrNull(streak),
      profile: _valueOrNull(profile),
      level: _valueOrNull(level),
      activity: _valueOrNull(activity),
      attempts: _valueOrNull(attempts),
      hasDraft: _valueOrNull(hasDraft),
    );
  }

  T? _valueOrNull<T>(Either<ApiFailure, T> result) =>
      result.fold((_) => null, (value) => value);
}
