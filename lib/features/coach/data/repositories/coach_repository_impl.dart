import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/network/api_call.dart';
import 'package:flution_ai/features/coach/data/datasources/coach_remote_data_source.dart';
import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/domain/repositories/coach_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CoachRepository)
class CoachRepositoryImpl implements CoachRepository {
  final CoachRemoteDataSource _remote;

  CoachRepositoryImpl(this._remote);

  @override
  Future<Either<ApiFailure, CoachProfile>> coachProfile() =>
      guardApiCall(_remote.coachProfile);

  @override
  Future<Either<ApiFailure, SkillProgress>> skillProgress(CoachSkill skill) =>
      guardApiCall(() => _remote.skillProgress(skill));

  @override
  Future<Either<ApiFailure, SourceCounts>> sourceCounts() =>
      guardApiCall(_remote.sourceCounts);

  @override
  Future<Either<ApiFailure, IeltsGoal>> goal() => guardApiCall(_remote.goal);

  @override
  Future<Either<ApiFailure, bool>> isUsageLow() =>
      guardApiCall(_remote.isUsageLow);

  @override
  Future<Either<ApiFailure, CoachActivity>> activity({DateTime? end}) =>
      guardApiCall(() => _remote.activity(end));
}
