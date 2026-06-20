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

  // ─── Contracts ───────────────────────────────────────────────────────────────

  Future<List<MeterContractOut>> fetchContracts(
    String meterId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        UtilitiesApiPaths.contracts(meterId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MeterContractOut.fromJson)
        .toList(growable: false);
  }

  Future<MeterContractOut> fetchContract(
    String meterId,
    String contractId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.contract(meterId, contractId),
        cancelToken: cancelToken,
      ),
    );
    return MeterContractOut.fromJson(response.data ?? const {});
  }

  Future<MeterContractOut> createContract(
    String meterId,
    MeterContractCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        UtilitiesApiPaths.contracts(meterId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterContractOut.fromJson(response.data ?? const {});
  }

  Future<MeterContractOut> updateContract(
    String meterId,
    String contractId,
    MeterContractUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        UtilitiesApiPaths.contract(meterId, contractId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterContractOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteContract(
    String meterId,
    String contractId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        UtilitiesApiPaths.contract(meterId, contractId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Readings ─────────────────────────────────────────────────────────────────

  Future<ReadingsPage> fetchReadings(
    String meterId, {
    int page = 1,
    int limit = 25,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.readings(meterId),
        queryParameters: {
          'page': page,
          'limit': limit,
          'orderBy': 'recordedAt',
          'order': 'desc',
        },
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <String, dynamic>{};
    final items = (data['items'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(MeterReadingOut.fromJson)
        .toList(growable: false);
    final total = (data['total'] as int?) ?? 0;
    return ReadingsPage(readings: items, total: total);
  }

  Future<MeterReadingOut> createReading(
    String meterId,
    MeterReadingCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        UtilitiesApiPaths.readings(meterId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterReadingOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteReading(
    String meterId,
    String readingId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        UtilitiesApiPaths.reading(meterId, readingId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Devices ──────────────────────────────────────────────────────────────────

  Future<List<MeterDeviceOut>> fetchDevices(
    String meterId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        UtilitiesApiPaths.devices(meterId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MeterDeviceOut.fromJson)
        .toList(growable: false);
  }

  Future<MeterDeviceOut> createDevice(
    String meterId,
    MeterDeviceCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        UtilitiesApiPaths.devices(meterId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterDeviceOut.fromJson(response.data ?? const {});
  }

  Future<MeterDeviceOut> updateDevice(
    String meterId,
    String deviceId,
    MeterDeviceUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        UtilitiesApiPaths.device(meterId, deviceId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterDeviceOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteDevice(
    String meterId,
    String deviceId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        UtilitiesApiPaths.device(meterId, deviceId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Advanced Analytics ───────────────────────────────────────────────────────

  Future<CostEngineOut> fetchCostEngine(
    String meterId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.costEngine(meterId),
        cancelToken: cancelToken,
      ),
    );
    return CostEngineOut.fromJson(response.data ?? const {});
  }

  Future<MeterStatsOut> fetchMeterStats(
    String meterId,
    MeterStatsPeriod period, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.meterStats(meterId),
        queryParameters: {
          'period': switch (period) {
            MeterStatsPeriod.d7 => '7d',
            MeterStatsPeriod.m1 => '1m',
            MeterStatsPeriod.m3 => '3m',
            MeterStatsPeriod.y1 => '1y',
          },
        },
        cancelToken: cancelToken,
      ),
    );
    return MeterStatsOut.fromJson(response.data ?? const {});
  }

  Future<HaIngestionOut?> fetchHaIngestion(
    String meterId, {
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.haIngestion(meterId),
        cancelToken: cancelToken,
      );
      return HaIngestionOut.fromJson(response.data ?? const {});
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) rethrow;
      if (e.response?.statusCode == 404) return null;
      printError(e, e.stackTrace, '[UtilitiesRepository] fetchHaIngestion failed');
      throw ApiErrorMapper.map(e);
    }
  }

  Future<List<MeterReadingOut>> fetchAllReadings(
    String meterId, {
    int limit = 10000,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.readings(meterId),
        queryParameters: {
          'page': 1,
          'limit': limit,
          'orderBy': 'recordedAt',
          'order': 'asc',
        },
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <String, dynamic>{};
    return (data['items'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(MeterReadingOut.fromJson)
        .toList(growable: false);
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
