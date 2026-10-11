// Wardrobe resale repository (Phase 5).
//
// Manages resale listing lifecycle (draft, listed, price reductions, below-floor
// confirmation, sold, unmark, delist), photos, and platform description previews.

import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_secondary_models.dart';

final wardrobeResaleRepositoryProvider = Provider<WardrobeResaleRepository>((
  ref,
) {
  return WardrobeResaleRepository(ref.watch(dioProvider));
});

class WardrobeResaleRepository {
  const WardrobeResaleRepository(this._dio);

  final Dio _dio;

  Future<WardrobeResaleGetListingResponse> fetchListing(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemResale(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeResaleGetListingResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeResaleListing> createListing(
    String itemId,
    WardrobeResaleCreateListingRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemResale(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeResaleListing.fromJson(response.data ?? const {});
  }

  Future<WardrobeResaleListing> updateListing(
    String itemId,
    WardrobeResaleUpdateListingRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.itemResale(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeResaleListing.fromJson(response.data ?? const {});
  }

  Future<WardrobeResaleListing> delist(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.itemResale(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeResaleListing.fromJson(response.data ?? const {});
  }

  Future<WardrobeResalePriceEvent> reducePrice(
    String itemId,
    WardrobeResaleReducePriceRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemResaleReduce(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeResalePriceEvent.fromJson(response.data ?? const {});
  }

  /// POST /wardrobe/items/{id}/resale/sold.
  /// If below floor, returns 200 with `warnings: [below_floor]` so the user
  /// can confirm with `forceSell: true`.
  Future<WardrobeResaleMarkSoldResponse> markSold(
    String itemId,
    WardrobeResaleMarkSoldRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemResaleSold(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeResaleMarkSoldResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeResaleListing> unmarkSold(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemResaleUnmark(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeResaleListing.fromJson(response.data ?? const {});
  }

  Future<String> fetchDescription(
    String itemId, {
    String shape = 'kleinanzeigen',
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<String>(
        WardrobeApiPaths.itemResaleDescription(itemId),
        queryParameters: {'shape': shape},
        options: Options(responseType: ResponseType.plain),
        cancelToken: cancelToken,
      ),
    );
    return response.data ?? '';
  }

  Future<bool> addPhoto(
    String itemId,
    WardrobeResaleAddPhotoRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemResalePhotos(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return true;
  }

  Future<bool> removePhoto(
    String itemId,
    String photoId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.itemResalePhoto(itemId, photoId),
        cancelToken: cancelToken,
      ),
    );
    return true;
  }

  /// GET .../resale/export?shape=&photo_ids=... — a ZIP (description.txt,
  /// item specifics, EXIF-stripped photos). `photoIds` must already be
  /// linked via [addPhoto] — the backend intersects the requested ids with
  /// the listing's linked photos, silently dropping anything else.
  Future<Uint8List> exportPackage(
    String itemId, {
    required String shape,
    required List<String> photoIds,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        WardrobeApiPaths.itemResaleExport(itemId),
        queryParameters: {'shape': shape, 'photo_ids': photoIds.join(',')},
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(response.data ?? const []);
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[WardrobeResaleRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
