import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/auth_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/item_collection_match.dart';
import '../models/item_models.dart';

final itemsRepositoryProvider = Provider<ItemsRepository>((ref) {
  return ItemsRepository(ref.watch(dioProvider));
});

/// Backend default `max_file_upload` (`internal/sys/config`).
const int kItemAttachmentDefaultMaxBytes = 10 * 1024 * 1024;

/// The server's upload limit from `GET /status` → `maxUploadSizeMb` (IT15),
/// or the backend default when the server doesn't say.
final itemAttachmentMaxBytesProvider = FutureProvider<int>((ref) async {
  try {
    final response = await ref
        .watch(dioProvider)
        .get<Map<String, dynamic>>(AuthApiPaths.status);
    final mb = response.data?['maxUploadSizeMb'];
    if (mb is num && mb > 0) return (mb * 1024 * 1024).toInt();
  } catch (e) {
    printLog('[itemAttachmentMaxBytesProvider] $e');
  }
  return kItemAttachmentDefaultMaxBytes;
});

class ItemsRepository {
  const ItemsRepository(this._dio);

  final Dio _dio;

  Future<ItemsPage> fetchItems(
    ItemsQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.items,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );

    return ItemsPage.fromJson(response.data ?? const {});
  }

  Future<BulkEditResult> bulkEdit(
    BulkEditRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.itemsBulkEdit,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );

    return BulkEditResult.fromJson(response.data ?? const {});
  }

  Future<ItemDetail> fetchItem(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.item(id),
        cancelToken: cancelToken,
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<ItemSummary> createItem(
    ItemCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.items,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );

    return ItemSummary.fromJson(response.data ?? const {});
  }

  Future<ItemDetail> updateItem(
    String id,
    ItemUpdateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ItemsApiPaths.item(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<ItemDetail> patchItem(
    String id,
    ItemPatchRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        ItemsApiPaths.item(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<void> deleteItem(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(ItemsApiPaths.item(id), cancelToken: cancelToken),
    );
  }

  // Phase 12: Actions

  Future<ItemDetail> duplicateItem(
    String id,
    ItemDuplicateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.itemDuplicate(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ItemDetail.fromJson(response.data ?? const {});
  }

  /// `POST /templates/from-item/{id}` builds the template from the item on
  /// the server (IT13); the template is named after the item.
  Future<void> saveAsTemplate(String itemId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ItemsApiPaths.templateFromItem(itemId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<List<ItemPathEntry>> fetchItemPath(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ItemsApiPaths.itemPath(id),
        cancelToken: cancelToken,
      ),
    );

    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ItemPathEntry.fromJson)
        .toList(growable: false);
  }

  Future<Uint8List> fetchItemQrCode(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        ItemsApiPaths.itemQrCode(id),
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  Future<List<MaintenanceEntrySummary>> fetchItemMaintenance(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ItemsApiPaths.itemMaintenance(id),
        cancelToken: cancelToken,
      ),
    );

    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MaintenanceEntrySummary.fromJson)
        .toList(growable: false);
  }

  Future<ItemDetail> uploadAttachment(
    String itemId,
    ItemMediaUploadDraft draft, {
    CancelToken? cancelToken,
  }) async {
    final multipartFile = draft.bytes != null
        ? MultipartFile.fromBytes(draft.bytes!, filename: draft.name)
        : await MultipartFile.fromFile(draft.filePath, filename: draft.name);

    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.itemAttachments(itemId),
        data: FormData.fromMap({
          'file': multipartFile,
          'name': draft.name,
          'type': draft.type,
          'primary': draft.primary.toString(),
        }),
        cancelToken: cancelToken,
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<ItemDetail> updateAttachment(
    String itemId,
    String attachmentId,
    ItemAttachmentUpdateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ItemsApiPaths.itemAttachment(itemId, attachmentId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<void> deleteAttachment(
    String itemId,
    String attachmentId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        ItemsApiPaths.itemAttachment(itemId, attachmentId),
        cancelToken: cancelToken,
      ),
    );
  }

  // Phase 14: OCR

  /// `POST /ocr/receipt` with `{itemId, attachmentId}`: the server reads the
  /// stored attachment itself (IT13), no download + re-upload.
  Future<OcrReceiptResult> ocrReceipt(
    String itemId,
    String attachmentId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.ocrReceipt,
        data: {'itemId': itemId, 'attachmentId': attachmentId},
        cancelToken: cancelToken,
      ),
    );
    return OcrReceiptResult.fromJson(response.data ?? const {});
  }

  // Phase 15: Import / Export / Asset-ID lookup

  /// Imports a CSV (multipart field `csv`) and returns `{"count": n}`, the
  /// rows created or updated (IT7).
  Future<int> importItems(File csvFile, {CancelToken? cancelToken}) async {
    final multipartFile = await MultipartFile.fromFile(
      csvFile.path,
      filename: csvFile.path.split(Platform.pathSeparator).last,
    );
    final response = await _guard(
      () => _dio.post<dynamic>(
        ItemsApiPaths.itemsImport,
        data: FormData.fromMap({'csv': multipartFile}),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data;
    final count = data is Map ? data['count'] : null;
    return count is num ? count.toInt() : 0;
  }

  /// CSV export of [itemIds] (comma-separated), or every item when null.
  Future<Uint8List> exportItems({
    List<String>? itemIds,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        ItemsApiPaths.itemsExport,
        queryParameters: (itemIds != null && itemIds.isNotEmpty)
            ? {'itemIds': itemIds.join(',')}
            : null,
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  Future<List<String>> fetchCustomFieldNames({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ItemsApiPaths.itemsFields,
        cancelToken: cancelToken,
      ),
    );
    return (response.data ?? const <dynamic>[]).whereType<String>().toList(
      growable: false,
    );
  }

  /// Distinct values used for custom field [field] (the backend requires the
  /// `field` query param; without it every call was a 422).
  Future<List<String>> fetchCustomFieldValues(
    String field, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ItemsApiPaths.itemsFieldsValues,
        queryParameters: {'field': field},
        cancelToken: cancelToken,
      ),
    );
    return (response.data ?? const <dynamic>[]).whereType<String>().toList(
      growable: false,
    );
  }

  Future<ItemSummary?> getItemByAssetId(
    String assetId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.items,
        // Backend ignores `assetId`; it filters by asset only via `q=#<id>`.
        queryParameters: {'q': '#$assetId', 'page': 1, 'pageSize': 1},
        cancelToken: cancelToken,
      ),
    );
    final page = ItemsPage.fromJson(response.data ?? const {});
    return page.items.isNotEmpty ? page.items.first : null;
  }

  /// Direct asset-ID lookup via `GET /api/v1/assets/{id}`.
  /// Returns the paginated list of items that carry the given asset ID.
  Future<ItemsPage> fetchItemsByAssetId(
    String assetId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.asset(assetId),
        cancelToken: cancelToken,
      ),
    );
    return ItemsPage.fromJson(response.data ?? const {});
  }

  /// Collections of this user that hold item [id] (empty when none, or the
  /// item is unknown). For a scan that missed in the active collection.
  Future<List<ItemCollectionMatch>> locateItem(
    String id, {
    CancelToken? cancelToken,
  }) => _locate(ItemsApiPaths.itemLocate(id), cancelToken);

  /// Collections of this user with an item carrying [assetId] (asset ids are
  /// per collection, so several can match).
  Future<List<ItemCollectionMatch>> locateAsset(
    String assetId, {
    CancelToken? cancelToken,
  }) => _locate(ItemsApiPaths.assetLocate(assetId), cancelToken);

  Future<List<ItemCollectionMatch>> _locate(
    String path,
    CancelToken? cancelToken,
  ) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(path, cancelToken: cancelToken),
    );
    return [
      for (final e in response.data ?? const [])
        if (e is Map<String, dynamic>) ItemCollectionMatch.fromJson(e),
    ];
  }

  // Phase 11: Lending

  Future<List<LendingRecord>> fetchLendingRecords(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ItemsApiPaths.itemLending(itemId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(LendingRecord.fromJson)
        .toList(growable: false);
  }

  Future<LendingRecord> createLendingRecord(
    String itemId,
    LendingRecordCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.itemLending(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return LendingRecord.fromJson(response.data ?? const {});
  }

  Future<LendingRecord> markLendingReturned(
    String recordId,
    LendingReturnBody body, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        ItemsApiPaths.lendingReturn(recordId),
        data: body.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return LendingRecord.fromJson(response.data ?? const {});
  }

  Future<void> deleteLendingRecord(
    String recordId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        ItemsApiPaths.lending(recordId),
        cancelToken: cancelToken,
      ),
    );
  }

  // Phase 11: Activity

  Future<ActivityLogPage> fetchActivity(
    String itemId, {
    int page = 1,
    int pageSize = 25,
    String? eventType,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.itemActivity(itemId),
        queryParameters: <String, dynamic>{
          'page': page,
          'pageSize': pageSize,
          'eventType': eventType,
        }..removeWhere((_, v) => v == null),
        cancelToken: cancelToken,
      ),
    );
    return ActivityLogPage.fromJson(response.data ?? const {});
  }

  // Phase 11: Condition History

  Future<List<ConditionEntry>> fetchConditionEntries(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ItemsApiPaths.itemConditionEntries(itemId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ConditionEntry.fromJson)
        .toList(growable: false);
  }

  // Phase 11: Maintenance CRUD

  Future<MaintenanceEntrySummary> createMaintenanceEntry(
    String itemId,
    MaintenanceEntryCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.itemMaintenance(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<MaintenanceEntrySummary> updateMaintenanceEntry(
    String entryId,
    MaintenanceEntryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ItemsApiPaths.maintenance(entryId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<void> deleteMaintenanceEntry(
    String entryId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        ItemsApiPaths.maintenance(entryId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<List<int>>> downloadAttachment(
    String itemId,
    String attachmentId, {
    CancelToken? cancelToken,
  }) {
    return _guard(
      () => _dio.get<List<int>>(
        ItemsApiPaths.itemAttachment(itemId, attachmentId),
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
  }

  // Phase 116: Labelmaker, Barcode, QR code, Trash, Active Lending

  Future<Uint8List> fetchAssetLabel(
    String assetId, {
    bool print = false,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        ItemsApiPaths.labelmakerAsset(assetId),
        queryParameters: print ? {'print': true} : null,
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  /// Product lookup. The backend reads the code from `productEAN` (`data`
  /// was dropped → 422) and answers 204 with no body when nothing matched.
  Future<List<BarcodeProduct>> searchFromBarcode(
    String data, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        ItemsApiPaths.barcodeSearch,
        queryParameters: {'productEAN': data},
        cancelToken: cancelToken,
      ),
    );
    final body = response.data;
    if (body is! List) return const <BarcodeProduct>[];
    return body
        .whereType<Map<String, dynamic>>()
        .map(BarcodeProduct.fromJson)
        .toList(growable: false);
  }

  Future<Uint8List> fetchQrCode(String data, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        ItemsApiPaths.qrcode,
        queryParameters: {'data': data},
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  /// `GET /trash/items` → `{items, page, pageSize, total}` (IT2). Without
  /// `pageSize` the server returns every trashed item in one page.
  Future<TrashItemsResult> fetchTrashItems({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.trashItems,
        cancelToken: cancelToken,
      ),
    );
    return TrashItemsResult.fromJson(response.data ?? const {});
  }

  /// `DELETE /trash/items` permanently deletes everything in the trash and
  /// returns how many items went (IT3).
  Future<int> purgeTrash({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        ItemsApiPaths.trashItems,
        cancelToken: cancelToken,
      ),
    );
    final deleted = response.data?['deleted'];
    return deleted is num ? deleted.toInt() : 0;
  }

  Future<void> permanentlyDeleteTrashItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        ItemsApiPaths.trashItemPermanent(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> restoreTrashItem(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ItemsApiPaths.trashItemRestore(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<ActiveLendingResponse> fetchActiveLendingCount({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.lendingActiveCount,
        cancelToken: cancelToken,
      ),
    );
    return ActiveLendingResponse.fromJson(response.data ?? const {});
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(error, error.stackTrace, '[ItemsRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
