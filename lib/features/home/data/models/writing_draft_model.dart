import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'writing_draft_model.freezed.dart';
part 'writing_draft_model.g.dart';

bool hasWritingDraftFromResponse(Object? body) =>
    WritingSessionsModel.fromJson(responseResult(body)).hasDraft;

@Freezed(toJson: false)
abstract class WritingSessionsModel with _$WritingSessionsModel {
  const WritingSessionsModel._();

  const factory WritingSessionsModel({
    /// Chỉ cần `status`, phần tử không phải object thì bỏ qua
    @Default([]) List<Object?> data,
  }) = _WritingSessionsModel;

  factory WritingSessionsModel.fromJson(Map<String, dynamic> json) =>
      _$WritingSessionsModelFromJson(json);

  /// Có bài viết đang làm dở không (`status` 0 là đang làm)
  bool get hasDraft => data.any((item) => item is Map && item['status'] == 0);
}
