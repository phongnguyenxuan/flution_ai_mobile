import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/domain/repositories/coach_repository.dart';
import 'package:injectable/injectable.dart';

/// Một khung của lưới hoạt động, lỗi thì trả `null`
@lazySingleton
class LoadCoachActivityUseCase {
  final CoachRepository _repository;

  LoadCoachActivityUseCase(this._repository);

  Future<CoachActivity?> call({DateTime? end}) async {
    final result = await _repository.activity(end: end);
    return result.fold((_) => null, (value) => value);
  }
}
