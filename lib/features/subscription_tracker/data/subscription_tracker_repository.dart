import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/subscription_tracker_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/subscription_tracker_models.dart';

const int _csvImportMaxBytes = 5 * 1024 * 1024;
const int _importRowCap = 500;

class CsvTooLargeException implements Exception {
  const CsvTooLargeException(this.sizeBytes, this.maxBytes);
  final int sizeBytes;
  final int maxBytes;
  @override
  String toString() => 'CSV file exceeds $maxBytes bytes (got $sizeBytes).';
}

class ImportBatchSizeException implements Exception {
  const ImportBatchSizeException(this.size, this.min, this.max);
  final int size;
  final int min;
  final int max;
  @override
  String toString() => 'Import batch size $size outside [$min..$max].';
}

final subscriptionTrackerRepositoryProvider =
    Provider<SubscriptionTrackerRepository>((ref) {
      return SubscriptionTrackerRepository(ref.watch(dioProvider));
    });

class SubscriptionTrackerRepository {
  const SubscriptionTrackerRepository(this._dio);

  final Dio _dio;

  // ─── Subscriptions (Collection) ──────────────────────────────────────────────

  Future<PaginatedSubscriptions> fetchSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async {
    final params = query.toQueryParameters();
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.subscriptions,
        queryParameters: params.isEmpty ? null : params,
        cancelToken: cancelToken,
      ),
    );
    return PaginatedSubscriptions.fromJson(response.data ?? const {});
  }

  /// Returns all matching subscriptions across pagination, honoring the server's
  /// 100-row cap (divergence #1). Pass `unbounded: true` to skip the cap for
  /// export flows only.
  Future<List<TrackedSubscriptionOut>> fetchAllSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async {
    final merged = <TrackedSubscriptionOut>[];
    final baseQuery = query.unbounded
        ? query
        : SubscriptionListQuery(
            search: query.search,
            category: query.category,
            tag: query.tag,
            status: query.status,
            due: query.due,
            active: query.active,
            pausedOnly: query.pausedOnly,
            risk: query.risk,
            sortKey: query.sortKey,
            sortAsc: query.sortAsc,
            visibility: query.visibility,
            limit: 100,
            offset: 0,
            unbounded: false,
          );
    var offset = 0;
    while (true) {
      final pageQuery = SubscriptionListQuery(
        search: baseQuery.search,
        category: baseQuery.category,
        tag: baseQuery.tag,
        status: baseQuery.status,
        due: baseQuery.due,
        active: baseQuery.active,
        pausedOnly: baseQuery.pausedOnly,
        risk: baseQuery.risk,
        sortKey: baseQuery.sortKey,
        sortAsc: baseQuery.sortAsc,
        visibility: baseQuery.visibility,
        limit: baseQuery.unbounded ? null : 100,
        offset: baseQuery.unbounded ? null : offset,
        unbounded: baseQuery.unbounded,
      );
      final page = await fetchSubscriptions(
        query: pageQuery,
        cancelToken: cancelToken,
      );
      merged.addAll(page.data);
      if (pageQuery.unbounded) break;
      if (page.data.isEmpty) break;
      if (page.data.length < 100) break;
      // ponytail: prefer isEmpty.
      offset += 100;
    }
    return merged;
  }

  Future<TrackedSubscriptionOut> createSubscription(
    TrackedSubscriptionCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.subscriptions,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  // ─── Subscription (Single) ───────────────────────────────────────────────────

  Future<TrackedSubscriptionOut> fetchSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.subscription(id),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<TrackedSubscriptionOut> updateSubscription(
    String id,
    TrackedSubscriptionUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.subscription(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteSubscription(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SubscriptionTrackerApiPaths.subscription(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Lifecycle Actions ───────────────────────────────────────────────────────

  Future<TrackedSubscriptionOut> cancelSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.cancel(id),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<TrackedSubscriptionOut> reactivateSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.reactivate(id),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<TrackedSubscriptionOut> pauseSubscription(
    String id, {
    DateTime? pauseUntil,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.pause(id),
        data: pauseUntil != null
            ? TrackedSubscriptionPauseInput(pauseUntil: pauseUntil).toJson()
            : null,
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  Future<TrackedSubscriptionOut> resumeSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.resume(id),
        cancelToken: cancelToken,
      ),
    );
    return TrackedSubscriptionOut.fromJson(response.data ?? const {});
  }

  // ─── Insights & Aggregates ───────────────────────────────────────────────────

  Future<SubscriptionDetailInsights> fetchInsights(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.insights(id),
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionDetailInsights.fromJson(response.data ?? const {});
  }

  Future<List<String>> fetchCategories({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.categories,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data.whereType<String>().toList(growable: false);
  }

  Future<List<ManagedCategory>> fetchManagedCategories({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.managedCategories,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ManagedCategory.fromJson)
        .toList(growable: false);
  }

  Future<ManagedCategory> createManagedCategory(
    String name, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.managedCategories,
        data: {'name': name},
        cancelToken: cancelToken,
      ),
    );
    return ManagedCategory.fromJson(response.data ?? const {});
  }

  Future<void> deleteManagedCategory(
    String name, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        SubscriptionTrackerApiPaths.managedCategory(Uri.encodeComponent(name)),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<SubscriptionTrackerStats> fetchStats({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.stats,
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionTrackerStats.fromJson(response.data ?? const {});
  }

  Future<SubscriptionDashboardInsights> fetchDashboardInsights({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.dashboardInsights,
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionDashboardInsights.fromJson(response.data ?? const {});
  }

  Future<List<TrackedSubscriptionOut>> fetchUpcoming({
    int days = 7,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.upcoming,
        queryParameters: {'days': days.clamp(1, 90)},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TrackedSubscriptionOut.fromJson)
        .toList(growable: false);
  }

  Future<SubscriptionCalendarOut> fetchCalendar({
    int? year,
    int? month,
    CancelToken? cancelToken,
  }) async {
    final params = <String, dynamic>{};
    if (year != null) params['year'] = year;
    if (month != null) params['month'] = month;
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.calendar,
        queryParameters: params.isEmpty ? null : params,
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionCalendarOut.fromJson(response.data ?? const {});
  }

  Future<List<MonthlySpend>> fetchMonthlyHistory({
    int months = 12,
    DateTime? from,
    DateTime? to,
    String? category,
    bool? active,
    CancelToken? cancelToken,
  }) async {
    final queryParams = <String, dynamic>{
      'months': months.clamp(1, 24),
    };
    if (from != null) queryParams['from'] = from.toIso8601String();
    if (to != null) queryParams['to'] = to.toIso8601String();
    if (category != null) queryParams['category'] = category;
    if (active != null) queryParams['active'] = active;

    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.monthlyHistory,
        queryParameters: queryParams,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MonthlySpend.fromJson)
        .toList(growable: false);
  }

  // ─── Budgets ─────────────────────────────────────────────────────────────────

  Future<BudgetsStatusOut> fetchBudgets({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.budgets,
        cancelToken: cancelToken,
      ),
    );
    return BudgetsStatusOut.fromJson(response.data ?? const {});
  }

  /// Empty list is a valid "clear all" — divergence #7.
  Future<BudgetsStatusOut> saveBudgets(
    List<BudgetSetInput> budgets, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.budgets,
        data: BudgetsSetInput(budgets: budgets).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return BudgetsStatusOut.fromJson(response.data ?? const {});
  }

  // ─── Tags ────────────────────────────────────────────────────────────────────

  Future<List<String>> fetchTags({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.tags,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data.whereType<String>().toList(growable: false);
  }

  // ─── Saved Views ─────────────────────────────────────────────────────────────

  Future<List<SubscriptionSavedView>> fetchSavedViews({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.savedViews,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SubscriptionSavedView.fromJson)
        .toList(growable: false);
  }

  Future<SubscriptionSavedView> saveView(
    SubscriptionSavedView view, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.savedViews,
        data: view.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionSavedView.fromJson(response.data ?? const {});
  }

  Future<void> deleteSavedView(String key, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SubscriptionTrackerApiPaths.savedView(Uri.encodeComponent(key)),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Documents ───────────────────────────────────────────────────────────────

  Future<List<SubscriptionDocumentOut>> fetchDocuments(
    String subscriptionId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.documents(subscriptionId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SubscriptionDocumentOut.fromJson)
        .toList(growable: false);
  }

  Future<SubscriptionDocumentOut> createDocument(
    String subscriptionId,
    SubscriptionDocumentCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.documents(subscriptionId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionDocumentOut.fromJson(response.data ?? const {});
  }

  /// divergence #21 — handler keys delete by docID+groupID only; cross-deletes
  /// within the same group are possible. Always validate the in-memory sub.
  Future<void> deleteDocument(
    String subscriptionId,
    String docId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        SubscriptionTrackerApiPaths.document(subscriptionId, docId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Bulk ────────────────────────────────────────────────────────────────────

  Future<SubscriptionBulkReminderResponse> bulkReminder(
    SubscriptionBulkReminderRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.bulkReminder,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionBulkReminderResponse.fromJson(response.data ?? const {});
  }

  /// divergence #10 — content is raw text, not base64.
  Future<SubscriptionExportResponse> exportSubscriptions(
    SubscriptionExportRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.export,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionExportResponse.fromJson(response.data ?? const {});
  }

  // ─── Import ─────────────────────────────────────────────────────────────────

  /// divergence #3 — server enforces 5 MB cap. We pre-validate client-side so
  /// the user gets a friendly error rather than a 413.
  Future<ImportPreview> importPreview({
    required String filePath,
    String? filenameOverride,
    CancelToken? cancelToken,
  }) async {
    final file = File(filePath);
    final length = await file.length();
    if (length > _csvImportMaxBytes) {
      throw CsvTooLargeException(length, _csvImportMaxBytes);
    }
    final bytes = await file.readAsBytes();
    final filename =
        filenameOverride ??
        file.uri.pathSegments.where((s) => s.isNotEmpty).last;
    final form = FormData.fromMap({
      'file': MultipartFile.fromBytes(bytes, filename: filename),
    });
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.importPreview,
        data: form,
        cancelToken: cancelToken,
      ),
    );
    return ImportPreview.fromJson(response.data ?? const {});
  }

  /// divergence #2 — body wraps rows under `rows`; client enforces 1..500.
  /// divergence #23 — failed rows come back per-row; don't treat 200 as
  /// all-or-nothing.
  Future<SubscriptionsImportResult> importCommit({
    required List<TrackedSubscriptionCreate> rows,
    CancelToken? cancelToken,
  }) async {
    if (rows.isEmpty || rows.length > _importRowCap) {
      throw ImportBatchSizeException(rows.length, 1, _importRowCap);
    }
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.importCommit,
        data: {'rows': rows.map((r) => r.toJson()).toList(growable: false)},
        cancelToken: cancelToken,
      ),
    );
    return SubscriptionsImportResult.fromJson(response.data ?? const {});
  }

  // ─── Guard ──────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[SubscriptionTrackerRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
