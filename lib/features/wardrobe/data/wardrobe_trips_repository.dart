// Wardrobe trips & packing repository (Phase 5).
//
// Manages trip planning, pack list items, packing states, warning evaluations,
// and finding dismissals.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_secondary_models.dart';

final wardrobeTripsRepositoryProvider = Provider<WardrobeTripsRepository>((
  ref,
) {
  return WardrobeTripsRepository(ref.watch(dioProvider));
});

const int wardrobeTripsPageSize = 50;

class WardrobeTripsRepository {
  const WardrobeTripsRepository(this._dio);

  final Dio _dio;

  Future<WardrobeTrip> createTrip(
    WardrobeTripWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.trips,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeTrip.fromJson(response.data ?? const {});
  }

  /// `GET /trips` pages with `limit` (1..200) / `offset`; the response's
  /// `has_more` says whether another page follows.
  Future<WardrobeTripsListResponse> fetchTrips({
    int limit = wardrobeTripsPageSize,
    int offset = 0,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.trips,
        queryParameters: {'limit': limit, 'offset': offset},
        cancelToken: cancelToken,
      ),
    );
    return WardrobeTripsListResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeTripDetailResponse> fetchTrip(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.trip(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeTripDetailResponse.fromJson(response.data ?? const {});
  }

  /// `PUT /trips/{id}` is a full replace: both dates are required
  /// (`YYYY-MM-DD`) and every other field is overwritten (an empty string
  /// clears it), so callers always send the complete trip.
  Future<WardrobeTrip> updateTrip(
    String id,
    WardrobeTripWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.trip(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeTrip.fromJson(response.data ?? const {});
  }

  Future<WardrobeTripDeleteResponse> deleteTrip(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.trip(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeTripDeleteResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobePackListItem> addPackItem(
    String tripId,
    WardrobeAddPackItemRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.tripItems(tripId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePackListItem.fromJson(response.data ?? const {});
  }

  Future<WardrobePackItemDeleteResponse> removePackItem(
    String tripId,
    String packItemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.tripItem(tripId, packItemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePackItemDeleteResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobePackListItem> updatePackItemState(
    String tripId,
    String packItemId,
    WardrobeUpdatePackItemStateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        WardrobeApiPaths.tripItemState(tripId, packItemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePackListItem.fromJson(response.data ?? const {});
  }

  Future<List<WardrobePackListItem>> addItemsFromLook(
    String tripId,
    WardrobeAddFromLookRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<List<dynamic>>(
        WardrobeApiPaths.tripItemsFromLook(tripId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    final rawList = response.data ?? const [];
    return rawList
        .whereType<Map<String, dynamic>>()
        .map(WardrobePackListItem.fromJson)
        .toList(growable: false);
  }

  Future<WardrobeEvaluateTripResponse> evaluateWarnings(
    String tripId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.tripWarnings(tripId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeEvaluateTripResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeDismissFindingResponse> dismissFinding(
    String tripId,
    WardrobeDismissFindingRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.tripWarningsDismiss(tripId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeDismissFindingResponse.fromJson(response.data ?? const {});
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[WardrobeTripsRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
