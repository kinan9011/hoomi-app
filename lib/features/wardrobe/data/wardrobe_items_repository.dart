// Wardrobe items repository — items, location, media/photos, search/saved
// views, status/timeline, and wear/cost-per-wear. See
// `docs/wardrobe/CONTRACT.md` and the per-capability fixtures under
// `test/features/wardrobe/fixtures/contracts/` for the frozen wire contract
// this repository is built against.

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_core_models.dart';
import '../models/wardrobe_offline_models.dart';

final wardrobeItemsRepositoryProvider = Provider<WardrobeItemsRepository>((
  ref,
) {
  return WardrobeItemsRepository(ref.watch(dioProvider));
});

class WardrobeItemsRepository {
  const WardrobeItemsRepository(this._dio);

  final Dio _dio;

  // ─── Items ──────────────────────────────────────────────────────────────────

  /// GET /items — bare array, no envelope, no pagination.
  Future<List<WardrobeItem>> fetchItems({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        WardrobeApiPaths.items,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(WardrobeItem.fromJson)
        .toList(growable: false);
  }

  /// GET /items/{id}. NOTE (items.md blocker): a soft-deleted item currently
  /// 500s here instead of 404ing — do not special-case a 500 as "deleted".
  Future<WardrobeItem> fetchItem(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.item(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeItem.fromJson(response.data ?? const {});
  }

  /// POST /items. NOTE (items.md blocker): validation errors may arrive as
  /// an escaped JSON-array string inside `error` rather than a clean
  /// `{error, fields}` shape — see [_mapItemWriteError].
  Future<WardrobeItem> createItem(
    WardrobeItemWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guardItemWrite(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.items,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeItem.fromJson(response.data ?? const {});
  }

  /// PUT /items/{id} — full-replacement semantics (see wardrobe_core_models
  /// doc comments on [WardrobeItemWriteRequest]).
  Future<WardrobeItem> updateItem(
    String id,
    WardrobeItemWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guardItemWrite(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.item(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeItem.fromJson(response.data ?? const {});
  }

  /// DELETE /items/{id} — soft delete; a second delete on an already-deleted
  /// item is idempotently 404, by explicit backend design (not a conflict).
  Future<void> deleteItem(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        WardrobeApiPaths.item(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Bulk operations (owner-only) ────────────────────────────────────────────

  /// POST /bulk — applies `move` or `soft_delete` to a set of items in one
  /// request; each item is applied independently server-side, so a partial
  /// result (some applied, some skipped/errored) is expected, not an error.
  Future<WardrobeBulkResult> bulk(
    WardrobeBulkRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.bulk,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeBulkResult.fromJson(response.data ?? const {});
  }

  /// POST /bulk/{undoID}/undo — only valid within the 10s undo window; a
  /// move-undo genuinely moves items back despite listing them under
  /// `errors` in the response (a backend bug — see the Wave 5 plan doc).
  Future<WardrobeBulkResult> undoBulk(
    String undoId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.bulkUndo(undoId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeBulkResult.fromJson(response.data ?? const {});
  }

  // ─── Location ───────────────────────────────────────────────────────────────

  Future<WardrobeLocationCurrent> fetchItemLocation(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemLocation(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLocationCurrent.fromJson(response.data ?? const {});
  }

  /// POST /items/{id}/move. Exactly one of `locationId` / non-`"none"`
  /// `pseudoLocation` must be set on [request] — see the model doc comment.
  Future<WardrobeLocationCurrent> moveItem(
    String id,
    WardrobeMoveRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemMove(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLocationCurrent.fromJson(response.data ?? const {});
  }

  /// GET /locations/unknown — bare `wardrobe_profile_id` list, no item-card
  /// hydration (see model doc comment: potential N+1 risk for the UI).
  Future<WardrobeUnknownLocationsResponse> fetchUnknownLocations({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.locationsUnknown,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeUnknownLocationsResponse.fromJson(response.data ?? const {});
  }

  // ─── Media / photos / cutout ─────────────────────────────────────────────────
  //
  // NOTE (media.md headline blocker): uploaded photo/cutout bytes are
  // currently discarded server-side (no storage backend wired) — uploads
  // "succeed" with nothing viewable. Build against this contract, but do not
  // demo a working gallery until the backend fixes this.

  Future<WardrobePhotosResponse> fetchPhotos(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemPhotos(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePhotosResponse.fromJson(response.data ?? const {});
  }

  /// POST /items/{id}/photos — multipart. Caller builds [formData] with a
  /// required `file` field plus the optional `dhash64`/`photo_type`/
  /// `is_cover`/`ai_shareable`/`private`/`exportable`/`sort_order` form
  /// fields documented in media.md.
  Future<WardrobePhoto> uploadPhoto(
    String itemId,
    FormData formData, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemPhotos(itemId),
        data: formData,
        cancelToken: cancelToken,
      ),
    );
    return WardrobePhoto.fromJson(response.data ?? const {});
  }

  /// PATCH /items/{id}/photos/{photoID} — NOT a true partial patch for the
  /// `private`/`exportable`/`aiShareable` trio; see [WardrobePhotoPatchRequest].
  Future<WardrobePhoto> patchPhoto(
    String itemId,
    String photoId,
    WardrobePhotoPatchRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        WardrobeApiPaths.itemPhoto(itemId, photoId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePhoto.fromJson(response.data ?? const {});
  }

  Future<void> deletePhoto(
    String itemId,
    String photoId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        WardrobeApiPaths.itemPhoto(itemId, photoId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /items/{id}/photos/{photoID}/cutout — multipart, 204 empty body.
  Future<void> saveCutout(
    String itemId,
    String photoId,
    FormData formData, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        WardrobeApiPaths.itemPhotoCutout(itemId, photoId),
        data: formData,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> discardCutout(
    String itemId,
    String photoId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        WardrobeApiPaths.itemPhotoCutout(itemId, photoId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Search + saved views ─────────────────────────────────────────────────────
  //
  // NOTE (search.md headline blocker): almost every non-2xx status this
  // capability intends to return currently surfaces as a generic 500. Do not
  // build UI that distinguishes "bad request" vs "conflict" vs "not found"
  // for the saved-view write routes today.

  Future<WardrobeSearchResponse> search(
    WardrobeSearchRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.search,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSearchResponse.fromJson(response.data ?? const {});
  }

  Future<List<WardrobeSavedView>> fetchSavedViews({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        WardrobeApiPaths.savedViews,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(WardrobeSavedView.fromJson)
        .toList(growable: false);
  }

  /// POST /saved-views — note the backend returns 200, not 201.
  Future<WardrobeSavedView> createSavedView(
    WardrobeSavedViewCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.savedViews,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSavedView.fromJson(response.data ?? const {});
  }

  Future<WardrobeSavedView> updateSavedView(
    String id,
    WardrobeSavedViewUpdateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.savedView(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSavedView.fromJson(response.data ?? const {});
  }

  Future<void> deleteSavedView(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        WardrobeApiPaths.savedView(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> reorderSavedViews(
    List<String> ids, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        WardrobeApiPaths.savedViewsReorder,
        data: WardrobeSavedViewReorderRequest(ids: ids).toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> pinSavedView(
    String id,
    bool pinned, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        WardrobeApiPaths.savedViewPin(id),
        data: WardrobeSavedViewPinRequest(pinned: pinned).toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /saved-views/{id}/apply — resolves the saved view's filter spec
  /// into a search server-side; response shape matches [search].
  Future<WardrobeSearchResponse> applySavedView(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.savedViewApply(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSearchResponse.fromJson(response.data ?? const {});
  }

  // ─── Status / timeline ────────────────────────────────────────────────────────

  Future<WardrobeTimeline> fetchTimeline(
    String itemId, {
    String? status,
    String? source,
    int? limit,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemTimeline(itemId),
        queryParameters: {
          'status': ?status,
          'source': ?source,
          'limit': ?limit,
        },
        cancelToken: cancelToken,
      ),
    );
    return WardrobeTimeline.fromJson(response.data ?? const {});
  }

  /// POST /items/{id}/status — the full refreshed timeline is returned in
  /// the same round trip; invalidate both the status badge and any
  /// separately-cached timeline query from this one response.
  Future<WardrobeStatusChangeResponse> changeStatus(
    String itemId,
    WardrobeStatusChangeRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemStatus(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeStatusChangeResponse.fromJson(response.data ?? const {});
  }

  // ─── Wear + cost-per-wear ─────────────────────────────────────────────────────

  /// POST /items/{id}/wear — two distinct success shapes on the same route;
  /// see [WardrobeLogWearResult] doc comment. Callers must branch on
  /// `result.idempotent`, not assume a full event is always present.
  Future<WardrobeLogWearResult> logWear(
    String itemId,
    WardrobeWearRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemWear(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLogWearResult.fromJson(response.data ?? const {});
  }

  Future<WardrobeTodayCountResponse> fetchTodayCount(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemWearTodayCount(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeTodayCountResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeTodayResponse> fetchToday({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.wearToday,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeTodayResponse.fromJson(response.data ?? const {});
  }

  /// POST /wear/rebuild — owner/maintenance operation; keep out of normal
  /// quick actions (see model doc comment).
  Future<WardrobeRebuildStatsResponse> rebuildStats({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.wearRebuild,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeRebuildStatsResponse.fromJson(response.data ?? const {});
  }

  // ─── Style profile (owner-only) ──────────────────────────────────────────────

  /// GET /style-profile — a deterministic aggregation (no LLM). Returns
  /// `{empty: true}` with no `display` when nothing has been computed yet.
  Future<WardrobeStyleProfileResponse> fetchStyleProfile({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.styleProfile,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeStyleProfileResponse.fromJson(response.data ?? const {});
  }

  /// POST /style-profile/recompute — a 30s server-side cooldown returns the
  /// cached profile with a plain 200, not a 429; no special-casing needed.
  Future<WardrobeStyleProfileResponse> recomputeStyleProfile({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.styleProfileRecompute,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeStyleProfileResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeCostPerWearDashboard> fetchCostPerWearDashboard({
    String? sort,
    String? order,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.dashboardCostPerWear,
        queryParameters: {'sort': ?sort, 'order': ?order},
        cancelToken: cancelToken,
      ),
    );
    return WardrobeCostPerWearDashboard.fromJson(response.data ?? const {});
  }

  // ─── Outbox acknowledgement ───────────────────────────────────────────────────

  /// POST /outbox/ack — record-keeping only, does NOT replay a mutation.
  /// The caller must already have replayed the original mutation itself;
  /// this only logs that the replay happened. A 409 (`ConflictException`)
  /// means this idempotency key was previously acked with a *different*
  /// payload hash — see outbox.md. Owner-gated on the installed host via
  /// the legacy global `IsOwner` claim, not the active-group role like
  /// every other write in this repository (outbox.md blocker).
  Future<WardrobeOutboxAckResult> ackOutbox(
    WardrobeOutboxAckRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.outboxAck,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeOutboxAckResult.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[WardrobeItemsRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }

  /// Same as [_guard], but for item create/update: applies the
  /// [_mapItemWriteError] fallback field-error parse before rethrowing (see
  /// items.md blockers — Create/Update validation errors arrive as an
  /// escaped JSON-array string inside `error`, not the clean
  /// `{error, fields}` shape the shared mapper expects).
  Future<Response<T>> _guardItemWrite<T>(
    Future<Response<T>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[WardrobeItemsRepository] item write failed',
      );
      throw _mapItemWriteError(error);
    }
  }
}

/// Maps a Dio item-write failure through the shared [ApiErrorMapper], then
/// attempts a fallback parse: item create/update validation errors arrive
/// as `{"error": "[{\"field\":\"name\",\"error\":\"...\"}]"}` — a JSON array
/// encoded as a string value, not the structured `{error, fields}` shape
/// (see items.md's "Structured field errors are effectively unreachable"
/// note). When the fallback parse succeeds, the returned exception carries
/// a populated `fieldErrors` map; otherwise the original mapped exception is
/// returned unchanged.
AppException _mapItemWriteError(Object error) {
  final mapped = ApiErrorMapper.map(error);
  if (mapped is! ValidationException || mapped.fieldErrors.isNotEmpty) {
    return mapped;
  }
  final parsed = _tryParseItemFieldErrors(mapped.message);
  if (parsed == null || parsed.isEmpty) {
    return mapped;
  }
  return ValidationException(
    message: mapped.message,
    code: mapped.code,
    details: mapped.details,
    fieldErrors: parsed,
  );
}

Map<String, List<String>>? _tryParseItemFieldErrors(String message) {
  final trimmed = message.trim();
  if (!trimmed.startsWith('[')) return null;
  try {
    final decoded = jsonDecode(trimmed);
    if (decoded is! List) return null;
    final result = <String, List<String>>{};
    for (final entry in decoded) {
      if (entry is Map) {
        final field = entry['field'];
        final err = entry['error'];
        if (field is String && err is String && err.isNotEmpty) {
          result.putIfAbsent(field, () => <String>[]).add(err);
        }
      }
    }
    return result;
  } catch (_) {
    return null;
  }
}
