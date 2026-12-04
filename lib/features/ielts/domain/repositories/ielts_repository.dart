import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';

abstract class IeltsRepository {
  Future<Either<ApiFailure, String?>> targetBand();

  Future<Either<ApiFailure, Forecast?>> currentForecast();

  Future<Either<ApiFailure, DuelsSummary>> duels();
}
