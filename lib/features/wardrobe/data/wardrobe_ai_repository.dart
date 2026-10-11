// Wardrobe AI repository — settings, per-group feature flags, perception
// (photo/label/receipt proposals), and generative suggestions. See
// `docs/wardrobe/CONTRACT.md` and
// `test/features/wardrobe/fixtures/contracts/ai.md` for the frozen wire
// contract, including exactly which of these routes are reachable on the
// installed host today (settings/flags: yes; perception submit: always
// 503; suggestion create: typically 409).
//
// This repository never logs request/response bodies — an API key must
// never reach `printLog`/`printError`, unlike every other Wardrobe
// repository's `_guard`, which does log on failure.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../models/wardrobe_ai_models.dart';

final wardrobeAiRepositoryProvider = Provider<WardrobeAiRepository>((ref) {
  return WardrobeAiRepository(ref.watch(dioProvider));
});

class WardrobeAiRepository {
  const WardrobeAiRepository(this._dio);

  final Dio _dio;

  // ─── Settings ───────────────────────────────────────────────────────────────

  Future<WardrobeAiSettings> fetchSettings({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.aiSettings,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeAiSettings.fromJson(response.data ?? const {});
  }

  /// PUT /ai/settings — a full replace (ai.md). Build [request] from the
  /// last [fetchSettings] response plus the one field being changed; never
  /// send a partial object. A 503 means `credential_storage_available` is
  /// false on this host and [request.apiKey] was non-null.
  Future<WardrobeAiSettings> updateSettings(
    WardrobeAiSettingsUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.aiSettings,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeAiSettings.fromJson(response.data ?? const {});
  }

  /// POST /ai/settings/test — HTTP 200 when `status: "ready"`, 422
  /// otherwise; both carry the same result body (ai.md). Accepts 422 as a
  /// normal response rather than an error.
  Future<WardrobeAiConnectionTestResult> testSettings(
    WardrobeAiConnectionTestRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.aiSettingsTest,
        data: request.toJson(),
        cancelToken: cancelToken,
        options: Options(
          validateStatus: (status) => status == 200 || status == 422,
        ),
      ),
    );
    return WardrobeAiConnectionTestResult.fromJson(response.data ?? const {});
  }

  // ─── Feature flags ────────────────────────────────────────────────────────

  Future<WardrobePerceptionFlag> fetchPerceptionFlag({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.perceptionFlag,
        cancelToken: cancelToken,
      ),
    );
    return WardrobePerceptionFlag.fromJson(response.data ?? const {});
  }

  Future<WardrobePerceptionFlag> setPerceptionFlag(
    bool enabled, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.perceptionFlag,
        data: WardrobeFeatureFlagUpdate(enabled: enabled).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePerceptionFlag.fromJson(response.data ?? const {});
  }

  Future<WardrobeSuggestionsFlag> fetchSuggestionsFlag({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.suggestionsFlag,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSuggestionsFlag.fromJson(response.data ?? const {});
  }

  Future<WardrobeSuggestionsFlag> setSuggestionsFlag(
    bool enabled, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        WardrobeApiPaths.suggestionsFlag,
        data: WardrobeFeatureFlagUpdate(enabled: enabled).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSuggestionsFlag.fromJson(response.data ?? const {});
  }

  // ─── Perception ─────────────────────────────────────────────────────────────

  /// POST /perception/proposals — always 503 on the installed host (nil
  /// run callback, ai.md). Callers must catch [ServerException] and show
  /// an unavailable state, never a generic error.
  Future<WardrobePerceptionSubmitResponse> submitPerceptionBatch(
    WardrobePerceptionSubmitRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.perceptionProposals,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePerceptionSubmitResponse.fromJson(response.data ?? const {});
  }

  Future<List<WardrobePerceptionProposal>> fetchPerceptionProposals({
    String? itemId,
    String? status,
    int? limit,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.perceptionProposals,
        queryParameters: {
          'item_id': ?itemId,
          'status': ?status,
          'limit': ?limit,
        },
        cancelToken: cancelToken,
      ),
    );
    final raw = response.data?['proposals'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map<String, dynamic>>()
        .map(WardrobePerceptionProposal.fromJson)
        .toList(growable: false);
  }

  Future<WardrobePerceptionProposal> fetchPerceptionProposal(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.perceptionProposal(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobePerceptionProposal.fromJson(response.data ?? const {});
  }

  Future<void> acceptPerceptionProposal(
    String id, {
    CancelToken? cancelToken,
  }) => _guard(
    () => _dio.post<Map<String, dynamic>>(
      WardrobeApiPaths.perceptionProposalAccept(id),
      cancelToken: cancelToken,
    ),
  );

  Future<void> rejectPerceptionProposal(
    String id, {
    CancelToken? cancelToken,
  }) => _guard(
    () => _dio.post<Map<String, dynamic>>(
      WardrobeApiPaths.perceptionProposalReject(id),
      cancelToken: cancelToken,
    ),
  );

  Future<void> undoPerceptionProposalRejection(
    String id, {
    CancelToken? cancelToken,
  }) => _guard(
    () => _dio.post<Map<String, dynamic>>(
      WardrobeApiPaths.perceptionProposalUndo(id),
      cancelToken: cancelToken,
    ),
  );

  Future<List<WardrobePerceptionBatch>> fetchPerceptionBatches({
    String? itemId,
    int? limit,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.perceptionBatches,
        queryParameters: {'item_id': ?itemId, 'limit': ?limit},
        cancelToken: cancelToken,
      ),
    );
    final raw = response.data?['batches'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map<String, dynamic>>()
        .map(WardrobePerceptionBatch.fromJson)
        .toList(growable: false);
  }

  /// POST /vision/ocr — always reports `unavailable: true` on the
  /// installed host with a 200, unless the flag is off (409) (ai.md).
  Future<WardrobeOcrResult> runOcr({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.visionOcr,
        cancelToken: cancelToken,
      ),
    );
    return WardrobeOcrResult.fromJson(response.data ?? const {});
  }

  // ─── Generative suggestions ─────────────────────────────────────────────────

  /// POST /suggestions — typically 409 on the installed host: its
  /// create-side gate reads a global setting the flag PUT above can never
  /// write (ai.md). Callers must show a "disabled by host" state on 409,
  /// not a generic error.
  Future<WardrobeSuggestionCreateResponse> createSuggestion(
    WardrobeSuggestionCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        WardrobeApiPaths.suggestions,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSuggestionCreateResponse.fromJson(response.data ?? const {});
  }

  Future<List<WardrobeSuggestion>> fetchSuggestions({
    String? kind,
    String? status,
    int? limit,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.suggestions,
        queryParameters: {'kind': ?kind, 'status': ?status, 'limit': ?limit},
        cancelToken: cancelToken,
      ),
    );
    final raw = response.data?['suggestions'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map<String, dynamic>>()
        .map(WardrobeSuggestion.fromJson)
        .toList(growable: false);
  }

  Future<WardrobeSuggestion> fetchSuggestion(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.suggestion(id),
        cancelToken: cancelToken,
      ),
    );
    return WardrobeSuggestion.fromJson(response.data ?? const {});
  }

  Future<void> acceptSuggestion(String id, {CancelToken? cancelToken}) =>
      _guard(
        () => _dio.post<Map<String, dynamic>>(
          WardrobeApiPaths.suggestionAccept(id),
          cancelToken: cancelToken,
        ),
      );

  Future<void> rejectSuggestion(String id, {CancelToken? cancelToken}) =>
      _guard(
        () => _dio.post<Map<String, dynamic>>(
          WardrobeApiPaths.suggestionReject(id),
          cancelToken: cancelToken,
        ),
      );

  Future<List<WardrobeSuggestionAuditEntry>> fetchSuggestionAudit({
    String? kind,
    int? limit,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        WardrobeApiPaths.suggestionsAudit,
        queryParameters: {'kind': ?kind, 'limit': ?limit},
        cancelToken: cancelToken,
      ),
    );
    final raw = response.data?['audit'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map<String, dynamic>>()
        .map(WardrobeSuggestionAuditEntry.fromJson)
        .toList(growable: false);
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  /// Unlike every other Wardrobe repository's `_guard`, this one never logs
  /// the failed request — a settings PUT body can contain a live API key,
  /// and `printError` would place it in the log stream.
  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      throw ApiErrorMapper.map(error);
    }
  }
}
