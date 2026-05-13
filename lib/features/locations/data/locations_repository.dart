import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/location_models.dart';

final locationsRepositoryProvider = Provider<LocationsRepository>((ref) {
  return LocationsRepository(ref.read(dioProvider));
});

class LocationsRepository {
  const LocationsRepository(this._dio);

  final Dio _dio;

  Future<List<LocationTreeNode>> fetchLocationTree() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/locations/tree',
        queryParameters: const {'withItems': true},
      ),
    );

    final nodes = (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(LocationTreeApiNode.fromJson)
        .toList(growable: false);

    return normalizeLocationTree(nodes);
  }

  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/locations',
        queryParameters: filterChildren ? const {'filterChildren': true} : null,
      ),
    );

    return (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(LocationSummary.fromJson)
        .toList(growable: false);
  }

  Future<LocationSummary> createLocation(LocationCreateInput input) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/locations',
        data: {
          'name': input.name,
          'description': input.description,
          'parentId': input.parentId,
        },
      ),
    );

    return LocationSummary.fromJson(response.data ?? const {});
  }

  Future<LocationSummary> updateLocation(
    String id,
    LocationUpdateInput input,
  ) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/locations/$id',
        data: {
          'name': input.name,
          'description': input.description,
          'parentId': input.parentId,
        },
      ),
    );

    return LocationSummary.fromJson(response.data ?? const {});
  }

  Future<void> deleteLocation(String id) async {
    await _guard(() => _dio.delete<void>('/api/v1/locations/$id'));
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
