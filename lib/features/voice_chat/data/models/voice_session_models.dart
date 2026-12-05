import 'dart:convert';

import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_detail.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';

String _required(Map<String, dynamic> map, String key) {
  final value = map[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing $key');
}

int? _int(Object? value) => value is num ? value.toInt() : null;

String sessionIdFromResponse(Object? body) =>
    _required(responseResult(body), 'public_id');

SessionDetail sessionDetailFromResponse(Object? body) {
  final result = responseResult(body);
  return SessionDetail(
    // 0 là đang diễn ra
    ended: (_int(result['status']) ?? 0) != 0,
    tutored: result['is_tutored'] == true,
    turnLimit: _int(result['turn_limit']),
    wrapUpTurns: _int(result['wrapup_turns']),
    turnsUsed: _int(result['turns_used']),
  );
}

/// Server trả mới nhất trước; đảo lại để đọc từ trên xuống
List<SessionMessage> messagesFromResponse(Object? body) {
  final data = responseResult(body)['data'];
  if (data is! List) return const [];
  return [
    for (final message in data.reversed.whereType<Map<Object?, Object?>>())
      SessionMessage(
        id: '${message['id']}',
        text: '${message['content'] ?? ''}',
        // role: 0 là AI, 1 là người học
        fromAi: message['role'] != 1,
      ),
  ];
}

LiveKitAccess liveKitAccessFromResponse(Object? body) {
  final result = responseResult(body);
  return LiveKitAccess(
    url: _required(result, 'livekit_url'),
    token: _required(result, 'token'),
  );
}

/// Phần chữ trong một dòng SSE `data: {...}`; dòng khác trả `null`
String? ideaChunk(String line) {
  if (!line.startsWith('data: ')) return null;
  try {
    final event = jsonDecode(line.substring(6));
    if (event is! Map) return null;
    if (event['type'] == 'error') throw StateError('Idea generation failed');
    final content = event['content'];
    return event['type'] == 'chunk' && content is String ? content : null;
  } on FormatException {
    return null;
  }
}
