import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/domain/repositories/coach_repository.dart';
import 'package:injectable/injectable.dart';

/// Tải song song mọi phần của Your coach (trừ lưới hoạt động có phân trang),
/// phần nào lỗi thì để `null`
@lazySingleton
class LoadCoachUseCase {
  final CoachRepository _repository;

  LoadCoachUseCase(this._repository);

  Future<CoachDashboard> call() async {
    final (coach, speaking, writing, counts, goal, lowUsage) =
        await (
          _repository.coachProfile(),
          _repository.skillProgress(CoachSkill.speaking),
          _repository.skillProgress(CoachSkill.writing),
          _repository.sourceCounts(),
          _repository.goal(),
          _repository.isUsageLow(),
        ).wait;

    return CoachDashboard(
      coach: _valueOrNull(coach),
      speaking: _valueOrNull(speaking),
      writing: _valueOrNull(writing),
      counts: _valueOrNull(counts),
      goal: _valueOrNull(goal),
      lowUsage: _valueOrNull(lowUsage),
    );
  }

  T? _valueOrNull<T>(Either<ApiFailure, T> result) =>
      result.fold((_) => null, (value) => value);
}
