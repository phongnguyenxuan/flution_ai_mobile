import 'package:flution_ai/features/voice_chat/domain/entities/session_detail.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/turn_cap.dart';

/// Đếm số lượt nói đã dùng của một cuộc
class TurnCounter {
  int? _limit;
  int? _window;
  int _used = 0;

  bool get hasLimit => _limit != null;

  /// `null` khi cuộc không giới hạn lượt
  TurnCap? get cap {
    final limit = _limit;
    final window = _window;
    if (limit == null || window == null || limit <= 0) return null;
    return TurnCap(
      turnsRemaining: (limit - _used).clamp(0, limit),
      windowSize: window,
    );
  }

  void reset(SessionDetail detail) {
    _limit = detail.turnLimit;
    _window = detail.wrapUpTurns;
    _used = detail.turnsUsed ?? 0;
  }

  void count() => _used++;

  void exhaust() => _used = _limit ?? _used;
}
