import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/network/api_call.dart';
import 'package:flution_ai/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';
import 'package:flution_ai/features/profile/domain/repositories/profile_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource _remote;

  ProfileRepositoryImpl(this._remote);

  @override
  Future<Either<ApiFailure, ProfileInfo>> profile() =>
      guardApiCall(_remote.profile);

  @override
  Future<Either<ApiFailure, int>> streakDays() =>
      guardApiCall(_remote.streakDays);

  @override
  Future<Either<ApiFailure, String>> tier() => guardApiCall(_remote.tier);

  @override
  Future<Either<ApiFailure, ReferralSummary>> referrals() =>
      guardApiCall(_remote.referrals);

  @override
  Future<Either<ApiFailure, SpeakingHistory>> speakingHistory() =>
      guardApiCall(_remote.speakingHistory);

  @override
  Future<Either<ApiFailure, List<PastSession>>> writingSessions() =>
      guardApiCall(_remote.writingSessions);

  @override
  Future<Either<ApiFailure, List<PastSession>>> drillAttempts() =>
      guardApiCall(_remote.drillAttempts);

  @override
  Future<Either<ApiFailure, List<PastSession>>> mockTests() =>
      guardApiCall(_remote.mockTests);
}
