import 'package:freezed_annotation/freezed_annotation.dart';

part 'band_progress.freezed.dart';

/// `progress` loại `band` của `client/home/today`
@freezed
abstract class BandProgress with _$BandProgress {
  const factory BandProgress({
    double? current,
    required double target,
    @Default('') String label,
    @Default('') String targetLabel,
    int? examInDays,
  }) = _BandProgress;
}
