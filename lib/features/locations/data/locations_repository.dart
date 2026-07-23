import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/locations_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/location_models.dart';

final locationsRepositoryProvider = Provider<LocationsRepository>((ref) {
  return LocationsRepository(ref.watch(dioProvider));
});

class LocationsRepository {
  const LocationsRepository(this._dio);

  final Dio _dio;

  Future<List<LocationTreeNode>> fetchLocationTree({
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        LocationsApiPaths.locationsTree,
        queryParameters: _catalogQuery(
          withItems: true,
          itemTypes: itemTypes,
          assignedModules: assignedModules,
        ),
        cancelToken: cancelToken,
      ),
    );

    final nodes = (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(LocationTreeApiNode.fromJson)
        .toList(growable: false);

    return normalizeLocationTree(nodes);
  }

  Future<LocationSummary> getLocation(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        LocationsApiPaths.location(id),
        cancelToken: cancelToken,
      ),
    );
    return LocationSummary.fromJson(response.data ?? const {});
  }

  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        LocationsApiPaths.locations,
        queryParameters: _catalogQuery(
          filterChildren: filterChildren,
          itemTypes: itemTypes,
          assignedModules: assignedModules,
        ),
        cancelToken: cancelToken,
      ),
    );

    return (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(LocationSummary.fromJson)
        .toList(growable: false);
  }

  Future<LocationCatalog> fetchCatalog({
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _guard(
        () => _dio.get<Map<String, dynamic>>(
          LocationsApiPaths.locationsCatalog,
          cancelToken: cancelToken,
        ),
      );
      return LocationCatalog.fromJson(response.data ?? const {});
    } on NotFoundException {
      return LocationCatalog.empty();
    }
  }

  Future<LocationSummary> createLocation(
    LocationCreateInput input, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        LocationsApiPaths.locations,
        data: {
          'name': input.name,
          'description': input.description,
          'parentId': input.parentId,
          'itemTypes': input.itemTypes,
          'assignedModules': input.assignedModules,
        },
        cancelToken: cancelToken,
      ),
    );

    return LocationSummary.fromJson(response.data ?? const {});
  }

  Future<LocationSummary> updateLocation(
    String id,
    LocationUpdateInput input, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        LocationsApiPaths.location(id),
        data: {
          'name': input.name,
          'description': input.description,
          'parentId': input.parentId,
          'itemTypes': input.itemTypes,
          'assignedModules': input.assignedModules,
        },
        cancelToken: cancelToken,
      ),
    );

    return LocationSummary.fromJson(response.data ?? const {});
  }

  Future<void> deleteLocation(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        LocationsApiPaths.location(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<FloorPlan?> fetchFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _guard(
        () => _dio.get<Map<String, dynamic>>(
          LocationsApiPaths.floorPlan(locationId),
          cancelToken: cancelToken,
        ),
      );
      return FloorPlan.fromJson(response.data ?? const {});
    } on NotFoundException {
      return null;
    }
  }

  Future<FloorPlan> uploadFloorPlan(
    String locationId,
    String filePath, {
    CancelToken? cancelToken,
  }) async {
    final multipartFile = await MultipartFile.fromFile(
      filePath,
      filename: filePath.split('/').last,
    );
    final response = await _dio.post<Map<String, dynamic>>(
      LocationsApiPaths.floorPlan(locationId),
      data: FormData.fromMap({'file': multipartFile}),
      cancelToken: cancelToken,
      options: Options(contentType: 'multipart/form-data'),
    );
    return FloorPlan.fromJson(response.data ?? const {});
  }

  Future<void> updateFloorPlanMarkers(
    String locationId,
    List<FloorPlanMarker> markers, {
    CancelToken? cancelToken,
  }) async {
    // ponytail: marker PUT response shape varies (204 / partial). Controller
    // already holds the full FloorPlan in state and the exact marker list it
    // just sent, so it builds the new state locally — no response parsing.
    await _guard(
      () => _dio.put<void>(
        LocationsApiPaths.floorPlanMarkers(locationId),
        data: {'markers': markers.map((m) => m.toJson()).toList()},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> deleteFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        LocationsApiPaths.floorPlan(locationId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[LocationsRepository] request failed',
      );
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }

  Map<String, dynamic> _catalogQuery({
    bool filterChildren = false,
    bool withItems = false,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) {
    final query = <String, dynamic>{};
    if (filterChildren) query['filterChildren'] = true;
    if (withItems) query['withItems'] = true;
    if (itemTypes.isNotEmpty) query['itemTypes'] = itemTypes.join(',');
    if (assignedModules.isNotEmpty) {
      query['assignedModules'] = assignedModules.join(',');
    }
    return query;
  }
}
