// Wardrobe wishlist repository (Phase 5).
//
// Manages wishlist items, price history logging, purchase advice findings,
// and fulfillment.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_secondary_models.dart';

final wardrobeWishlistRepositoryProvider = Provider<WardrobeWishlistRepository>(
  (ref) {
    return WardrobeWishlistRepository(ref.watch(dioProvider));
  },
);

const int wardrobeWishlistPageSize = 50;

class WardrobeWishlistRepository {
  const WardrobeWishlistRepository(this._dio);

  final Dio _dio;

  Future<WardrobeWishlistItem> createWishlistItem(
    WardrobeWishlistWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.wishlist,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWishlistItem.fromJson(response.data ?? const {});
  }

  /// `GET /wishlist` pages with `limit` (1..200) / `offset`; the response's
  /// `has_more` says whether another page follows.
  Future<WardrobeWishlistListResponse> fetchWishlist({
    bool includeFulfilled = false,
    int limit = wardrobeWishlistPageSize,
    int offset = 0,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.wishlist,
        queryParameters: {
          if (includeFulfilled) 'include_fulfilled': 'true',
          'limit': limit,
          'offset': offset,
        },
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWishlistListResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeWishlistDetailResponse> fetchWishlistItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.wishlistItem(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWishlistDetailResponse.fromJson(response.data ?? const {});
  }

  /// `PUT /wishlist/{id}` is a full replace: every field is overwritten
  /// (an empty string clears it, a missing price becomes 0, a missing
  /// priority is rejected), so callers always send the complete item. A
  /// fulfilled item answers 409.
  Future<WardrobeWishlistItem> updateWishlistItem(
    String id,
    WardrobeWishlistWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.wishlistItem(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWishlistItem.fromJson(response.data ?? const {});
  }

  Future<WardrobeWishlistDeleteResponse> deleteWishlistItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.wishlistItem(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWishlistDeleteResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobePriceEvent> addPriceEvent(
    String wishlistItemId,
    WardrobeAddPriceEventRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.wishlistPriceEvents(wishlistItemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePriceEvent.fromJson(response.data ?? const {});
  }

  Future<WardrobeWishlistPriceEventsResponse> fetchPriceEvents(
    String wishlistItemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.wishlistPriceEvents(wishlistItemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWishlistPriceEventsResponse.fromJson(
      response.data ?? const {},
    );
  }

  Future<WardrobeWishlistAdviceResponse> fetchAdvice(
    String wishlistItemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.wishlistAdvice(wishlistItemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWishlistAdviceResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeWishlistItem> markFulfilled(
    String wishlistItemId,
    WardrobeWishlistFulfillRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.wishlistFulfill(wishlistItemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWishlistItem.fromJson(response.data ?? const {});
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[WardrobeWishlistRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
