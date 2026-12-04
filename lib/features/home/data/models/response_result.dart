/// Phần `result` của response, ném [FormatException] nếu không phải object
Map<String, dynamic> responseResult(Object? body) {
  final result = body is Map ? body['result'] : null;
  if (result is! Map) throw const FormatException('Missing result');
  return result.cast<String, dynamic>();
}
