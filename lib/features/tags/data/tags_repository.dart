import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/tag_models.dart';

final tagsRepositoryProvider = Provider<TagsRepository>((ref) {
  return TagsRepository(ref.watch(dioProvider));
});

class TagsRepository {
  const TagsRepository(this._dio);

  final Dio _dio;

  Future<List<InventoryTag>> fetchTags({CancelToken? cancelToken}) async {
    final response = await _guard(
      () =>
          _dio.get<List<dynamic>>(ItemsApiPaths.tags, cancelToken: cancelToken),
    );

    return (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(InventoryTag.fromJson)
        .toList(growable: false);
  }

  Future<InventoryTag> createTag(
    TagCreateInput input, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        ItemsApiPaths.tags,
        data: {
          'name': input.name,
          'description': input.description,
          'color': input.color,
        },
        cancelToken: cancelToken,
      ),
    );

    return InventoryTag.fromJson(response.data ?? const {});
  }

  Future<InventoryTag> updateTag(
    String id,
    TagUpdateInput input, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ItemsApiPaths.tag(id),
        data: {
          'name': input.name,
          'description': input.description,
          'color': input.color,
        },
        cancelToken: cancelToken,
      ),
    );

    return InventoryTag.fromJson(response.data ?? const {});
  }

  Future<InventoryTag> getTag(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.tag(id),
        cancelToken: cancelToken,
      ),
    );
    return InventoryTag.fromJson(response.data ?? const {});
  }

  Future<void> deleteTag(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(ItemsApiPaths.tag(id), cancelToken: cancelToken),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(error, error.stackTrace, '[TagsRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
