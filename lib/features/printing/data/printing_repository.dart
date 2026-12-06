import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/printing_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../exceptions.dart';
import '../models/printing_models.dart';

final printingRepositoryProvider = Provider<PrintingRepository>((ref) {
  return PrintingRepository(ref.watch(dioProvider));
});

/// Default page size for paginated list endpoints (matches typical mobile
/// page sizes used elsewhere in the app). Per divergence #14, spool jobs
/// need explicit `?limit=` to bound response size.
const int kPrintingDefaultPageSize = 50;

/// Client-side row cap for `batchCreateSpools`. The backend enforces the
/// same limit per item (count 1..50) and per request — defensive cap here
/// avoids a wasted round-trip on over-sized batches.
const int kBatchSpoolRowCap = 50;

class PrintingRepository {
  const PrintingRepository(this._dio);

  final Dio _dio;

  // ─── Filaments / Materials ──────────────────────────────────────────────────
  // Backend route is `/printing/materials/*`; Flutter types remain `Filament*`
  // for historical reasons (divergence #9). The path constants expose both
  // `materials` (canonical) and `filaments` (alias) so call sites can pick.

  Future<List<FilamentOut>> fetchFilaments({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.materials,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<FilamentOut>(
      response.data,
      FilamentOut.fromJson,
    );
  }

  Future<FilamentOut> createFilament(
    FilamentCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.materials,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FilamentOut.fromJson(response.data ?? const {});
  }

  Future<FilamentOut> fetchFilament(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.material(id),
        cancelToken: cancelToken,
      ),
    );
    return FilamentOut.fromJson(response.data ?? const {});
  }

  Future<FilamentOut> updateFilament(
    String id,
    FilamentUpdate request, {
    CancelToken? cancelToken,
  }) async {
    // PUT leaves omitted keys untouched (PRT6) but an empty map would wipe
    // `extraFields`; the form doesn't edit them, so leave the key out.
    final body = request.toJson();
    if (request.extraFields.isEmpty) body.remove('extraFields');
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.material(id),
        data: body,
        cancelToken: cancelToken,
      ),
    );
    return FilamentOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteFilament(String id, {CancelToken? cancelToken}) async {
    await _guard<void>(
      () => _dio.delete<void>(
        PrintingApiPaths.material(id),
        cancelToken: cancelToken,
      ),
      statusMap: {
        409: (response) {
          final raw = response.data;
          final message = raw is Map && raw['error'] is String
              ? raw['error'] as String
              : 'Filament has linked spools';
          return FilamentHasSpoolsException(message: message, details: raw);
        },
      },
    );
  }

  // ─── Manufacturers ─────────────────────────────────────────────────────────
  // Backend `repo_manufacturer.go`. List endpoint uses the standard
  // pagination envelope; single GET /manufacturers/{id} returns the full DTO.

  Future<List<ManufacturerOut>> fetchManufacturers({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.manufacturers,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<ManufacturerOut>(
      response.data,
      ManufacturerOut.fromJson,
    );
  }

  Future<ManufacturerOut> fetchManufacturer(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.manufacturer(id),
        cancelToken: cancelToken,
      ),
    );
    return ManufacturerOut.fromJson(response.data ?? const {});
  }

  Future<ManufacturerOut> createManufacturer(
    ManufacturerCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.manufacturers,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ManufacturerOut.fromJson(response.data ?? const {});
  }

  Future<ManufacturerOut> updateManufacturer(
    String id,
    ManufacturerUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.manufacturer(id),
        data: manufacturerUpdateToJson(request),
        cancelToken: cancelToken,
      ),
    );
    return ManufacturerOut.fromJson(response.data ?? const {});
  }

  /// DELETE a manufacturer by id. Maps HTTP 409 to
  /// [ManufacturerHasFilamentsException] when filaments still reference it
  /// (divergence #2).
  Future<void> deleteManufacturer(String id, {CancelToken? cancelToken}) async {
    await _guard<void>(
      () => _dio.delete<void>(
        PrintingApiPaths.manufacturer(id),
        cancelToken: cancelToken,
      ),
      statusMap: {
        409: (response) {
          final raw = response.data;
          final message = raw is Map && raw['error'] is String
              ? raw['error'] as String
              : 'Manufacturer has linked filaments';
          return ManufacturerHasFilamentsException(
            message: message,
            details: raw,
          );
        },
      },
    );
  }

  // ─── Spools ─────────────────────────────────────────────────────────────────

  Future<List<SpoolOut>> fetchSpools({
    bool? archived,
    CancelToken? cancelToken,
  }) async {
    // `all=true`: without it the backend pages at 50 (max 500) and every
    // spool past the first page silently vanished from the app.
    final queryParameters = <String, dynamic>{'all': true};
    if (archived != null) {
      queryParameters['archived'] = archived;
    }
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.spools,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<SpoolOut>(response.data, SpoolOut.fromJson);
  }

  Future<SpoolOut> createSpool(
    SpoolCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.spools,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  Future<List<SpoolOut>> fetchLowStockSpools({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.spoolsLow,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<SpoolOut>(response.data, SpoolOut.fromJson);
  }

  Future<SpoolOut> fetchSpool(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.spool(id),
        cancelToken: cancelToken,
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  /// PUT /spools/{id}. Routes the body through [spoolUpdateToJson] so the
  /// triple-state rules for `locationId` and `extraFields` apply (parallels
  /// PrinterUpdate.clearApiKey). Never call the auto-generated
  /// `SpoolUpdate.toJson` here.
  Future<SpoolOut> updateSpool(
    String id,
    SpoolUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.spool(id),
        data: spoolUpdateToJson(request),
        cancelToken: cancelToken,
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteSpool(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PrintingApiPaths.spool(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<SpoolOut> adjustSpoolWeight(
    String id,
    WeightAdjustment request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PrintingApiPaths.spoolAdjustWeight(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  /// POST /v1/printing/spools/{id}/use — atomic consumption by weight OR length.
  /// The DTO uses `includeIfNull: false` so the wire body contains only the
  /// supplied field (`{"useWeightG": X}` or `{"useLengthMm": X}`). The
  /// backend enforces "exactly one" via 422; surfaces as
  /// [ValidationException] from the ApiErrorMapper.
  Future<SpoolOut> useSpool(
    String id,
    SpoolUseRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.spoolUse(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  /// PUT /v1/printing/spools/{id}/measure — record a single gross scale
  /// reading. Server derives consumption from
  /// `(weightTotal - (gross - tare)) - weightUsed` and clamps ≥ 0.
  Future<SpoolOut> measureSpool(
    String id,
    SpoolMeasureRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.spoolMeasure(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }

  // ─── Print Jobs ─────────────────────────────────────────────────────────────

  /// List jobs for a spool. Defaults to 100 so the round-trip stays bounded
  /// (divergence #14: omitting `?limit=` returns ALL jobs for the spool —
  /// thousands of jobs on active spools block the response). Caller can pass
  /// a different [limit] or `null` to suppress.
  Future<List<PrintJobOut>> fetchSpoolJobs(
    String spoolId, {
    int? limit = 100,
    CancelToken? cancelToken,
  }) async {
    final queryParameters = limit != null
        ? <String, dynamic>{'limit': limit}
        : null;
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.spoolJobs(spoolId),
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<PrintJobOut>(
      response.data,
      PrintJobOut.fromJson,
    );
  }

  Future<PrintJobOut> createPrintJob(
    String spoolId,
    PrintJobCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.spoolJobs(spoolId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  Future<PrintJobOut> fetchPrintJob(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.printJob(id),
        cancelToken: cancelToken,
      ),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  Future<PrintJobOut> updatePrintJob(
    String id,
    PrintJobUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.printJob(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  Future<void> deletePrintJob(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PrintingApiPaths.printJob(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Stats & Analytics ──────────────────────────────────────────────────────

  Future<PrintingStats> fetchStats({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.stats,
        cancelToken: cancelToken,
      ),
    );
    return PrintingStats.fromJson(response.data ?? const {});
  }

  Future<AnalyticsSummary> fetchAnalyticsSummary({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.analyticsSummary,
        cancelToken: cancelToken,
      ),
    );
    return AnalyticsSummary.fromJson(response.data ?? const {});
  }

  /// GET /analytics/consumption?months=N. [months] is clamped client-side
  /// to the backend's accepted range of [1, 120] (divergence #23 — server
  /// returns 400 on out-of-range; we send a valid value to keep the round-trip
  /// cheap and the UX predictable).
  Future<ConsumptionResponse> fetchConsumption({
    int months = 6,
    CancelToken? cancelToken,
  }) async {
    final clamped = months < 1 ? 1 : (months > 120 ? 120 : months);
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.analyticsConsumption,
        queryParameters: {'months': clamped},
        cancelToken: cancelToken,
      ),
    );
    return ConsumptionResponse.fromJson(response.data ?? const {});
  }

  Future<BreakdownResponse> fetchBreakdown({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.analyticsBreakdown,
        cancelToken: cancelToken,
      ),
    );
    return BreakdownResponse.fromJson(response.data ?? const {});
  }

  /// Print-time aggregates by material + per-printer. Returns 200 OK with
  /// `byPrinter: []` if no printers exist (divergence #24).
  Future<TimeBreakdownResponse> fetchTimeBreakdown({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.analyticsTime,
        cancelToken: cancelToken,
      ),
    );
    return TimeBreakdownResponse.fromJson(response.data ?? const {});
  }

  /// Cost metrics per material family.
  Future<CostBreakdownResponse> fetchCostBreakdown({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.analyticsCosts,
        cancelToken: cancelToken,
      ),
    );
    return CostBreakdownResponse.fromJson(response.data ?? const {});
  }

  // ─── Label ──────────────────────────────────────────────────────────────────
  // docs/api/labels.md. Print trigger is a GET `?print=true` query on the
  // same `/labelmaker/spool/{id}` endpoint — no separate POST handler.

  /// GET /labelmaker/spool/{id}[?print=true] — PNG bytes for the spool
  /// label. When [print] is true the host's default printer receives the
  /// label and the response body is empty (still typed as bytes to keep the
  /// return shape uniform).
  Future<Uint8List> fetchSpoolLabel(
    String id, {
    bool print = false,
    CancelToken? cancelToken,
  }) async {
    final queryParameters = print ? <String, dynamic>{'print': 'true'} : null;
    final response = await _guard(
      () => _dio.get<List<int>>(
        PrintingApiPaths.spoolLabel(id),
        queryParameters: queryParameters,
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(response.data ?? const <int>[]);
  }

  /// GET /labelmaker/item/{id} — PNG bytes for a cross-module item label.
  Future<Uint8List> fetchItemLabel(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        PrintingApiPaths.itemLabel(id),
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(response.data ?? const <int>[]);
  }

  /// GET /labelmaker/asset/{id} — PNG bytes for a cross-module asset label.
  Future<Uint8List> fetchAssetLabel(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        PrintingApiPaths.assetLabel(id),
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(response.data ?? const <int>[]);
  }

  // ─── Extra Field Definitions (Phase 96) ────────────────────────────────────
  // docs/api/extra-field-defs.md. `entity` is one of
  // `manufacturer` | `filament` | `spool` (validated inline by the backend,
  // divergence #21). `choices` round-trip: server treats `"null"`, `""`,
  // `"[]"` as the empty array (divergence #22). The delete path returns
  // `{ "error": "..." }` 404 inline (divergence #25).

  /// GET /extra-field-defs?entity=spool — defensive against both bare list
  /// and `{items:[...]}` envelope shapes.
  Future<List<ExtraFieldDefOut>> fetchExtraFieldDefs({
    String? entity,
    CancelToken? cancelToken,
  }) async {
    final queryParameters = entity != null
        ? <String, dynamic>{'entity': entity}
        : null;
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.extraFieldDefs,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<ExtraFieldDefOut>(
      response.data,
      ExtraFieldDefOut.fromJson,
    );
  }

  /// POST /extra-field-defs — returns the full Out shape (id + timestamps).
  Future<ExtraFieldDefOut> createExtraFieldDef(
    ExtraFieldDefCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.extraFieldDefs,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ExtraFieldDefOut.fromJson(response.data ?? const {});
  }

  /// PUT /extra-field-defs/{id}. The wire body omits `entityType` because the
  /// backend rejects changes to that field (delete + recreate instead).
  Future<ExtraFieldDefOut> updateExtraFieldDef(
    String id,
    ExtraFieldDefUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.extraFieldDef(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ExtraFieldDefOut.fromJson(response.data ?? const {});
  }

  /// DELETE /extra-field-defs/{id}. 404 inline-error if the def is not in
  /// this group's data (divergence #25); caller inspects the AppException.
  Future<void> deleteExtraFieldDef(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _guard<void>(
      () => _dio.delete<void>(
        PrintingApiPaths.extraFieldDef(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Printers ───────────────────────────────────────────────────────────────
  // See docs/api/printers.md. The three-state apiKey (divergence #5) and
  // explicit clearActiveSpool (divergence #6) live in printerUpdateToJson —
  // updatePrinter routes the body through it, never through
  // request.toJson().

  /// GET /printers. Defensive against both shapes: a top-level array (current
  /// backend) and `{items: [...]}` (matches /spools /filaments wrappers).
  Future<List<PrinterOut>> fetchPrinters({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.printers,
        cancelToken: cancelToken,
      ),
    );
    final raw = response.data;
    final List<dynamic> data;
    if (raw is List) {
      data = raw;
    } else if (raw is Map && raw['items'] is List) {
      data = raw['items'] as List<dynamic>;
    } else {
      data = const <dynamic>[];
    }
    return data
        .whereType<Map<String, dynamic>>()
        .map(PrinterOut.fromJson)
        .toList(growable: false);
  }

  Future<PrinterOut> fetchPrinter(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.printer(id),
        cancelToken: cancelToken,
      ),
    );
    return PrinterOut.fromJson(response.data ?? const {});
  }

  Future<PrinterOut> createPrinter(
    PrinterCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.printers,
        data: printerCreateToJson(request),
        cancelToken: cancelToken,
      ),
    );
    return PrinterOut.fromJson(response.data ?? const {});
  }

  /// PUT /printers/{id}. Routes the body through [printerUpdateToJson] so
  /// the three-state apiKey and clearActiveSpool flags expand correctly
  /// (divergence #5 + #6). Never call PrinterUpdate.toJson here.
  Future<PrinterOut> updatePrinter(
    String id,
    PrinterUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.printer(id),
        data: printerUpdateToJson(request),
        cancelToken: cancelToken,
      ),
    );
    return PrinterOut.fromJson(response.data ?? const {});
  }

  Future<void> deletePrinter(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PrintingApiPaths.printer(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /printers/test — probe without save. Always returns HTTP 200;
  /// callers MUST inspect [PrinterTestResult.success] first
  /// (divergence #4). SSRF rejections carry a verbatim `message` like
  /// `"Invalid URL: host not allowed: localhost"`.
  Future<PrinterTestResult> testPrinterConnection({
    required String url,
    String? apiKey,
    PrinterKind kind = PrinterKind.moonraker,
    String? deviceSerial,
    CancelToken? cancelToken,
  }) async {
    final body = <String, dynamic>{'url': url, 'kind': kind.name};
    if (apiKey != null && apiKey.isNotEmpty) {
      body['apiKey'] = apiKey;
    }
    if (deviceSerial != null && deviceSerial.trim().isNotEmpty) {
      body['deviceSerial'] = deviceSerial.trim();
    }
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.printerTestProbe,
        data: body,
        cancelToken: cancelToken,
      ),
    );
    return PrinterTestResult.fromJson(response.data ?? const {});
  }

  /// POST /printers/{id}/test — re-test using the stored URL + key.
  /// Same success-first contract as [testPrinterConnection].
  Future<PrinterTestResult> testSavedPrinterConnection(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.printerTest(id),
        cancelToken: cancelToken,
      ),
    );
    return PrinterTestResult.fromJson(response.data ?? const {});
  }

  /// PUT /printers/{id}/toggle — preferred enable/disable path because
  /// it centralises the goroutine start/stop (divergence #7 + #19).
  Future<PrinterOut> togglePrinter(
    String id, {
    required bool enabled,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.printerToggle(id),
        data: {'enabled': enabled},
        cancelToken: cancelToken,
      ),
    );
    return PrinterOut.fromJson(response.data ?? const {});
  }

  // ─── Printer slots (Bambu AMS) ──────────────────────────────────────────────

  /// GET /printers/{id}/slots. Empty until Hoomi has connected to the printer;
  /// always `[]` for kinds without slots.
  Future<List<PrinterSlot>> fetchPrinterSlots(
    String printerId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.printerSlots(printerId),
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<PrinterSlot>(
      response.data,
      PrinterSlot.fromJson,
    );
  }

  /// PUT /printers/{id}/slots/{idx}. A null [spoolId] empties the slot.
  Future<PrinterSlot> assignPrinterSlot(
    String printerId,
    int slotIndex,
    String? spoolId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.printerSlot(printerId, slotIndex),
        data: <String, dynamic>{'spoolId': spoolId},
        cancelToken: cancelToken,
      ),
    );
    return PrinterSlot.fromJson(response.data ?? const {});
  }

  // ─── Pending usage + job review ─────────────────────────────────────────────

  /// GET /pending-usages — newest first, dismissed entries excluded.
  Future<List<PendingUsage>> fetchPendingUsages({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.pendingUsages,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<PendingUsage>(
      response.data,
      PendingUsage.fromJson,
    );
  }

  /// POST /pending-usages/{id}/assign → 201 PrintJob. The server converts
  /// units (g / resin ml / filament mm) and deducts from the spool.
  Future<PrintJobOut> assignPendingUsage(
    String id,
    String spoolId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.pendingUsageAssign(id),
        data: <String, dynamic>{'spoolId': spoolId},
        cancelToken: cancelToken,
      ),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  /// DELETE /pending-usages/{id} — hides the entry for good.
  Future<void> dismissPendingUsage(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        PrintingApiPaths.pendingUsage(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// GET /jobs/review — auto-charged jobs carrying a `reviewReason`.
  Future<List<PrintJobOut>> fetchJobsNeedingReview({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.jobsReview,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<PrintJobOut>(
      response.data,
      PrintJobOut.fromJson,
    );
  }

  /// POST /jobs/{id}/confirm — clears the review flag, weight untouched.
  Future<PrintJobOut> confirmJob(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.printJobConfirm(id),
        data: const <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  /// POST /jobs/{id}/reassign — moves the job and its weight to [spoolId].
  Future<PrintJobOut> reassignJob(
    String id,
    String spoolId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.printJobReassign(id),
        data: <String, dynamic>{'spoolId': spoolId},
        cancelToken: cancelToken,
      ),
    );
    return PrintJobOut.fromJson(response.data ?? const {});
  }

  // ─── External Catalog (Phase 152) ──────────────────────────────────────────
  // docs/api/external-catalog.md (flutter-handoff-v1.3.md § Phase 22). The
  // browse endpoint returns the standard `{items, total, page, pageSize,
  // totalPages}` envelope; the import endpoint accepts `{externalId, ...}`
  // with optional name/material/density/diameter/colors overrides (D-08:
  // omitted when equal to catalog defaults). Both go through `_guard`, so
  // 422 surfaces as `ValidationException` and 404 as `NotFoundException` via
  // `ApiErrorMapper`.

  /// GET /external/filaments?q=&page=&limit=&sourceId=&material=...&color=.
  /// All filters forwarded only when non-empty to keep the wire tidy; defaults
  /// to page 1, limit 20 (D-03). Accepts both the standard envelope and a
  /// bare list (defensive against older backends).
  Future<ExternalFilamentPage> browseCatalog({
    String? q,
    int page = 1,
    int limit = 20,
    String? sourceId,
    String? material,
    String? manufacturer,
    double? diameter,
    double? densityMin,
    double? densityMax,
    String? color,
    CancelToken? cancelToken,
  }) async {
    final query = <String, dynamic>{'page': page, 'limit': limit};
    void putIfNotEmpty(String key, String? value) {
      if (value != null && value.isNotEmpty) query[key] = value;
    }

    void putIfNotNull(String key, Object? value) {
      if (value != null) query[key] = value;
    }

    putIfNotEmpty('q', q);
    putIfNotEmpty('sourceId', sourceId);
    putIfNotEmpty('material', material);
    putIfNotEmpty('manufacturer', manufacturer);
    putIfNotNull('diameter', diameter);
    putIfNotNull('densityMin', densityMin);
    putIfNotNull('densityMax', densityMax);
    putIfNotEmpty('color', color);

    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.externalFilaments,
        queryParameters: query,
        cancelToken: cancelToken,
      ),
    );
    final raw = response.data;
    if (raw is Map<String, dynamic>) {
      final map = Map<String, dynamic>.from(raw);
      if (!map.containsKey('items')) {
        map['items'] = map['data'] ?? map['filaments'] ?? map['results'] ?? [];
      }
      // Normalise legacy / snake_case keys the freezed `ExternalFilament`
      // parser expects. Note: the backend sends BOTH `id` (catalog DB row
      // UUID) and `externalId` (upstream SKU like `3dxtech_asa_*`) — these
      // must stay distinct; see `ExternalFilament.externalId` doc.
      if (map['items'] is List) {
        map['items'] = (map['items'] as List)
            .map((rawItem) {
              if (rawItem is! Map) return rawItem;
              final item = Map<String, dynamic>.from(rawItem);
              if (!item.containsKey('manufacturer') &&
                  item.containsKey('manufacturerName')) {
                item['manufacturer'] = item['manufacturerName'];
              }
              if (!item.containsKey('sourceId') &&
                  item.containsKey('source_id')) {
                item['sourceId'] = item['source_id'];
              }
              if (!item.containsKey('sourceKind') &&
                  item.containsKey('source_kind')) {
                item['sourceKind'] = item['source_kind'];
              }
              return item;
            })
            .toList(growable: false);
      }
      return ExternalFilamentPage.fromJson(map);
    }
    final items = _parseListOrEnvelope<ExternalFilament>(raw, (json) {
      final map = Map<String, dynamic>.from(json);
      if (!map.containsKey('manufacturer') &&
          map.containsKey('manufacturerName')) {
        map['manufacturer'] = map['manufacturerName'];
      }
      if (!map.containsKey('sourceId') && map.containsKey('source_id')) {
        map['sourceId'] = map['source_id'];
      }
      if (!map.containsKey('sourceKind') && map.containsKey('source_kind')) {
        map['sourceKind'] = map['source_kind'];
      }
      return ExternalFilament.fromJson(map);
    });
    return ExternalFilamentPage(
      items: items,
      total: items.length,
      page: page,
      pageSize: limit,
      totalPages: items.isEmpty ? 0 : 1,
    );
  }

  /// GET /external/filaments/facets — aggregate facet counts for the same
  /// filter set as [browseCatalog]. Vue parity (`getCatalogFacets`).
  Future<CatalogFacets> fetchCatalogFacets({
    String? sourceId,
    String? material,
    String? manufacturer,
    double? diameter,
    double? densityMin,
    double? densityMax,
    String? color,
    CancelToken? cancelToken,
  }) async {
    final query = <String, dynamic>{};
    void putIfNotEmpty(String key, String? value) {
      if (value != null && value.isNotEmpty) query[key] = value;
    }

    void putIfNotNull(String key, Object? value) {
      if (value != null) query[key] = value;
    }

    putIfNotEmpty('sourceId', sourceId);
    putIfNotEmpty('material', material);
    putIfNotEmpty('manufacturer', manufacturer);
    putIfNotNull('diameter', diameter);
    putIfNotNull('densityMin', densityMin);
    putIfNotNull('densityMax', densityMax);
    putIfNotEmpty('color', color);

    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.externalFacets,
        queryParameters: query.isEmpty ? null : query,
        cancelToken: cancelToken,
      ),
    );
    return CatalogFacets.fromJson(response.data ?? const {});
  }

  /// POST /external/filaments/{externalId}/import with the overrides body.
  /// The Vue frontend sends only the overrides — the backend reads the id
  /// from the URL path. Overrides omit fields that match the catalog
  /// defaults (D-08). Returns the freshly-imported [FilamentOut] so the
  /// import sheet can open the existing edit surface.
  ///
  /// When [sourceId] is supplied (e.g. captured from the browse row), it is
  /// forwarded as `?sourceId=` so the backend can locate the entry by the
  /// (group, source, externalId) tuple. Omitting it falls back to the
  /// backend's "first enabled source" default — legacy behavior.
  Future<FilamentOut> importCatalogEntry(
    String externalId,
    ExternalFilamentImportRequest overrides, {
    String? sourceId,
    CancelToken? cancelToken,
  }) async {
    final body = externalFilamentImportToJson(overrides);
    final queryParameters = sourceId != null && sourceId.isNotEmpty
        ? <String, dynamic>{'sourceId': sourceId}
        : null;
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.importExternalFilament(externalId),
        data: body,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
      ),
      // Name clash: 409 `{code: filament_name_conflict, existing, candidate}`.
      statusMap: {409: (r) => _mapFilamentNameConflict(r, externalId)},
    );
    return FilamentOut.fromJson(response.data ?? const {});
  }

  Future<CatalogSyncResult> syncExternalCatalog({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.externalSync,
        cancelToken: cancelToken,
      ),
    );
    return CatalogSyncResult.fromJson(response.data ?? const {});
  }

  Future<CatalogPreview> previewExternalJson(
    String url, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.externalJsonPreview,
        data: {'url': url},
        cancelToken: cancelToken,
      ),
    );
    return CatalogPreview.fromJson(response.data ?? const {});
  }

  Future<CatalogBulkImportResult> bulkImportCatalog(
    List<CatalogCandidate> items, {
    CancelToken? cancelToken,
  }) async {
    if (items.isEmpty || items.length > 100) {
      throw ArgumentError.value(
        items.length,
        'items',
        'must contain 1 to 100 items',
      );
    }
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.externalBulkImport,
        data: {'items': items.map((item) => item.toJson()).toList()},
        cancelToken: cancelToken,
      ),
    );
    return CatalogBulkImportResult.fromJson(response.data ?? const {});
  }

  /// POST /external/filaments/bulk-resolve with the per-conflict
  /// [resolutions] (Vue parity). Same response shape as
  /// [bulkImportCatalog] — including the `conflicts` list for any rows that
  /// still could not be resolved.
  Future<CatalogBulkImportResult> bulkResolveExternalFilaments(
    List<ConflictResolutionOut> resolutions, {
    CancelToken? cancelToken,
  }) async {
    if (resolutions.isEmpty || resolutions.length > 100) {
      throw ArgumentError.value(
        resolutions.length,
        'resolutions',
        'must contain 1 to 100 items',
      );
    }
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.externalBulkResolve,
        data: {'resolutions': resolutions.map((r) => r.toJson()).toList()},
        cancelToken: cancelToken,
      ),
    );
    return CatalogBulkImportResult.fromJson(response.data ?? const {});
  }

  // ─── Catalog Sources (Vue parity) ──────────────────────────────────────────

  /// GET /catalog/sources — list all (or enabled-only) sources for the
  /// current group. Defaults to page 1, limit 100 to match the Vue screen.
  Future<List<CatalogSource>> listCatalogSources({
    bool? enabledOnly,
    int page = 1,
    int limit = 100,
    CancelToken? cancelToken,
  }) async {
    final query = <String, dynamic>{'page': page, 'limit': limit};
    if (enabledOnly != null) query['enabledOnly'] = enabledOnly.toString();
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.catalogSources,
        queryParameters: query,
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<CatalogSource>(
      response.data,
      CatalogSource.fromJson,
    );
  }

  /// POST /catalog/sources.
  Future<CatalogSource> createCatalogSource(
    CatalogSourceCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.catalogSources,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return CatalogSource.fromJson(response.data ?? const {});
  }

  /// PUT /catalog/sources/{id}. Vue sends only the patched fields (Partial).
  Future<CatalogSource> updateCatalogSource(
    String id,
    CatalogSourceUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.catalogSourceById(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return CatalogSource.fromJson(response.data ?? const {});
  }

  /// DELETE /catalog/sources/{id}.
  Future<void> deleteCatalogSource(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _guard<void>(
      () => _dio.delete<void>(
        PrintingApiPaths.catalogSourceById(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /catalog/sources/{id}/refresh — re-sync the source now. Vue sends
  /// `{id}` in the body even though the id is in the URL (kept for parity).
  Future<CatalogSyncResult> refreshCatalogSource(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.catalogSourceRefresh(id),
        data: {'id': id},
        cancelToken: cancelToken,
      ),
    );
    return CatalogSyncResult.fromJson(response.data ?? const {});
  }

  // docs/api/label-presets.md (flutter-handoff-v1.3.md § Phase 23). All five
  // methods route through `_guard` so 422 surfaces as ValidationException and
  // 404 as NotFoundException via ApiErrorMapper. Group-scoped authorization
  // is enforced server-side; the client does not send a groupId.

  /// GET /label-presets?page=&limit=. Defensive against both bare list and
  /// `{items:[...]}` envelope shapes via `_parseListOrEnvelope`.
  Future<List<LabelPreset>> fetchLabelPresets({
    int page = 1,
    int limit = 50,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.labelPresets,
        queryParameters: <String, dynamic>{'page': page, 'limit': limit},
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<LabelPreset>(
      response.data,
      LabelPreset.fromJson,
    );
  }

  /// GET /label-presets/{id}.
  Future<LabelPreset> fetchLabelPreset(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.labelPresetById(id),
        cancelToken: cancelToken,
      ),
    );
    return LabelPreset.fromJson(response.data ?? const {});
  }

  /// POST /label-presets. Width/height are emitted only when the caller
  /// supplied them — backend rejects `paperSize=custom` without dims (422).
  Future<LabelPreset> createLabelPreset(
    LabelPresetCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.labelPresets,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return LabelPreset.fromJson(response.data ?? const {});
  }

  /// PUT /label-presets/{id}. Full-replacement semantics; `widthMm` /
  /// `heightMm` are nullable to allow clearing.
  Future<LabelPreset> updateLabelPreset(
    String id,
    LabelPresetUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.labelPresetById(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return LabelPreset.fromJson(response.data ?? const {});
  }

  /// DELETE /label-presets/{id}.
  Future<void> deleteLabelPreset(String id, {CancelToken? cancelToken}) async {
    await _guard<void>(
      () => _dio.delete<void>(
        PrintingApiPaths.labelPresetById(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Settings + Dashboard-config (Phase 90) ───────────────────────────────
  // docs/api/settings.md + docs/api/dashboard-config.md. PUT body uses the
  // auto-generated freezed serializer; null fields are emitted as JSON null,
  // which the backend treats as "keep" for SettingsUpdate
  // (repo_settings.go:94-115) and as "drop" for DashboardConfigUpdate (full
  // replace, dashboard-config.md "Cross-cutting rules #2").

  /// GET /settings — returns the per-group settings row, or defaults when no
  /// row exists yet.
  Future<SettingsOut> fetchSettings({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.settings,
        cancelToken: cancelToken,
      ),
    );
    return SettingsOut.fromJson(response.data ?? const {});
  }

  /// PUT /settings — partial update (omitted fields kept). Returns the full
  /// updated row.
  Future<SettingsOut> updateSettings(
    SettingsUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.settings,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SettingsOut.fromJson(response.data ?? const {});
  }

  /// GET /dashboard-config — returns the caller's per-user widget layout, or
  /// the 7-widget defaults when no row exists yet.
  Future<DashboardConfigOut> fetchDashboardConfig({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.dashboardConfig,
        cancelToken: cancelToken,
      ),
    );
    return DashboardConfigOut.fromJson(response.data ?? const {});
  }

  /// PUT /dashboard-config — full replace (server stores whatever is sent,
  /// minimum 1 widget). Returns the persisted config.
  Future<DashboardConfigOut> updateDashboardConfig(
    DashboardConfigUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PrintingApiPaths.dashboardConfig,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return DashboardConfigOut.fromJson(response.data ?? const {});
  }

  // ─── Spool Weight History + Bulk + Batch (Phase 91) ───────────────────────
  // docs/api/weight-history.md + docs/api/backup-and-bulk.md
  // (spools/bulk, spools/batch). Divergence #1: bulk `delete` returning
  // `affected=0` for foreign IDs is by design — caller reconciles by
  // re-listing; see also `bulkDeleteSpools` below.

  /// GET /spools/{id}/weight-history?page=&limit= — newest first.
  /// Backend returns the standard pagination envelope (`{items:[...],total,...}`),
  /// not the legacy `{entries:[...]}` shape the prior client parsed. The
  /// envelope helper handles both, but in practice only the new shape will
  /// come over the wire (post-95). Limit is server-clamped to 1..200; we
  /// default to [kPrintingDefaultPageSize] (50) and the screen requests 20.
  Future<List<WeightHistoryEntry>> fetchSpoolWeightHistory(
    String spoolId, {
    int page = 1,
    int limit = kPrintingDefaultPageSize,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        PrintingApiPaths.spoolWeightHistory(spoolId),
        queryParameters: <String, dynamic>{'page': page, 'limit': limit},
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<WeightHistoryEntry>(
      response.data,
      WeightHistoryEntry.fromJson,
    );
  }

  /// POST /spools/bulk with `{action: 'delete', ids}` — returns
  /// `{affected: N}`. Foreign IDs silently count as 0 (divergence #1).
  Future<BulkOperationResult> bulkDeleteSpools(
    List<String> ids, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.spoolsBulk,
        data: BulkSpoolRequest(action: 'delete', ids: ids).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return BulkOperationResult.fromJson(response.data ?? const {});
  }

  /// POST /spools/bulk with `{action: 'archive' | 'unarchive', ids}`.
  /// Same response shape as [bulkDeleteSpools] (`affected` / `requested`).
  Future<BulkOperationResult> bulkUpdateSpools(
    String action,
    List<String> ids, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.spoolsBulk,
        data: BulkSpoolRequest(action: action, ids: ids).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return BulkOperationResult.fromJson(response.data ?? const {});
  }

  /// POST /spools/batch with a **flat array** of [SpoolBatchCreate] items,
  /// each carrying `count 1..50` (server hard-cap — divergence not yet
  /// numbered; defensive on the client). Wraps each [SpoolCreate] via
  /// `withCount(1)` and asserts the caller didn't exceed 50 rows.
  Future<List<SpoolOut>> batchCreateSpools(
    List<SpoolCreate> spools, {
    CancelToken? cancelToken,
  }) async {
    if (spools.length > kBatchSpoolRowCap) {
      throw ArgumentError(
        'batchCreateSpools: ${spools.length} rows exceeds cap of $kBatchSpoolRowCap',
      );
    }
    final items = spools.map((s) => s.withCount(1)).toList(growable: false);
    final response = await _guard(
      () => _dio.post<dynamic>(
        PrintingApiPaths.spoolsBatch,
        data: items.map((i) => i.toJson()).toList(growable: false),
        cancelToken: cancelToken,
      ),
    );
    return _parseListOrEnvelope<SpoolOut>(response.data, SpoolOut.fromJson);
  }

  // ─── Backup (Phase 92) ─────────────────────────────────────────────────────
  // docs/api/backup-and-bulk.md. Divergences #10 (informational imported
  // count), #11 (25 MiB cap — caller enforces client-side), #12 (merge
  // strategy, silent dedup by UUID).

  /// GET /backup/export. Returns the consolidated JSON envelope. The
  /// individual entity arrays stay as `dynamic` per the contract — the
  /// server uses snake_case backup DTOs (not the camelCase REST DTOs).
  Future<BackupExportResponse> exportBackup({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PrintingApiPaths.backupExport,
        cancelToken: cancelToken,
      ),
    );
    return BackupExportResponse.fromJson(response.data ?? const {});
  }

  /// POST /backup/import. [bytes] must be a valid JSON payload ≤ 25 MiB
  /// (divergence #11). The returned `imported` count is a
  /// pre/post snapshot diff, not an exact count of inserts (divergence
  /// #10) — surface it as "approximately N items merged".
  Future<BackupImportResult> importBackup(
    List<int> bytes, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PrintingApiPaths.backupImport,
        data: bytes,
        options: Options(
          contentType: 'application/json',
          responseType: ResponseType.json,
        ),
        cancelToken: cancelToken,
      ),
    );
    return BackupImportResult.fromJson(response.data ?? const {});
  }

  // ─── Envelope Parser ────────────────────────────────────────────────────────

  /// Ponytail: backend list endpoints mix two wire shapes — some return a
  /// bare JSON array, others a `{items: [...], total?, page?, pageSize?}`
  /// envelope. This helper accepts both and returns the inner list typed
  /// via [fromJson]. Bad shapes (null, Map without `items`, etc.) resolve
  /// to an empty list rather than throwing — matches the existing behaviour
  /// of the raw `List<dynamic>` decoders.
  List<T> _parseListOrEnvelope<T>(
    Object? data,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(fromJson)
          .toList(growable: false);
    }
    if (data is Map) {
      final map = data as Map<String, dynamic>;
      final items =
          map['items'] ?? map['data'] ?? map['filaments'] ?? map['results'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(fromJson)
            .toList(growable: false);
      }
    }
    return const [];
  }

  // ─── Guard ──────────────────────────────────────────────────────────────────

  /// Builds a [FilamentNameConflictException] from a body that looks like
  /// `{error, candidate, existing}`. Falls back to a generic [ConflictException]
  /// when the body shape is missing or malformed — keeps the caller honest
  /// instead of swallowing the failure.
  AppException _mapFilamentNameConflict(
    Response<dynamic> response,
    String externalId,
  ) {
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final candidateRaw = body['candidate'];
      final existingRaw = body['existing'];
      final externalIdRaw = body['externalId'];
      if (candidateRaw is Map<String, dynamic> &&
          existingRaw is Map<String, dynamic>) {
        try {
          return FilamentNameConflictException(
            message: (body['error'] as String?) ?? 'filament name conflict',
            externalId: (externalIdRaw as String?) ?? externalId,
            candidate: CatalogCandidate.fromJson(candidateRaw),
            existing: FilamentOut.fromJson(existingRaw),
            details: body,
          );
        } catch (_) {
          // fall through to generic 409
        }
      }
    }
    return ConflictException(
      message: (body is Map<String, dynamic> && body['error'] is String)
          ? body['error'] as String
          : 'filament name conflict',
      details: body,
    );
  }

  Future<Response<T>> _guard<T>(
    Future<Response<T>> Function() request, {
    Map<int, AppException? Function(Response<dynamic> response)> statusMap =
        const {},
  }) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[PrintingRepository] request failed',
      );
      // If a per-status override is registered, use it instead of the default mapper.
      final response = error.response;
      final builder = response == null ? null : statusMap[response.statusCode];
      final mapped = builder?.call(response!);
      if (mapped != null) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
