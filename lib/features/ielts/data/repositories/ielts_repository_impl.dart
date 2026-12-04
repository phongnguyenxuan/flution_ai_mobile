import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/core/network/api_call.dart';
import 'package:flution_ai/features/ielts/data/datasources/ielts_remote_data_source.dart';
import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';
import 'package:flution_ai/features/ielts/domain/repositories/ielts_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: IeltsRepository)
class IeltsRepositoryImpl implements IeltsRepository {
  final IeltsRemoteDataSource _remote;

  IeltsRepositoryImpl(this._remote);

  @override
  Future<Either<ApiFailure, String?>> targetBand() =>
      guardApiCall(_remote.targetBand);

  @override
  Future<Either<ApiFailure, Forecast?>> currentForecast() =>
      guardApiCall(_remote.currentForecast);

  @override
  Future<Either<ApiFailure, DuelsSummary>> duels() =>
      guardApiCall(_remote.duels);
}
