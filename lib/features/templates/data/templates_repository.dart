import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart';

/// True for the 422 the server answers when a chosen location or tag is not
/// (or no longer) in the collection (TPL1–TPL4).
bool isStaleTemplateReference(Object error) =>
    error is ValidationException &&
    error.fieldErrors.keys.any(
      const {
        'defaultLocationId',
        'defaultTagIds',
        'locationId',
        'tagIds',
      }.contains,
    );

final templatesRepositoryProvider = Provider<TemplatesRepository>((ref) {
  return TemplatesRepository(ref.watch(dioProvider));
});

class TemplatesRepository {
  const TemplatesRepository(this._dio);

  final Dio _dio;

  Future<TemplatesPage> fetchTemplates({
    int page = 1,
    int pageSize = 25,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        ItemsApiPaths.templates,
        cancelToken: cancelToken,
      ),
    );
    final list = response.data ?? const [];
    final items = list
        .whereType<Map<String, dynamic>>()
        .map(ItemTemplateSummary.fromJson)
        .toList();
    return TemplatesPage(
      items: items,
      total: items.length,
      page: 1,
      pageSize: items.length,
    );
  }

  Future<ItemTemplateOut> fetchTemplate(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.template(id),
        cancelToken: cancelToken,
      ),
    );
    return ItemTemplateOut.fromJson(response.data ?? const {});
  }

  Future<ItemTemplateOut> createTemplate(
    TemplateCreateBody body, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.templates,
        data: body.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ItemTemplateOut.fromJson(response.data ?? const {});
  }

  Future<ItemTemplateOut> updateTemplate(
    String id,
    TemplateUpdateBody body, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ItemsApiPaths.template(id),
        data: body.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ItemTemplateOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTemplate(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        ItemsApiPaths.template(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// `POST /templates/{id}/duplicate` copies the template atomically under
  /// [name], including tags the GET would drop (TPL5).
  Future<ItemTemplateOut> duplicateTemplate(
    String id, {
    required String name,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.templateDuplicate(id),
        data: {'name': name},
        cancelToken: cancelToken,
      ),
    );
    return ItemTemplateOut.fromJson(response.data ?? const {});
  }

  /// `POST /templates/{id}/create-item`. The backend requires [name] and
  /// [locationId]; quantity, tags and the template's other defaults come from
  /// the template unless given here.
  Future<ItemSummary> createItemFromTemplate(
    String id, {
    required String name,
    required String locationId,
    String description = '',
    List<String> tagIds = const [],
    int? quantity,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.templateCreateItem(id),
        data: {
          'name': name,
          'description': description,
          'locationId': locationId,
          'tagIds': tagIds,
          'quantity': ?quantity,
        },
        cancelToken: cancelToken,
      ),
    );
    return ItemSummary.fromJson(response.data ?? const {});
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[TemplatesRepository] request failed',
      );
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }
      throw ApiErrorMapper.map(error);
    }
  }
}
