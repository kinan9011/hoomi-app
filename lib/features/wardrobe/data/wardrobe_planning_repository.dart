// Wardrobe planning repository — looks, rules, sets (typed transport only —
// see wardrobe_planning_models.dart; NEVER wire UI against sets), calendar/
// plans, and reports. See `docs/wardrobe/CONTRACT.md` and
// `test/features/wardrobe/fixtures/contracts/{looks,rules,sets,calendar,
// reports}.md` for the frozen wire contract this repository is built
// against.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_planning_models.dart';

final wardrobePlanningRepositoryProvider = Provider<WardrobePlanningRepository>(
  (ref) {
    return WardrobePlanningRepository(ref.watch(dioProvider));
  },
);

/// Thrown when a Looks save (`POST /looks`, `PUT /looks/{id}`) is rejected
/// because it would commit at least one `block`-severity rule finding and
/// `force_save` was not `true`. This is a bespoke 422 body
/// (`{"error": "would_be_blocked", "message": "...", "blocks": [...]}`) that
/// bypasses the standard error envelope entirely — see looks.md. Callers
/// should offer the user a `force_save: true` retry after showing [blocks].
class WardrobeLookBlockedException extends AppException {
  const WardrobeLookBlockedException({
    required this.blocks,
    required super.message,
  });

  final List<WardrobeRuleFinding> blocks;
}

class WardrobePlanningRepository {
  const WardrobePlanningRepository(this._dio);

  final Dio _dio;

  // ─── Looks ──────────────────────────────────────────────────────────────────

