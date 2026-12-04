import 'dart:convert';

import 'package:flution_ai/features/voice_chat/data/models/voice_chat_models.dart';
import 'package:flutter_test/flutter_test.dart';

/// Giải mã qua JSON để kiểu dữ liệu giống response thật của Dio
Object? body(Object? result) => jsonDecode(jsonEncode({'result': result}));

void main() {
  test('cuộc dở chỉ lấy speaking', () {
    final resume = resumeSessionFromResponse(
      body([
        {'id': 'w', 'type': 'writing'},
        {'id': 's', 'type': 'speaking', 'progressPercent': 120},
      ]),
    );
    expect(resume?.id, 's');
    expect(resume?.title, 'Free conversation');
    expect(resume?.progressPercent, 100);
    expect(resumeSessionFromResponse(body([])), isNull);
    expect(() => resumeSessionFromResponse(null), throwsFormatException);
  });

  test('chủ đề thiếu id hoặc tên thì bỏ', () {
    final prompts = promptsFromResponse(
      body([
        {'id': 1, 'label': 'Travel', 'emoji': null},
        {'id': 2},
      ]),
    );
    expect(prompts.map((p) => p.label), ['Travel']);
  });

  test('tổng số cuộc', () {
    expect(
      totalSessionsFromResponse(
        body({
          'pagination': {'total': 12},
        }),
      ),
      12,
    );
  });
}
