import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';

abstract class CoachRepository {
  Future<Either<ApiFailure, CoachProfile>> coachProfile();

  Future<Either<ApiFailure, SkillProgress>> skillProgress(CoachSkill skill);

  Future<Either<ApiFailure, SourceCounts>> sourceCounts();

  Future<Either<ApiFailure, IeltsGoal>> goal();

  Future<Either<ApiFailure, bool>> isUsageLow();

  /// [end] là ngày cuối của khung cần xem, `null` là hôm nay
  Future<Either<ApiFailure, CoachActivity>> activity({DateTime? end});
}
