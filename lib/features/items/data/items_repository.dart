import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/item_models.dart';

final itemsRepositoryProvider = Provider<ItemsRepository>((ref) {
  return ItemsRepository(ref.read(dioProvider));
});

class ItemsRepository {
  const ItemsRepository(this._dio);

  final Dio _dio;

  Future<ItemsPage> fetchItems(ItemsQuery query) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/items',
        queryParameters: query.toQueryParameters(),
      ),
    );

    return ItemsPage.fromJson(response.data ?? const {});
  }

  Future<BulkEditResult> bulkEdit(BulkEditRequest request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/items/bulk-edit',
        data: request.toJson(),
      ),
    );

    return BulkEditResult.fromJson(response.data ?? const {});
  }

  Future<ItemDetail> fetchItem(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/items/$id'),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<ItemSummary> createItem(ItemCreateRequest request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/items',
        data: request.toJson(),
      ),
    );

    return ItemSummary.fromJson(response.data ?? const {});
  }

  Future<ItemDetail> updateItem(String id, ItemUpdateRequest request) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/items/$id',
        data: request.toJson(),
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<ItemDetail> patchItem(String id, ItemPatchRequest request) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        '/api/v1/items/$id',
        data: request.toJson(),
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<void> deleteItem(String id) async {
    await _guard(() => _dio.delete<void>('/api/v1/items/$id'));
  }

  // Phase 12: Actions

  Future<ItemDetail> duplicateItem(String id, ItemDuplicateRequest request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/items/$id/duplicate',
        data: request.toJson(),
      ),
    );
    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<void> saveAsTemplate(String itemId) async {
    await _guard(
      () => _dio.post<void>(
        '/api/v1/templates',
        data: {'itemId': itemId},
      ),
    );
  }

  Future<List<ItemPathEntry>> fetchItemPath(String id) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/items/$id/path'),
    );

    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ItemPathEntry.fromJson)
        .toList(growable: false);
  }

  Future<List<MaintenanceEntrySummary>> fetchItemMaintenance(String id) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/items/$id/maintenance'),
    );

    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MaintenanceEntrySummary.fromJson)
        .toList(growable: false);
  }

  Future<ItemDetail> uploadAttachment(
    String itemId,
    ItemMediaUploadDraft draft,
  ) async {
    final multipartFile = draft.bytes != null
        ? MultipartFile.fromBytes(draft.bytes!, filename: draft.name)
        : await MultipartFile.fromFile(draft.filePath, filename: draft.name);

    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/items/$itemId/attachments',
        data: FormData.fromMap({
          'file': multipartFile,
          'name': draft.name,
          'type': draft.type,
          'primary': draft.primary.toString(),
        }),
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<ItemDetail> updateAttachment(
    String itemId,
    String attachmentId,
    ItemAttachmentUpdateRequest request,
  ) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/items/$itemId/attachments/$attachmentId',
        data: request.toJson(),
      ),
    );

    return ItemDetail.fromJson(response.data ?? const {});
  }

  Future<void> deleteAttachment(String itemId, String attachmentId) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/items/$itemId/attachments/$attachmentId'),
    );
  }

  // Phase 14: OCR

  Future<OcrReceiptResult> ocrReceipt(
    String itemId,
    String attachmentId,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/ocr/receipt',
        data: {'itemId': itemId, 'attachmentId': attachmentId},
      ),
    );
    return OcrReceiptResult.fromJson(response.data ?? const {});
  }

  // Phase 15: Import / Export / Asset-ID lookup

  Future<int> importItems(File csvFile) async {
    final multipartFile = await MultipartFile.fromFile(
      csvFile.path,
      filename: csvFile.path.split('/').last,
    );
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/items/import',
        data: FormData.fromMap({'file': multipartFile}),
      ),
    );
    return (response.data?['count'] as int?) ?? 0;
  }

  Future<Uint8List> exportItems({List<String>? itemIds}) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        '/api/v1/items/export',
        queryParameters: (itemIds != null && itemIds.isNotEmpty)
            ? {'itemIds': itemIds.join(',')}
            : null,
        options: Options(responseType: ResponseType.bytes),
      ),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  Future<List<String>> fetchCustomFieldNames() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/items/fields'),
    );
    return (response.data ?? const <dynamic>[])
        .whereType<String>()
        .toList(growable: false);
  }

  Future<ItemSummary?> getItemByAssetId(String assetId) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/items',
        queryParameters: {'assetId': assetId, 'pageSize': 1},
      ),
    );
    final page = ItemsPage.fromJson(response.data ?? const {});
    return page.items.isNotEmpty ? page.items.first : null;
  }

  // Phase 11: Lending

  Future<List<LendingRecord>> fetchLendingRecords(String itemId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/items/$itemId/lending'),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(LendingRecord.fromJson)
        .toList(growable: false);
  }

  Future<LendingRecord> createLendingRecord(
    String itemId,
    LendingRecordCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/items/$itemId/lending',
        data: request.toJson(),
      ),
    );
    return LendingRecord.fromJson(response.data ?? const {});
  }

  Future<LendingRecord> markLendingReturned(
    String recordId,
    LendingReturnBody body,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        '/api/v1/lending/$recordId/return',
        data: body.toJson(),
      ),
    );
    return LendingRecord.fromJson(response.data ?? const {});
  }

  Future<void> deleteLendingRecord(String recordId) async {
    await _guard(() => _dio.delete<void>('/api/v1/lending/$recordId'));
  }

  // Phase 11: Activity

  Future<ActivityLogPage> fetchActivity(
    String itemId, {
    int page = 1,
    int pageSize = 25,
    String? eventType,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/items/$itemId/activity',
        queryParameters: <String, dynamic>{
          'page': page,
          'pageSize': pageSize,
          'eventType': eventType,
        }..removeWhere((_, v) => v == null),
      ),
    );
    return ActivityLogPage.fromJson(response.data ?? const {});
  }

  // Phase 42: Move History

  Future<ItemMovesPage> fetchMoveHistory(
    String itemId, {
    String? cursor,
    int limit = 25,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/items/$itemId/moves',
        queryParameters: <String, dynamic>{
          'limit': limit,
          'cursor': cursor,
        }..removeWhere((_, v) => v == null),
      ),
    );
    return ItemMovesPage.fromJson(response.data ?? const {});
  }

  // Phase 11: Condition History

  Future<List<ConditionEntry>> fetchConditionEntries(String itemId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/items/$itemId/condition-entries'),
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
    MaintenanceEntryCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/items/$itemId/maintenance',
        data: request.toJson(),
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<MaintenanceEntrySummary> updateMaintenanceEntry(
    String entryId,
    MaintenanceEntryUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/maintenance/$entryId',
        data: request.toJson(),
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<void> deleteMaintenanceEntry(String entryId) async {
    await _guard(() => _dio.delete<void>('/api/v1/maintenance/$entryId'));
  }

  Future<Response<List<int>>> downloadAttachment(
    String itemId,
    String attachmentId,
  ) {
    return _guard(
      () => _dio.get<List<int>>(
        '/api/v1/items/$itemId/attachments/$attachmentId',
        options: Options(responseType: ResponseType.bytes),
      ),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[ItemsRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
