import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/voice_chat_entities.dart';

String? _text(Object? value) =>
    value is num || (value is String && value.trim().isNotEmpty)
        ? '$value'.trim()
        : null;

int _int(Object? value) => double.tryParse('$value')?.round() ?? 0;

/// `result` của hai API này là mảng
Iterable<Map<Object?, Object?>> _resultList(Object? body) {
  final result = body is Map ? body['result'] : null;
  if (result is! List) throw const FormatException('Missing result');
  return result.whereType<Map<Object?, Object?>>();
}

/// Cuộc speaking dở đầu tiên; bài writing dở không thuộc tab này
ResumeSession? resumeSessionFromResponse(Object? body) {
  for (final session in _resultList(body)) {
    final id = _text(session['id']);
    if (session['type'] != 'speaking' || id == null) continue;
    return ResumeSession(
      id: id,
      title: _text(session['topicName']) ?? 'Free conversation',
      emoji: _text(session['topicEmoji']),
      progressPercent: _int(session['progressPercent']).clamp(0, 100),
      minutesLeft: _int(session['timeRemainingMinutes']),
    );
  }
  return null;
}

List<TopicPrompt> promptsFromResponse(Object? body) => [
  for (final prompt in _resultList(body))
    if ((int.tryParse('${prompt['id']}'), _text(prompt['label'])) case (
      final int id,
      final String label,
    ))
      TopicPrompt(id: id, label: label, emoji: _text(prompt['emoji'])),
];

int totalSessionsFromResponse(Object? body) {
  final pagination = responseResult(body)['pagination'];
  return pagination is Map ? _int(pagination['total']) : 0;
}
