// Wardrobe lifecycle repository — care/wash/damage notes and
// lending/borrowing. See `docs/wardrobe/CONTRACT.md` and
// `test/features/wardrobe/fixtures/contracts/{care,lending}.md` for the
// frozen wire contract this repository is built against.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/wardrobe_lifecycle_models.dart';

final wardrobeLifecycleRepositoryProvider =
    Provider<WardrobeLifecycleRepository>((ref) {
      return WardrobeLifecycleRepository(ref.watch(dioProvider));
    });

class WardrobeLifecycleRepository {
  const WardrobeLifecycleRepository(this._dio);

  final Dio _dio;

  // ─── Care ───────────────────────────────────────────────────────────────────

  /// GET /items/{id}/care. NOTE: 404 means no care row exists yet for this
  /// item (the UI should redirect to a create/PUT flow, not treat it as a
  /// hard error).
  Future<WardrobeCare> fetchCare(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemCare(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeCare.fromJson(response.data ?? const {});
  }

  /// PUT /items/{id}/care — an upsert (first call creates the row).
  Future<WardrobeCare> putCare(
    String itemId,
    WardrobeCareUpdateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.itemCare(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeCare.fromJson(response.data ?? const {});
  }

  /// POST /items/{id}/wash — fails 422 if no care row exists yet (a care
  /// row must be PUT first; there is no auto-create on first wash).
  Future<WardrobeWashEvent> logWash(
    String itemId,
    WardrobeWashEventCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemWash(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWashEvent.fromJson(response.data ?? const {});
  }

  /// GET /items/{id}/wash — fixed server-side cap of 100 rows, no cursor.
  /// Do not build "load more" UI against this.
  Future<WardrobeWashEventsResponse> fetchWashEvents(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemWash(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeWashEventsResponse.fromJson(response.data ?? const {});
  }

  Future<WardrobeDamageNote> logDamageNote(
    String itemId,
    WardrobeDamageNoteCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemDamageNotes(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeDamageNote.fromJson(response.data ?? const {});
  }

  /// GET /items/{id}/damage-notes — fixed server-side cap of 50 rows, no
  /// cursor, same non-client-adjustable pagination caveat as wash.
  Future<WardrobeDamageNotesResponse> fetchDamageNotes(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.itemDamageNotes(itemId),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeDamageNotesResponse.fromJson(response.data ?? const {});
  }

  /// GET /care/search — bare item-id list, no card data; backs saved views
  /// like "everything I can machine wash at 30°". An unrecognized filter
  /// value silently returns zero matches (no 400 path on this route).
  Future<WardrobeCareSearchResponse> searchCare({
    String? washTemp,
    String? washProcess,
    String? bleach,
    String? dry,
    String? iron,
    String? professionalCare,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.careSearch,
        queryParameters: {
          'wash_temp': ?washTemp,
          'wash_process': ?washProcess,
          'bleach': ?bleach,
          'dry': ?dry,
          'iron': ?iron,
          'professional_care': ?professionalCare,
        },
        cancelToken: cancelToken,
      ),
    );
    return WardrobeCareSearchResponse.fromJson(response.data ?? const {});
  }

  // ─── Lending (out) ────────────────────────────────────────────────────────────

  /// POST /items/{id}/lend. Also flips the item's lifecycle status
  /// server-side (`status=lent, source=lend`) — invalidate/refetch item
  /// status/timeline after this call.
  Future<WardrobeLendOutResponse> lendOut(
    String itemId,
    WardrobeLendOutRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemLend(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLendOutResponse.fromJson(response.data ?? const {});
  }

  /// POST /items/{id}/lend/return. NOTE (lending.md blocker): a genuinely
  /// nonexistent `lendingDetailId` surfaces as 422, not 404 — do not rely
  /// on 404 semantics for this route. Also flips item status back to
  /// `owned, source=restore` — invalidate item status/timeline after this
  /// call too.
  Future<WardrobeLendingDetail> returnLent(
    String itemId,
    WardrobeLendReturnRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.itemLendReturn(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeLendingDetail.fromJson(response.data ?? const {});
  }

  /// GET /lending/active — every open lending in the group, no pagination.
  Future<WardrobeActiveLendingsResponse> fetchActiveLendings({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.lendingActive,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeActiveLendingsResponse.fromJson(response.data ?? const {});
  }

  // ─── Borrowing (in) ───────────────────────────────────────────────────────────

  Future<WardrobeBorrowingRecord> createBorrowing(
    WardrobeBorrowRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.borrowing,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeBorrowingRecord.fromJson(response.data ?? const {});
  }

  /// POST /borrowing/{id}/return. NOTE (lending.md blocker): idempotency is
  /// NOT enforced — calling twice just overwrites `returnedAt` again with
  /// no conflict signal. A genuinely nonexistent `id` surfaces as 422, not
  /// 404 (same caveat as [returnLent]).
  Future<WardrobeBorrowingRecord> returnBorrowing(
    String id,
    WardrobeBorrowReturnRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.borrowingReturn(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeBorrowingRecord.fromJson(response.data ?? const {});
  }

  /// GET /borrowing/active — every open borrowing, no pagination.
  Future<WardrobeActiveBorrowingResponse> fetchActiveBorrowing({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.borrowingActive,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeActiveBorrowingResponse.fromJson(response.data ?? const {});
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
        '[WardrobeLifecycleRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
