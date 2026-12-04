import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';
import 'package:flution_ai/features/ielts/domain/usecases/load_ielts_hub_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Các lối vào luyện tập hiện ngay, dữ liệu về sau chỉ bổ sung thêm
@injectable
class IeltsCubit extends Cubit<IeltsHub> {
  final LoadIeltsHubUseCase _loadHub;

  IeltsCubit(this._loadHub) : super(const IeltsHub());

  /// Phần tải được trước đó được giữ lại khi lần tải lại bị lỗi
  Future<void> load() async {
    final hub = await _loadHub();
    if (isClosed) return;

    emit(
      IeltsHub(
        targetBand: hub.targetBand ?? state.targetBand,
        forecast: hub.forecast ?? state.forecast,
        duels: hub.duels ?? state.duels,
      ),
    );
  }
}
