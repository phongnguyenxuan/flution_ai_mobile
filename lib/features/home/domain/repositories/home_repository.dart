import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';

abstract interface class HomeRepository {
  Future<Either<ApiFailure, TodayPick>> today();

  Future<Either<ApiFailure, WeeklyStreak>> weeklyStreak();

  Future<Either<ApiFailure, HomeProfile>> profile();

  Future<Either<ApiFailure, UserLevel>> level();

  Future<Either<ApiFailure, ActivityHeatmap>> activity();

  Future<Either<ApiFailure, List<RecentAttempt>>> recentAttempts();

  Future<Either<ApiFailure, bool>> hasWritingDraft();
}
