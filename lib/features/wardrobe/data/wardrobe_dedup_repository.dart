// Wardrobe duplicate & similarity detection repository (Phase 5).
//
// Manages exact & perceptual duplicate candidate detection, dismissal, and
// the perceptual similarity kill switch.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_secondary_models.dart';

final wardrobeDedupRepositoryProvider =
    Provider<WardrobeDedupRepository>((ref) {
      return WardrobeDedupRepository(ref.watch(dioProvider));
    });

class WardrobeDedupRepository {
  const WardrobeDedupRepository(this._dio);

  final Dio _dio;

  Future<List<WardrobeDedupMatch>> compare(
    WardrobeDedupCompareRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<dynamic>(
        WardrobeApiPaths.dedupCompare,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data;
    if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(WardrobeDedupMatch.fromJson)
          .toList(growable: false);
    } else if (data is Map<String, dynamic>) {
      final list = data['matches'] ?? data['items'] ?? data['candidates'];
      if (list is List) {
        return list
            .whereType<Map<String, dynamic>>()
            .map(WardrobeDedupMatch.fromJson)
            .toList(growable: false);
      }
    }
    return const [];
  }

  Future<bool> dismiss(
    WardrobeDedupDismissRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.dedupDismiss,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return true;
  }

  Future<WardrobeDedupFlagStatus> fetchFlagStatus({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.dedupFlag,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeDedupFlagStatus.fromJson(response.data ?? const {});
  }

  Future<bool> setFlagEnabled(
    bool enabled, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.dedupFlag,
        data: WardrobeDedupFlagRequest(enabled: enabled).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return true;
  }

  Future<bool> logPrecision(
    WardrobeDedupLogPrecisionRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.dedupPrecision,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return true;
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[WardrobeDedupRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
