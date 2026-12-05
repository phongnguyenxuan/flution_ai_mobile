import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flution_ai/core/network/api_endpoints.dart';
import 'package:flution_ai/features/home/data/models/response_result.dart';
import 'package:flution_ai/features/voice_chat/data/models/voice_session_models.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_detail.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';
import 'package:injectable/injectable.dart';

/// Các API mà màn nói chuyện trên web đang gọi
@lazySingleton
class VoiceSessionRemoteDataSource {
  final Dio _dio;

  VoiceSessionRemoteDataSource(this._dio);

  static const _sessions = ApiEndpoints.speakingSessions;
  static const _turnLimitCode = 'SESSION_TURN_LIMIT_REACHED';

  /// `first` trả về cuộc tự do đang mở nếu đã có
  Future<String> createSession({int? topicId}) async {
    final response = await _dio.post<dynamic>(
      topicId == null ? '$_sessions/first' : _sessions,
      data: {'mode': 'live', if (topicId != null) 'topic_id': topicId},
    );
    return sessionIdFromResponse(response.data);
  }

  Future<SessionDetail> detail(String id) async {
    final response = await _dio.get<dynamic>('$_sessions/$id');
    return sessionDetailFromResponse(response.data);
  }

  Future<List<SessionMessage>> messages(String id) async {
    final response = await _dio.get<dynamic>(
      '$_sessions/$id/messages',
      queryParameters: {'page': 1, 'limit': 20},
    );
    return messagesFromResponse(response.data);
  }

  /// Gửi nguyên cho agent nên không đọc từng trường
  Future<Map<String, dynamic>> aiContext(String id) async {
    final response = await _dio.get<dynamic>('$_sessions/$id/ai-context');
    return responseResult(response.data);
  }

  Future<LiveKitAccess> liveKitAccess(String id) async {
    final response = await _dio.post<dynamic>(
      'client/ai/livekit-token',
      data: {'sessionId': id},
    );
    return liveKitAccessFromResponse(response.data);
  }

  /// `null` khi server báo đã hết lượt
  Future<String?> saveUserMessage(String id, String text) async {
    try {
      final response = await _dio.post<dynamic>(
        '$_sessions/$id/save-message',
        data: {'transcript': text},
      );
      return '${responseResult(response.data)['message_id']}';
    } on DioException catch (e) {
      final data = e.response?.data;
      final error = data is Map ? data['error'] : null;
      if (e.response?.statusCode == 422 &&
          error is Map &&
          error['code'] == _turnLimitCode) {
        return null;
      }
      rethrow;
    }
  }

  Future<String> saveAiMessage(String id, String text) async {
    final response = await _dio.post<dynamic>(
      '$_sessions/$id/ai-message',
      data: {'content': text},
    );
    return '${responseResult(response.data)['message_id']}';
  }

  Future<void> patchTranscript(String id, String messageId, String text) =>
      _dio.patch<dynamic>(
        '$_sessions/$id/messages/$messageId/transcript',
        data: {'text': text},
      );

  Future<bool> creditsDepleted() async {
    final response = await _dio.get<dynamic>('$_sessions/credit-check');
    return responseResult(response.data)['depleted'] == true;
  }

  Future<void> complete(String id) =>
      _dio.post<dynamic>('$_sessions/$id/complete');

  Stream<String> answerIdea(String id, String messageId) async* {
    final response = await _dio.post<ResponseBody>(
      'client/scaffolding/speaking/generate',
      data: {'sessionId': id, 'messageId': messageId},
      options: Options(responseType: ResponseType.stream),
    );
    var text = '';
    final lines = response.data!.stream
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter());
    await for (final line in lines) {
      final chunk = ideaChunk(line);
      if (chunk == null) continue;
      text += chunk;
      yield text;
    }
  }
}
