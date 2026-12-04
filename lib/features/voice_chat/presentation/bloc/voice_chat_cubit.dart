import 'package:flution_ai/features/voice_chat/domain/entities/voice_chat_entities.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_voice_chat_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Nút bắt đầu hiện ngay, dữ liệu về sau chỉ bổ sung thêm
@injectable
class VoiceChatCubit extends Cubit<VoiceChatHub> {
  final LoadVoiceChatUseCase _load;

  VoiceChatCubit(this._load) : super(const VoiceChatHub());

  /// Phần tải được trước đó được giữ lại khi lần tải lại bị lỗi
  Future<void> load() async {
    final (:hub, :resumeFailed) = await _load();
    if (isClosed) return;

    emit(
      VoiceChatHub(
        resume: resumeFailed ? state.resume : hub.resume,
        prompts: hub.prompts ?? state.prompts,
        totalSessions: hub.totalSessions ?? state.totalSessions,
      ),
    );
  }
}
