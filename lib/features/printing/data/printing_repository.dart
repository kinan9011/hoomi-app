import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/printing_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';

final printingRepositoryProvider = Provider<PrintingRepository>((ref) {
  return PrintingRepository(ref.read(dioProvider));
});

class PrintingRepository {
  const PrintingRepository(this._dio);

  final Dio _dio;

  // ─── Filaments ──────────────────────────────────────────────────────────────

  Future<List<FilamentOut>> fetchFilaments() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PrintingApiPaths.filaments),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FilamentOut.fromJson)
        .toList(growable: false);
  }

  Future<FilamentOut> createFilament(FilamentCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.filaments,
        data: request.toJson(),
      ),
    );
    return FilamentOut.fromJson(response.data ?? const {});
  }

  Future<FilamentOut> fetchFilament(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PrintingApiPaths.filament(id)),
    );
    return FilamentOut.fromJson(response.data ?? const {});
  }

  Future<FilamentOut> updateFilament(String id, FilamentUpdate request) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.filament(id),
        data: request.toJson(),
      ),
    );
    return FilamentOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteFilament(String id) async {
    await _guard(() => _dio.delete<void>(PrintingApiPaths.filament(id)));
  }

  // ─── Spools ─────────────────────────────────────────────────────────────────

  Future<List<SpoolOut>> fetchSpools({bool? archived}) async {
    final queryParameters = <String, dynamic>{};
    if (archived != null) {
      queryParameters['archived'] = archived;
    }
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PrintingApiPaths.spools,
        queryParameters: queryParameters.isNotEmpty ? queryParameters : null,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SpoolOut.fromJson)
        .toList(growable: false);
  }

  Future<SpoolOut> createSpool(SpoolCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.spools,
        data: request.toJson(),
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  Future<List<SpoolOut>> fetchLowStockSpools() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PrintingApiPaths.spoolsLow),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SpoolOut.fromJson)
        .toList(growable: false);
  }

  Future<SpoolOut> fetchSpool(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PrintingApiPaths.spool(id)),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  Future<SpoolOut> updateSpool(String id, SpoolUpdate request) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.spool(id),
        data: request.toJson(),
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteSpool(String id) async {
    await _guard(() => _dio.delete<void>(PrintingApiPaths.spool(id)));
  }

  Future<SpoolOut> adjustSpoolWeight(
    String id,
    WeightAdjustment request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PrintingApiPaths.spoolAdjustWeight(id),
        data: request.toJson(),
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  // ─── Print Jobs ─────────────────────────────────────────────────────────────

  Future<List<PrintJobOut>> fetchSpoolJobs(String spoolId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PrintingApiPaths.spoolJobs(spoolId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(PrintJobOut.fromJson)
        .toList(growable: false);
  }

  Future<PrintJobOut> createPrintJob(
    String spoolId,
    PrintJobCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.spoolJobs(spoolId),
        data: request.toJson(),
      ),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  Future<PrintJobOut> fetchPrintJob(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PrintingApiPaths.printJob(id)),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  Future<PrintJobOut> updatePrintJob(
    String id,
    PrintJobUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.printJob(id),
        data: request.toJson(),
      ),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  Future<void> deletePrintJob(String id) async {
    await _guard(() => _dio.delete<void>(PrintingApiPaths.printJob(id)));
  }

  // ─── Stats & Analytics ──────────────────────────────────────────────────────

  Future<PrintingStats> fetchStats() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PrintingApiPaths.stats),
    );
    return PrintingStats.fromJson(response.data ?? const {});
  }

  Future<AnalyticsSummary> fetchAnalyticsSummary() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PrintingApiPaths.analyticsSummary),
    );
    return AnalyticsSummary.fromJson(response.data ?? const {});
  }

  Future<ConsumptionResponse> fetchConsumption({int months = 6}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.analyticsConsumption,
        queryParameters: {'months': months},
      ),
    );
    return ConsumptionResponse.fromJson(response.data ?? const {});
  }

  Future<BreakdownResponse> fetchBreakdown() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PrintingApiPaths.analyticsBreakdown),
    );
    return BreakdownResponse.fromJson(response.data ?? const {});
  }

  // ─── Label ──────────────────────────────────────────────────────────────────

  Future<Uint8List> fetchSpoolLabel(String id) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        PrintingApiPaths.spoolLabel(id),
        options: Options(responseType: ResponseType.bytes),
      ),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  // ─── Guard ──────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(
        error,
        error.stackTrace,
        '[PrintingRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
