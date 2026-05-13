import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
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
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
