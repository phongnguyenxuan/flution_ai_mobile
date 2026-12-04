import 'package:dio/dio.dart';
import 'package:flution_ai/core/network/api_endpoints.dart';
import 'package:flution_ai/features/voice_chat/data/models/voice_chat_models.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/voice_chat_entities.dart';
import 'package:injectable/injectable.dart';

/// Các API mà `/speaking` bên web đang gọi
@lazySingleton
class VoiceChatRemoteDataSource {
  final Dio _dio;

  VoiceChatRemoteDataSource(this._dio);

  Future<ResumeSession?> resumeSession() async =>
      resumeSessionFromResponse(await _get(ApiEndpoints.inProgressSessions));

  Future<List<TopicPrompt>> prompts() async =>
      promptsFromResponse(await _get(ApiEndpoints.dailyPrompts));

  /// Chỉ cần tổng số nên lấy một dòng
  Future<int> totalSessions() async => totalSessionsFromResponse(
    await _get(
      ApiEndpoints.speakingSessions,
      query: {'page': 1, 'limit': 1, 'filter': '{}'},
    ),
  );

  Future<Object?> _get(String path, {Map<String, dynamic>? query}) async {
    final response = await _dio.get<dynamic>(path, queryParameters: query);
    return response.data;
  }
}
