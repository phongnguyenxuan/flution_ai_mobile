import 'dart:convert';

import 'package:flution_ai/features/ielts/data/models/ielts_models.dart';
import 'package:flutter_test/flutter_test.dart';

/// Giải mã qua JSON để kiểu dữ liệu giống response thật của Dio
Object? body(Map<String, Object?> result) =>
    jsonDecode(jsonEncode({'result': result}));

void main() {
  test('target band', () {
    expect(targetBandFromResponse(body({'target_band_score': '7.0'})), '7.0');
    expect(targetBandFromResponse(body({'target_band_score': null})), isNull);
    expect(() => targetBandFromResponse(null), throwsFormatException);
  });

  test('forecast', () {
    final forecast = forecastFromResponse(
      body({
        'batch': {'quarter_label': '2026-Q4'},
        'progress': {'done': 0, 'total': 48},
      }),
    );
    expect(forecast?.quarter, 'Q4 2026');
    expect(forecast?.questionCount, 48);
    expect(forecastFromResponse(body({'batch': null})), isNull);
  });

  test('duels cộng tổng và bỏ đối thủ trùng tên', () {
    Object? list(int total, List<String> names) => body({
      'total': total,
      'items': [
        {
          'top_challengers': [
            for (final name in names) {'display_name': name},
          ],
        },
      ],
    });

    final duels = duelsFromResponses([
      list(1, ['Mai', ' ']),
      list(2, ['mai ', 'Long']),
    ]);
    expect(duels.total, 3);
    expect(duels.challengers.map((c) => c.name), ['Mai', 'Long']);
  });
}
