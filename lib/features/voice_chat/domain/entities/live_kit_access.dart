import 'package:freezed_annotation/freezed_annotation.dart';

part 'live_kit_access.freezed.dart';

@freezed
abstract class LiveKitAccess with _$LiveKitAccess {
  const factory LiveKitAccess({required String url, required String token}) =
      _LiveKitAccess;
}
