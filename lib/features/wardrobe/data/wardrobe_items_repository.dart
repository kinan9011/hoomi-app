// Wardrobe items repository — items, location, media/photos, search/saved
// views, status/timeline, and wear/cost-per-wear. See
// `docs/wardrobe/CONTRACT.md` and the per-capability fixtures under
// `test/features/wardrobe/fixtures/contracts/` for the frozen wire contract
// this repository is built against.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_core_models.dart';
import '../models/wardrobe_offline_models.dart';
import 'wardrobe_time_zone.dart';

final wardrobeItemsRepositoryProvider = Provider<WardrobeItemsRepository>((
  ref,
) {
  return WardrobeItemsRepository(ref.watch(dioProvider));
});

class WardrobeItemsRepository {
  const WardrobeItemsRepository(this._dio);

  final Dio _dio;

  // ─── Items ──────────────────────────────────────────────────────────────────

  /// GET /items — bare array ordered by name (then id), no envelope, no
  /// pagination.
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

  /// GET /items/{id}. A missing or soft-deleted item is a 404
  /// (`NotFoundException`).
  Future<WardrobeItem> fetchItem(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.item(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeItem.fromJson(response.data ?? const {});
  }

  /// POST /items. Validation errors are 422 `{error, fields}` (WR17), so the
  /// shared mapper's ValidationException carries `fieldErrors`.
  Future<WardrobeItem> createItem(
    WardrobeItemWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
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
    final response = await _guard(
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

  /// GET /locations/unknown — card-ready rows (`items`), ordered by name.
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
  // Errors: a bad filter/sort key or a stale cursor → 400; a 5th pinned
  // view → 409; an unknown view → 404.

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

  /// Item id → cover photo path (`/api/v1/items/{id}/attachments/{aid}`,
  /// the flagged cover or else the first photo). GET /items carries no
  /// photo, but every search hit has `cover_url` (batch-loaded server-side),
  /// so an unfiltered search maps the covers of up to [maxPages] × 200 items
  /// in at most [maxPages] requests. Items without photos are absent.
  Future<Map<String, String>> fetchCoverUrls({
    int maxPages = 3,
    CancelToken? cancelToken,
  }) async {
    final covers = <String, String>{};
    String? cursor;
    for (var page = 0; page < maxPages; page++) {
      final response = await _guard(
        () => _dio.post<Map<String, dynamic>>(
          WardrobeApiPaths.search,
          data: {'limit': 200, 'cursor': ?cursor},
          cancelToken: cancelToken,
        ),
      );
      final data = response.data ?? const <String, dynamic>{};
      for (final hit in (data['hits'] as List?) ?? const <dynamic>[]) {
        if (hit is! Map) continue;
        final id = hit['item_id'];
        final url = hit['cover_url'];
        if (id is String && url is String && url.isNotEmpty) covers[id] = url;
      }
      final next = data['next_cursor'];
      if (next is! String || next.isEmpty) break;
      cursor = next;
    }
    return covers;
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

  /// GET /wear/today?today=YYYY-MM-DD&tz= — every active item with
  /// `worn_today_count` for the device's calendar day (`today` wins over
  /// `tz`). The day's window starts at midnight in `tz`, or in UTC without
  /// it: when the offset has no IANA name (see [wardrobeTzParam]) the counts
  /// are derived from `last_worn` on the local day instead.
  Future<WardrobeTodayResponse> fetchToday({
    DateTime? now,
    CancelToken? cancelToken,
  }) async {
    final at = (now ?? DateTime.now()).toLocal();
    final tz = wardrobeTzParam(at);
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.wearToday,
        queryParameters: {
          'today':
              '${at.year.toString().padLeft(4, '0')}-'
              '${at.month.toString().padLeft(2, '0')}-'
              '${at.day.toString().padLeft(2, '0')}',
          'tz': ?tz,
        },
        cancelToken: cancelToken,
      ),
    );
    final today = WardrobeTodayResponse.fromJson(response.data ?? const {});
    if (tz != null) return today;
    final items = [
      for (final item in today.items)
        item.copyWith(wornTodayCount: item.wornOnDayOf(at) ? 1 : 0),
    ];
    return today.copyWith(
      items: items,
      wornToday: items.where((i) => i.isWornToday).length,
    );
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
}
