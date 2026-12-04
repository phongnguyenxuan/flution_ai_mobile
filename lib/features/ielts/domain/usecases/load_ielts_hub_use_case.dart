import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';
import 'package:flution_ai/features/ielts/domain/repositories/ielts_repository.dart';
import 'package:injectable/injectable.dart';

/// Tải song song các phần có dữ liệu của tab IELTS, phần nào lỗi thì để `null`
@lazySingleton
class LoadIeltsHubUseCase {
  final IeltsRepository _repository;

  LoadIeltsHubUseCase(this._repository);

  Future<IeltsHub> call() async {
    final (targetBand, forecast, duels) =
        await (
          _repository.targetBand(),
          _repository.currentForecast(),
          _repository.duels(),
        ).wait;

    return IeltsHub(
      targetBand: _valueOrNull(targetBand),
      forecast: _valueOrNull(forecast),
      duels: _valueOrNull(duels),
    );
  }

  T? _valueOrNull<T>(Either<ApiFailure, T?> result) =>
      result.fold<T?>((_) => null, (value) => value);
}
