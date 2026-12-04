import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';

String? _text(Object? value) =>
    value is num || (value is String && value.trim().isNotEmpty)
        ? '$value'.trim()
        : null;

String? targetBandFromResponse(Object? body) =>
    _text(responseResult(body)['target_band_score']);

/// `null` khi chưa có đợt nào
Forecast? forecastFromResponse(Object? body) {
  final result = responseResult(body);
  final batch = result['batch'];
  if (batch is! Map) return null;
  final label = _text(batch['quarter_label']);
  if (label == null) return null;
  final progress = result['progress'];
  final total = progress is Map ? progress['total'] : null;

  // "2026-Q4" → "Q4 2026"
  final match = RegExp(r'^(\d{4})-(Q[1-4])$').firstMatch(label);
  return Forecast(
    quarter: match == null ? label : '${match[2]} ${match[1]}',
    questionCount: total is num ? total.toInt() : 0,
  );
}

/// Gộp nhiều danh sách trận, đối thủ trùng tên chỉ giữ một
DuelsSummary duelsFromResponses(List<Object?> bodies) {
  var total = 0;
  final challengers = <String, Challenger>{};

  for (final body in bodies) {
    final result = responseResult(body);
    final count = result['total'];
    if (count is num) total += count.toInt();

    final items = result['items'];
    for (final duel in items is List ? items : const []) {
      final top = duel is Map ? duel['top_challengers'] : null;
      for (final challenger in top is List ? top : const []) {
        if (challenger is! Map) continue;
        final name = _text(challenger['display_name']);
        if (name == null) continue;
        challengers.putIfAbsent(
          name.toLowerCase(),
          () => (name: name, avatarUrl: _text(challenger['avatar_url'])),
        );
      }
    }
  }
  return DuelsSummary(total: total, challengers: [...challengers.values]);
}
