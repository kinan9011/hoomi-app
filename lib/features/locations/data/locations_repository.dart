import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/location_models.dart';

final locationsRepositoryProvider = Provider<LocationsRepository>((ref) {
  return LocationsRepository(ref.read(dioProvider));
});

class LocationsRepository {
  const LocationsRepository(this._dio);

  final Dio _dio;

  Future<List<LocationTreeNode>> fetchLocationTree({bool withItems = false}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/locations/tree',
        queryParameters: withItems ? const {'withItems': true} : null,
      ),
    );

    final nodes = (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(LocationTreeApiNode.fromJson)
        .toList(growable: false);

    return normalizeLocationTree(nodes);
  }

  Future<LocationSummary> getLocation(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/locations/$id'),
    );
    return LocationSummary.fromJson(response.data ?? const {});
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

  Future<FloorPlan?> fetchFloorPlan(String locationId) async {
    try {
      final response = await _guard(
        () => _dio.get<Map<String, dynamic>>(
          '/api/v1/locations/$locationId/floor-plan',
        ),
      );
      return FloorPlan.fromJson(response.data ?? const {});
    } on NotFoundException {
      return null;
    }
  }

  Future<FloorPlan> uploadFloorPlan(String locationId, String filePath) async {
    final multipartFile = await MultipartFile.fromFile(
      filePath,
      filename: filePath.split('/').last,
    );
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/locations/$locationId/floor-plan',
        data: FormData.fromMap({'file': multipartFile}),
      ),
    );
    return FloorPlan.fromJson(response.data ?? const {});
  }

  Future<FloorPlan> updateFloorPlanMarkers(
    String locationId,
    List<FloorPlanMarker> markers,
  ) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/locations/$locationId/floor-plan/markers',
        data: {'markers': markers.map((m) => m.toJson()).toList()},
      ),
    );
    return FloorPlan.fromJson(response.data ?? const {});
  }

  Future<void> deleteFloorPlan(String locationId) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/locations/$locationId/floor-plan'),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[LocationsRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
