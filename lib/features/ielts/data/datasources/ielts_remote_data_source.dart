import 'package:dio/dio.dart';
import 'package:flution_ai/core/network/api_endpoints.dart';
import 'package:flution_ai/features/ielts/data/models/ielts_models.dart';
import 'package:flution_ai/features/ielts/domain/entities/ielts_entities.dart';
import 'package:injectable/injectable.dart';

/// Các API mà `/ielts` bên web đang gọi
@lazySingleton
class IeltsRemoteDataSource {
  final Dio _dio;

  IeltsRemoteDataSource(this._dio);

  Future<String?> targetBand() async =>
      targetBandFromResponse(await _get(ApiEndpoints.profile));

  Future<Forecast?> currentForecast() async =>
      forecastFromResponse(await _get(ApiEndpoints.currentForecast));

  Future<DuelsSummary> duels() async => duelsFromResponses(
    await Future.wait([
      for (final filter in ['mine', 'joined'])
        _get(ApiEndpoints.duels, query: {'filter': filter}),
    ]),
  );

  Future<Object?> _get(String path, {Map<String, dynamic>? query}) async {
    final response = await _dio.get<dynamic>(path, queryParameters: query);
    return response.data;
  }
}
