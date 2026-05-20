import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/tag_models.dart';

final tagsRepositoryProvider = Provider<TagsRepository>((ref) {
  return TagsRepository(ref.read(dioProvider));
});

class TagsRepository {
  const TagsRepository(this._dio);

  final Dio _dio;

  Future<List<InventoryTag>> fetchTags() async {
    final response = await _guard(() => _dio.get<List<dynamic>>('/api/v1/tags'));

    return (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(InventoryTag.fromJson)
        .toList(growable: false);
  }

  Future<InventoryTag> createTag(TagCreateInput input) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/tags',
        data: {
          'name': input.name,
          'description': input.description,
          'color': input.color,
        },
      ),
    );

    return InventoryTag.fromJson(response.data ?? const {});
  }

  Future<InventoryTag> updateTag(String id, TagUpdateInput input) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/tags/$id',
        data: {
          'name': input.name,
          'description': input.description,
          'color': input.color,
        },
      ),
    );

    return InventoryTag.fromJson(response.data ?? const {});
  }

  Future<InventoryTag> getTag(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/tags/$id'),
    );
    return InventoryTag.fromJson(response.data ?? const {});
  }

  Future<void> deleteTag(String id) async {
    await _guard(() => _dio.delete<void>('/api/v1/tags/$id'));
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[TagsRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
