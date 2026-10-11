// Wardrobe transfer repository (Wave 6) — staged import (paste/barcode/url/
// spreadsheet), synchronous CSV export, and owner share create/list/revoke.
//
// Every method is authenticated and owner-gated per import.md/export.md/
// shares.md. The public viewer side lives in
// `wardrobe_public_share_repository.dart` on a standalone unauthenticated
// Dio — never reuse this repository's authenticated Dio for public routes.

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_transfer_models.dart';

final wardrobeTransferRepositoryProvider = Provider<WardrobeTransferRepository>(
  (ref) => WardrobeTransferRepository(ref.watch(dioProvider)),
);

class WardrobeTransferRepository {
  const WardrobeTransferRepository(this._dio);

  final Dio _dio;

  // ─── Import ───────────────────────────────────────────────────────────

  Future<WardrobeImportCapabilities> capabilities({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.importCapabilities,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeImportCapabilities.fromResponse(response.data ?? const {});
  }

  Future<WardrobeImportPreview> stagePaste(
    String text, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.importPaste,
        data: {'text': text},
        cancelToken: cancelToken,
      ),
    );
    return WardrobeImportPreview.fromJson(response.data ?? const {});
  }

  Future<WardrobeImportPreview> stageBarcode(
    String ean, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.importBarcode,
        data: {'ean': ean},
        cancelToken: cancelToken,
      ),
    );
    return WardrobeImportPreview.fromJson(response.data ?? const {});
  }

  /// A failed/blocked fetch is still a 200 with a zero `source_id` and
  /// `url_diagnostics.outcome` explaining why — not a thrown exception.
  Future<WardrobeImportPreview> stageUrl(
    String url, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.importUrl,
        data: {'url': url},
        cancelToken: cancelToken,
      ),
    );
    return WardrobeImportPreview.fromJson(response.data ?? const {});
  }

  Future<WardrobeImportPreview> preview(
    String sourceId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.importPreview(sourceId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeImportPreview.fromJson(response.data ?? const {});
  }

  /// Only `ean`/`sku` decisions are actually persisted to the item by the
  /// backend — see import.md. Returns the (possibly newly-created) item id.
  Future<String> apply(
    String sourceId,
    List<WardrobeImportDecision> decisions, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.importApply,
        data: {
          'source_id': sourceId,
          'decisions': decisions.map((d) => d.toJson()).toList(),
        },
        cancelToken: cancelToken,
      ),
    );
    return (response.data ?? const {})['item_id'] as String? ?? '';
  }

  /// Hard-deletes the staged source; a later preview 404s.
  Future<void> reject(String sourceId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        WardrobeApiPaths.importReject,
        data: {'source_id': sourceId},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Multipart `file` + `meta` JSON. Commits immediately — there is no
  /// preview step for spreadsheet rows (see import.md).
  Future<WardrobeSpreadsheetResult> importSpreadsheet(
    List<int> fileBytes,
    String filename, {
    required Map<String, String> mapping,
    required bool hasHeader,
    String? sourceRef,
    CancelToken? cancelToken,
  }) async {
    final meta = jsonEncode({
      'mapping': mapping,
      'has_header': hasHeader,
      'source_ref': sourceRef ?? filename,
    });
    final form = FormData.fromMap({
      'file': MultipartFile.fromBytes(fileBytes, filename: filename),
      'meta': meta,
    });
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.importSpreadsheet,
        data: form,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSpreadsheetResult.fromJson(response.data ?? const {});
  }

  // ─── Export ───────────────────────────────────────────────────────────

  /// Streams the CSV export straight to [savePath] — never buffers the
  /// whole body in memory. Cells are already formula-escaped server-side
  /// (see export.md); bytes are written through unmodified.
  Future<File> exportCsvToFile(
    String savePath, {
    CancelToken? cancelToken,
  }) async {
    try {
      await _dio.download(
        WardrobeApiPaths.export,
        savePath,
        data: const {'format': 'csv', 'filters': <String, dynamic>{}},
        options: Options(
          method: 'POST',
          responseType: ResponseType.bytes,
          headers: const {'Accept': 'text/csv'},
        ),
        cancelToken: cancelToken,
      );
      return File(savePath);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[WardrobeTransferRepository] export failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }

  // ─── Sharing (owner) ──────────────────────────────────────────────────

  Future<WardrobeShare> createShare(
    WardrobeShareCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.shares,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeShare.fromJson(response.data ?? const {});
  }

  Future<List<WardrobeShare>> listShares({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.shares,
        cancelToken: cancelToken,
      ),
    );
    final raw =
        (response.data ?? const {})['shares'] as List<dynamic>? ?? const [];
    return raw
        .map((e) => WardrobeShare.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> revokeShare(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        WardrobeApiPaths.share(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[WardrobeTransferRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
