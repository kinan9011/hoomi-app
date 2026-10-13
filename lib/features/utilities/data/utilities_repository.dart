import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/api/api_date.dart';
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
    String contractId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.contract(contractId),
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
    String contractId,
    MeterContractUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        UtilitiesApiPaths.contract(contractId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterContractOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteContract(
    String contractId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        UtilitiesApiPaths.contract(contractId),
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
          'pageSize': limit,
          'orderBy': 'readingAt',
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
    final respPage = (data['page'] as int?) ?? page;
    final respSize = (data['pageSize'] as int?) ?? limit;
    return ReadingsPage(
      page: respPage,
      pageSize: respSize,
      total: total,
      items: items,
    );
  }

  /// Newest reading, or null when the meter has none. The list endpoint pages
  /// oldest-first with a fixed size (ignoring `order`), so the newest sits on
  /// the last page; a newest-first server has it on page 1.
  Future<MeterReadingOut?> fetchLatestReading(String meterId) async {
    final first = await fetchReadings(meterId);
    var items = first.items;
    final ascending =
        items.length > 1 &&
        items.first.readingAt.isBefore(items.last.readingAt);
    if (ascending && first.total > items.length) {
      final lastPage = (first.total + items.length - 1) ~/ items.length;
      items = (await fetchReadings(meterId, page: lastPage)).items;
    }
    if (items.isEmpty) return null;
    return items.reduce((a, b) => b.readingAt.isAfter(a.readingAt) ? b : a);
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
    String deviceId,
    MeterDeviceUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        UtilitiesApiPaths.device(deviceId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterDeviceOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteDevice(String deviceId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        UtilitiesApiPaths.device(deviceId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Advanced Analytics ───────────────────────────────────────────────────────

  Future<MeterStatsOut> fetchMeterStats(
    String meterId, {
    StatsQuery? query,
    CancelToken? cancelToken,
  }) async {
    final params = <String, dynamic>{};
    final q = query;
    if (q != null) {
      if (q.granularity != null) {
        params['granularity'] = switch (q.granularity!) {
          // Backend buckets on daily|weekly|monthly|quarterly|yearly; any
          // other value yields one point per reading.
          StatsGranularity.day => 'daily',
          StatsGranularity.week => 'weekly',
          StatsGranularity.month => 'monthly',
          StatsGranularity.quarter => 'quarterly',
          StatsGranularity.year => 'yearly',
        };
      }
      if (q.from != null) params['from'] = _dayStart(q.from!);
      if (q.to != null) params['to'] = _dayEnd(q.to!);
      if (q.compare != null) params['compare'] = q.compare;
    }
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.meterStats(meterId),
        queryParameters: params.isNotEmpty ? params : null,
        cancelToken: cancelToken,
      ),
    );
    return MeterStatsOut.fromJson(response.data ?? const {});
  }

  // ─── Prepayments ──────────────────────────────────────────────────────────────

  Future<List<PrepaymentAdjustmentOut>> fetchPrepayments(
    String contractId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        UtilitiesApiPaths.prepayments(contractId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(PrepaymentAdjustmentOut.fromJson)
        .toList(growable: false);
  }

  Future<PrepaymentAdjustmentOut> createPrepayment(
    String contractId,
    PrepaymentAdjustmentCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        UtilitiesApiPaths.prepayments(contractId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return PrepaymentAdjustmentOut.fromJson(response.data ?? const {});
  }

  Future<void> deletePrepayment(
    String prepaymentId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        UtilitiesApiPaths.prepayment(prepaymentId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<PrepaymentAdjustmentOut> patchPrepayment(
    String prepaymentId,
    PrepaymentAdjustmentUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        UtilitiesApiPaths.prepayment(prepaymentId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return PrepaymentAdjustmentOut.fromJson(response.data ?? const {});
  }

  // ─── Payments ─────────────────────────────────────────────────────────────────

  Future<List<MeterPaymentOut>> fetchPayments(
    String contractId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        UtilitiesApiPaths.payments(contractId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MeterPaymentOut.fromJson)
        .toList(growable: false);
  }

  Future<MeterPaymentOut> createPayment(
    String contractId,
    MeterPaymentCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        UtilitiesApiPaths.payments(contractId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterPaymentOut.fromJson(response.data ?? const {});
  }

  Future<void> deletePayment(
    String paymentId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        UtilitiesApiPaths.payment(paymentId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<MeterPaymentOut> patchPayment(
    String paymentId,
    MeterPaymentUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        UtilitiesApiPaths.payment(paymentId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterPaymentOut.fromJson(response.data ?? const {});
  }

  // ─── Readings (PATCH + CSV) ───────────────────────────────────────────────────

  Future<MeterReadingOut> patchReading(
    String meterId,
    String readingId,
    MeterReadingUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        UtilitiesApiPaths.reading(meterId, readingId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MeterReadingOut.fromJson(response.data ?? const {});
  }

  /// GET /readings/csv. Streams binary, writes to a temp file, then shares it
  /// via SharePlus. Returns the absolute path to the generated file.
  Future<String> exportReadingsCsv(
    String meterId, {
    DateTime? from,
    DateTime? to,
    CancelToken? cancelToken,
  }) async {
    // The server rejects spans over 2 years; clamp [from] so long-lived
    // meters still export their most recent 2 years.
    final end = to ?? DateTime.now();
    final earliest = DateTime(end.year, end.month, end.day - 728);
    final start = from == null || from.isBefore(earliest) ? earliest : from;
    final params = <String, dynamic>{
      'from': _dayStart(start),
      'to': _dayEnd(end),
    };
    final response = await _guard(
      () => _dio.get<List<int>>(
        UtilitiesApiPaths.readingsCsv(meterId),
        queryParameters: params.isNotEmpty ? params : null,
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    final bytes = Uint8List.fromList(response.data ?? const <int>[]);
    final dir = await getTemporaryDirectory();
    final ts = DateTime.now().millisecondsSinceEpoch;
    final file = File('${dir.path}/readings_${meterId}_$ts.csv');
    await file.writeAsBytes(bytes, flush: true);
    await Share.shareXFiles([
      XFile(file.path, mimeType: 'text/csv'),
    ], subject: 'Meter Readings');
    return file.path;
  }

  /// POST /readings/import. Caller is expected to chunk into ≤ 1000 rows per
  /// request (server hard-cap; defensive on the client).
  Future<ImportReadingsResult> importReadings(
    String meterId,
    List<ImportReadingRow> rows, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        UtilitiesApiPaths.readingsImport(meterId),
        data: {'readings': rows.map((r) => r.toJson()).toList(growable: false)},
        cancelToken: cancelToken,
      ),
    );
    return ImportReadingsResult.fromJson(response.data ?? const {});
  }

  // ─── Ingest (X-API-Key auth) ──────────────────────────────────────────────────

  /// POST /utilities/ingest. API-key auth via `X-API-Key` header — distinct
  /// from session JWT. Idempotent on `(meter_id, external_id, type)` within
  /// a ±30s window.
  Future<IngestResponse> ingestReadings(
    List<IngestReadingItem> items, {
    required String apiKey,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        UtilitiesApiPaths.ingest,
        data: {
          'readings': items.map((r) => r.toJson()).toList(growable: false),
        },
        options: Options(headers: {'X-API-Key': apiKey}),
        cancelToken: cancelToken,
      ),
    );
    return IngestResponse.fromJson(response.data ?? const {});
  }

  /// Local midnight of [d]'s calendar day, as an RFC 3339 UTC instant.
  static String _dayStart(DateTime d) {
    final l = d.toLocal();
    return apiDateTime(DateTime(l.year, l.month, l.day));
  }

  /// Last second of [d]'s local calendar day, so ranges include today.
  static String _dayEnd(DateTime d) {
    final l = d.toLocal();
    return apiDateTime(DateTime(l.year, l.month, l.day, 23, 59, 59));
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
