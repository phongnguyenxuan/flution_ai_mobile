import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';

abstract interface class ProfileRepository {
  Future<Either<ApiFailure, ProfileInfo>> profile();

  Future<Either<ApiFailure, int>> streakDays();

  Future<Either<ApiFailure, String>> tier();

  Future<Either<ApiFailure, ReferralSummary>> referrals();

  Future<Either<ApiFailure, SpeakingHistory>> speakingHistory();

  Future<Either<ApiFailure, List<PastSession>>> writingSessions();

  Future<Either<ApiFailure, List<PastSession>>> drillAttempts();

  Future<Either<ApiFailure, List<PastSession>>> mockTests();
}
