import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/locations_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/location_models.dart';

/// What happens to the items stored directly in a deleted location.
enum LocationItemsOnDelete { none, moveToParent, trash }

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

    // The server filters by itemTypes / assignedModules at every depth and
    // keeps the ancestors of matches.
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

  Future<LocationCatalog> fetchCatalog({CancelToken? cancelToken}) async {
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
          // Omitted = keep the stored description.
          if (input.description != null) 'description': input.description,
          'parentId': input.parentId,
          'itemTypes': input.itemTypes,
          'assignedModules': input.assignedModules,
        },
        cancelToken: cancelToken,
      ),
    );

    return LocationSummary.fromJson(response.data ?? const {});
  }

  /// Deletes a location. Sub-locations move to the top level. When it still
  /// holds items the server answers 409 `location_has_items` unless [items]
  /// says where they go.
  Future<void> deleteLocation(
    String id, {
    LocationItemsOnDelete items = LocationItemsOnDelete.none,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        LocationsApiPaths.location(id),
        queryParameters: switch (items) {
          LocationItemsOnDelete.none => null,
          LocationItemsOnDelete.moveToParent => {'moveItemsTo': 'parent'},
          LocationItemsOnDelete.trash => {'force': true},
        },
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

  /// Image extensions the backend accepts for floor plans
  /// (`HandleCreateFloorPlan` allowlist; HEIC is converted to JPEG there).
  /// Anything else is a 422.
  static const floorPlanExtensions = <String>{
    'jpg',
    'jpeg',
    'png',
    'gif',
    'webp',
    'heic',
    'heif',
  };

  /// Uploads (or replaces) the floor plan image. Replacing keeps the
  /// existing markers.
  ///
  /// [filename] overrides the name derived from [filePath]; the server
  /// validates the extension of the multipart filename, so pickers that
  /// return extension-less paths must pass the original name.
  Future<FloorPlan> uploadFloorPlan(
    String locationId,
    String filePath, {
    String? filename,
    CancelToken? cancelToken,
  }) async {
    final multipartFile = await MultipartFile.fromFile(
      filePath,
      filename: filename ?? filePath.split(RegExp(r'[/\\]')).last,
    );
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        LocationsApiPaths.floorPlan(locationId),
        data: FormData.fromMap({'file': multipartFile}),
        cancelToken: cancelToken,
      ),
    );
    return FloorPlan.fromJson(response.data ?? const {});
  }

  /// Replaces the markers (x/y as image fractions). Returns the saved plan
  /// (L2: 200 with the body); null if the server sent none (older 204).
  /// Invalid markers are a 422 [ValidationException].
  Future<FloorPlan?> updateFloorPlanMarkers(
    String locationId,
    List<FloorPlanMarker> markers, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Object?>(
        LocationsApiPaths.floorPlanMarkers(locationId),
        data: {
          'markers': markers.map((m) => m.toApiJson()).toList(),
          'units': 'fraction',
        },
        cancelToken: cancelToken,
      ),
    );
    final data = response.data;
    return data is Map<String, dynamic> && data.isNotEmpty
        ? FloorPlan.fromJson(data)
        : null;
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
