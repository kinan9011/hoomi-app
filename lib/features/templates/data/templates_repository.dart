import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart';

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

  // ⚠ INVENTED: POST /api/v1/templates/{id}/duplicate is not in the swagger spec.
  Future<void> duplicateTemplate(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ItemsApiPaths.templateDuplicate(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Creates an item from this template. Passing [locationId] assigns the new
  /// item to that location. Never sends `{'locationId': null}` — uses empty
  /// map when null (T-18-01 mitigation).
  Future<ItemSummary> createItemFromTemplate(
    String id, {
    String? locationId,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.templateCreateItem(id),
        data: locationId != null
            ? {'locationId': locationId}
            : const <String, dynamic>{},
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
