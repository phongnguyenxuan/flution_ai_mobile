import 'package:freezed_annotation/freezed_annotation.dart';

part 'recent_attempt.freezed.dart';

@freezed
abstract class RecentAttempt with _$RecentAttempt {
  const factory RecentAttempt({
    required String question,
    String? topic,
    int? part,
    double? band,
    DateTime? createdAt,
  }) = _RecentAttempt;
}
