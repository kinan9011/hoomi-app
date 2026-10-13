import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/scan_result.dart';
import 'scan_payload.dart';

final scannerControllerProvider = Provider<ScannerController>((ref) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  // watch (not read) so a collection switch that rebuilds the repository
  // also rebuilds the controller instead of keeping a stale instance.
  return ScannerController(ref.watch(itemsRepositoryProvider), cancelToken);
});

/// Resolves a scanned/typed value to something the app can open.
///
/// Every lookup is scoped to the active collection by the X-Tenant header the
/// Dio interceptors attach, so a label from another collection resolves to
/// [ScanResultType.unavailable] rather than leaking data.
class ScannerController {
  const ScannerController(this._repository, this._cancelToken);

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  Future<ScanResult> processRawValue(String rawValue) async {
    final payload = ScanPayload.parse(rawValue);
    final raw = rawValue.trim();

    switch (payload.kind) {
      case ScanPayloadKind.unknown:
        return ScanResult.unknown(raw.isEmpty ? null : raw);
      case ScanPayloadKind.spool:
        return ScanResult.spoolMatch(payload.value);
      case ScanPayloadKind.location:
        return ScanResult.locationMatch(payload.value);
      case ScanPayloadKind.item:
        return _guard(raw, onMissing: ScanResult.unavailable(raw), () async {
          final item = await _repository.fetchItem(
            payload.value,
            cancelToken: _cancelToken,
          );
          return ScanResult.hoomiMatch(item.id);
        });
      case ScanPayloadKind.assetId:
        return _guard(raw, onMissing: ScanResult.unavailable(raw), () async {
          // GET /api/v1/assets/{id} — tenant-scoped, 200 + empty list when
          // nothing in this collection carries the asset ID.
          final page = await _repository.fetchItemsByAssetId(
            payload.value,
            cancelToken: _cancelToken,
          );
          if (page.items.isEmpty) return ScanResult.unavailable(raw);
          return ScanResult.hoomiMatch(page.items.first.id);
        });
      case ScanPayloadKind.barcode:
        return _guard(raw, onMissing: ScanResult.notFound(raw), () async {
          final page = await _repository.fetchItems(
            ItemsQuery(search: payload.value, pageSize: 50),
            cancelToken: _cancelToken,
          );
          final code = _normalizeBarcode(payload.value);
          for (final item in page.items) {
            final barcode = item.barcode;
            if (barcode != null && _normalizeBarcode(barcode) == code) {
              return ScanResult.barcodeMatch(item.id, raw);
            }
          }
          return ScanResult.notFound(raw);
        });
    }
  }

  Future<ScanResult> _guard(
    String raw,
    Future<ScanResult> Function() lookup, {
    required ScanResult onMissing,
  }) async {
    try {
      return await lookup();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) rethrow;
      printLog('[ScannerController] lookup failed: $e');
      return e.response?.statusCode == 404
          ? onMissing
          : ScanResult.lookupFailed(raw);
    } on NotFoundException {
      return onMissing;
    } on ForbiddenException {
      // Wrong collection / no items:view permission — same UX as missing.
      return onMissing;
    } on ValidationException {
      return onMissing;
    } catch (e) {
      printLog('[ScannerController] lookup failed: $e');
      return ScanResult.lookupFailed(raw);
    }
  }

  static String _normalizeBarcode(String value) =>
      value.replaceAll(RegExp(r'[\s-]'), '').toUpperCase();
}
