import 'package:freezed_annotation/freezed_annotation.dart';

part 'ielts_entities.freezed.dart';

/// Đợt dự đoán đề đang mở
@freezed
abstract class Forecast with _$Forecast {
  const factory Forecast({
    /// Ví dụ `Q4 2026`
    required String quarter,
    @Default(0) int questionCount,
  }) = _Forecast;
}

typedef Challenger = ({String name, String? avatarUrl});

/// Gộp các trận đã tạo và đã tham gia
@freezed
abstract class DuelsSummary with _$DuelsSummary {
  const factory DuelsSummary({
    @Default(0) int total,

    /// Đối thủ không trùng tên
    @Default([]) List<Challenger> challengers,
  }) = _DuelsSummary;
}

@freezed
abstract class IeltsHub with _$IeltsHub {
  const factory IeltsHub({
    /// Giữ dạng chữ như API trả, web cũng hiện nguyên như vậy
    String? targetBand,

    /// `null` khi không có đợt nào hoặc tải lỗi
    Forecast? forecast,
    DuelsSummary? duels,
  }) = _IeltsHub;
}
