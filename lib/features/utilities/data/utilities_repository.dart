import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/utilities_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';

final utilitiesRepositoryProvider = Provider<UtilitiesRepository>((ref) {
  return UtilitiesRepository(ref.watch(dioProvider));
});

class UtilitiesRepository {
  const UtilitiesRepository(this._dio);

  final Dio _dio;

  // ─── Meters ──────────────────────────────────────────────────────────────────

  Future<List<MeterOut>> fetchMeters({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        UtilitiesApiPaths.meters,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MeterOut.fromJson)
        .toList(growable: false);
  }

  Future<MeterOut> fetchMeter(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.meter(id),
        cancelToken: cancelToken,
      ),
    );
    return MeterOut.fromJson(response.data ?? const {});
  }

  Future<MeterOut> createMeter(
    MeterCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        UtilitiesApiPaths.meters,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterOut.fromJson(response.data ?? const {});
  }

  Future<MeterOut> updateMeter(
    String id,
    MeterUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        UtilitiesApiPaths.meter(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteMeter(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        UtilitiesApiPaths.meter(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Guard ───────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[UtilitiesRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