  /// POST /looks. Throws [WardrobeLookBlockedException] instead of a
  /// generic [ValidationException] when the save is rejected by a block-
  /// severity rule finding — see the class doc comment.
  Future<WardrobeLookSaveResult> createLook(
    WardrobeLookWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guardLookWrite(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.looks,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLookSaveResult.fromJson(response.data ?? const {});
  }

  /// GET /looks. NOTE (looks.md, "could not verify"): the exact per-row
  /// shape was not independently confirmed — rows are returned as raw JSON
  /// maps, see [WardrobeLookListResponse].
  Future<WardrobeLookListResponse> fetchLooks({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.looks,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLookListResponse.fromJson(response.data ?? const {});
  }

  /// GET /looks/{id} — 404 for a missing or deleted look.
  Future<WardrobeLookDetail> fetchLook(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.look(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLookDetail.fromJson(response.data ?? const {});
  }

  /// PUT /looks/{id}. Same [WardrobeLookBlockedException] behavior as
  /// [createLook]. A missing or deleted look is a 404. Omit `items` to keep
  /// the look's items.
  Future<WardrobeLookSaveResult> updateLook(
    String id,
    WardrobeLookWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guardLookWrite(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.look(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLookSaveResult.fromJson(response.data ?? const {});
  }

  /// DELETE /looks/{id} — returns a body (`{"deleted": true, "id": "..."}"`),
  /// status 200, not 204 (unlike Items/Media delete).
  Future<WardrobeLookDeleteResponse> deleteLook(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.look(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLookDeleteResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeLookCloneResult> cloneLook(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.lookClone(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLookCloneResult.fromJson(response.data ?? const {});
  }

  /// PUT /looks/{id}/items/{itemID} — `itemId` in the path is the OLD item
  /// being replaced; [newItem] describes the replacement. A missing look or
  /// "item not in this look" is a 404.
  Future<WardrobeLookSwapResponse> swapLookItem(
    String lookId,
    String oldItemId,
    WardrobeLookItemInput newItem, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.lookItem(lookId, oldItemId),
        data: newItem.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLookSwapResponse.fromJson(response.data ?? const {});
  }

  /// DELETE /looks/{id}/items/{itemID} — same 404 cases as [swapLookItem].
  Future<WardrobeLookRemoveItemResponse> removeLookItem(
    String lookId,
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.lookItem(lookId, itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLookRemoveItemResponse.fromJson(response.data ?? const {});
  }

  // ─── Rules ──────────────────────────────────────────────────────────────────

  Future<WardrobeRule> createRule(
    WardrobeRuleWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.rules,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeRule.fromJson(response.data ?? const {});
  }

  Future<WardrobeRulesListResponse> fetchRules({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.rules,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeRulesListResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeRule> updateRule(
    String id,
    WardrobeRuleWriteRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.rule(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeRule.fromJson(response.data ?? const {});
  }

  Future<WardrobeRuleDeleteResponse> deleteRule(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.rule(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeRuleDeleteResponse.fromJson(response.data ?? const {});
  }

  /// GET /items/{id}/rules — rules relevant to a specific item, for the
  /// per-item "Rules" tab.
  Future<WardrobeRulesListResponse> fetchRulesForItem(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemRules(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeRulesListResponse.fromJson(response.data ?? const {});
  }

  // ─── Sets — non-functional stub. Typed transport only; the caller MUST
  // NOT wire any UI against these (sets.md: ListSets never reads real data,
  // MoveSet/WearSet can never succeed, no create/update/delete route
  // exists). Present only so Phase 4 can be honest about capability. ────────

  Future<WardrobeSetsListResponse> fetchSets({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.sets,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSetsListResponse.fromJson(response.data ?? const {});
  }

  /// Always returns a fake 202 accept; nothing is actually moved
  /// server-side at this backend snapshot. Do not surface as success in UI.
  Future<WardrobeSetMoveResponse> moveSet(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.setMove(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSetMoveResponse.fromJson(response.data ?? const {});
  }

  /// Always returns a fake 202 accept; nothing is actually logged
  /// server-side at this backend snapshot. Do not surface as success in UI.
  Future<WardrobeSetWearResponse> wearSet(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.setWear(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSetWearResponse.fromJson(response.data ?? const {});
  }

  // ─── Calendar / plans ─────────────────────────────────────────────────────────

  /// GET /calendar (query param `month=YYYY-MM`; defaults to the current
  /// UTC month server-side when omitted). `today=YYYY-MM-DD` is the device's
  /// local day ([today] overrides it in tests), so past/future plan states
  /// flip at local midnight, not UTC midnight (WR32).
  Future<WardrobeCalendarMonthResponse> fetchMonth({
    String? month,
    DateTime? today,
    CancelToken? cancelToken,
  }) async {
    final day = today ?? DateTime.now();
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.calendar,
        queryParameters: {
          'month': ?month,
          'today':
              '${day.year.toString().padLeft(4, '0')}-'
              '${day.month.toString().padLeft(2, '0')}-'
              '${day.day.toString().padLeft(2, '0')}',
        },
        cancelToken: cancelToken,
      ),
    );
    return WardrobeCalendarMonthResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobePlanEntry> createPlan(
    WardrobePlanCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.plans,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePlanEntry.fromJson(response.data ?? const {});
  }

  /// PUT /plans/{id} — partial patch, see [WardrobePlanUpdateRequest].
  Future<WardrobePlanEntry> updatePlan(
    String id,
    WardrobePlanUpdateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.plan(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePlanEntry.fromJson(response.data ?? const {});
  }

  /// DELETE /plans/{id} — genuine HARD delete (no triggers on this table),
  /// unlike almost everything else in Wardrobe. Do not apply the same
  /// "preserve history" caution as item/lifecycle deletes.
  Future<WardrobePlanDeleteResponse> deletePlan(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        WardrobeApiPaths.plan(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePlanDeleteResponse.fromJson(response.data ?? const {});
  }

  // ─── Reports ──────────────────────────────────────────────────────────────────

  /// GET /reports/{verb} — `verb` must be one of `keep`, `repair`, `sell`,
  /// `donate`, `replace`, `buy` (closed set, validated server-side; any
  /// other value is a 400).
  Future<WardrobeReport> fetchReport(
    String verb, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.reports(verb),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeReport.fromJson(response.data ?? const {});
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
        '[WardrobePlanningRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }

  /// Same as [_guard], but for Looks create/update: detects the bespoke
  /// `would_be_blocked` 422 body and throws [WardrobeLookBlockedException]
  /// instead of a generic [ValidationException] — see looks.md.
  Future<Response<T>> _guardLookWrite<T>(
    Future<Response<T>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      final blocked = _tryParseLookBlocked(error);
      if (blocked != null) {
        printError(
          error,
          error.stackTrace,
          '[WardrobePlanningRepository] look save blocked by rule',
        );
        throw blocked;
      }
      printError(
        error,
        error.stackTrace,
        '[WardrobePlanningRepository] look write failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }

  WardrobeLookBlockedException? _tryParseLookBlocked(DioException error) {
    final data = error.response?.data;
    if (data is! Map<String, dynamic>) return null;
    if (data['error'] != 'would_be_blocked') return null;
    try {
      final body = WardrobeLookBlockedBody.fromJson(data);
      return WardrobeLookBlockedException(
        blocks: body.blocks,
        message: body.message ?? 'Save blocked by an outfit rule.',
      );
    } catch (_) {
      return null;
    }
  }
}
