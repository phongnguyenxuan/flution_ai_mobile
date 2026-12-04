import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/core/network/api_call.dart';
import 'package:flution_ai/features/home/data/datasources/home_remote_data_source.dart';
import 'package:flution_ai/features/home/domain/repositories/home_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource _remote;

  HomeRepositoryImpl(this._remote);

  @override
  Future<Either<ApiFailure, TodayPick>> today() => guardApiCall(_remote.today);

  @override
  Future<Either<ApiFailure, WeeklyStreak>> weeklyStreak() =>
      guardApiCall(_remote.weeklyStreak);

  @override
  Future<Either<ApiFailure, HomeProfile>> profile() =>
      guardApiCall(_remote.profile);

  @override
  Future<Either<ApiFailure, UserLevel>> level() => guardApiCall(_remote.level);

  @override
  Future<Either<ApiFailure, ActivityHeatmap>> activity() =>
      guardApiCall(_remote.activity);

  @override
  Future<Either<ApiFailure, List<RecentAttempt>>> recentAttempts() =>
      guardApiCall(_remote.recentAttempts);

  @override
  Future<Either<ApiFailure, bool>> hasWritingDraft() =>
      guardApiCall(_remote.hasWritingDraft);
}
