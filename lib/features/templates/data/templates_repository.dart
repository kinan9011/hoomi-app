import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart';

final templatesRepositoryProvider = Provider<TemplatesRepository>((ref) {
  return TemplatesRepository(ref.read(dioProvider));
});

class TemplatesRepository {
  const TemplatesRepository(this._dio);

  final Dio _dio;

  Future<TemplatesPage> fetchTemplates({
    int page = 1,
    int pageSize = 25,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/templates',
      ),
    );
    final list = response.data ?? const [];
    final items = list
        .whereType<Map<String, dynamic>>()
        .map(ItemTemplateSummary.fromJson)
        .toList();
    return TemplatesPage(items: items, total: items.length, page: 1, pageSize: items.length);
  }

  Future<ItemTemplateOut> fetchTemplate(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/templates/$id'),
    );
    return ItemTemplateOut.fromJson(response.data ?? const {});
  }

  Future<ItemTemplateOut> createTemplate(TemplateCreateBody body) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/templates',
        data: body.toJson(),
      ),
    );
    return ItemTemplateOut.fromJson(response.data ?? const {});
  }

  Future<ItemTemplateOut> updateTemplate(
    String id,
    TemplateUpdateBody body,
  ) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/templates/$id',
        data: body.toJson(),
      ),
    );
    return ItemTemplateOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTemplate(String id) async {
    await _guard(() => _dio.delete<void>('/api/v1/templates/$id'));
  }

  Future<void> duplicateTemplate(String id) async {
    await _guard(
      () => _dio.post<void>('/api/v1/templates/$id/duplicate'),
    );
  }

  /// Creates an item from this template. Passing [locationId] assigns the new
  /// item to that location. Never sends `{'locationId': null}` — uses empty
  /// map when null (T-18-01 mitigation).
  Future<ItemSummary> createItemFromTemplate(
    String id, {
    String? locationId,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/templates/$id/create-item',
        data: locationId != null ? {'locationId': locationId} : const <String, dynamic>{},
      ),
    );
    return ItemSummary.fromJson(response.data ?? const {});
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[TemplatesRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }
      throw ApiErrorMapper.map(error);
    }
  }
}
