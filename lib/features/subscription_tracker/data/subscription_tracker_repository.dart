import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/subscription_tracker_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/subscription_tracker_models.dart';

const int _csvImportMaxBytes = 5 * 1024 * 1024;
const int _importRowCap = 500;
const int _listPageSize = 100;

/// Body for POST actions without input (cancel/reactivate/resume). The Go
/// handlers decode a JSON body unconditionally; an empty body fails with EOF
/// (500), so `{}` must be sent.
const Map<String, dynamic> _emptyBody = <String, dynamic>{};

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

  /// Returns every subscription matching [query], paging through the
  /// server's 100-row cap. Pass `unbounded: true` (export flows only) to get
  /// everything in one request.
  Future<List<TrackedSubscriptionOut>> fetchAllSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async {
    if (query.unbounded) {
      final page = await fetchSubscriptions(
        query: query,
        cancelToken: cancelToken,
      );
      return page.data;
    }
    const pageSize = _listPageSize;
    final merged = <TrackedSubscriptionOut>[];
    var offset = 0;
    // Hard stop guards against a server that ignores `offset`.
    for (var guard = 0; guard < 100; guard++) {
      final page = await fetchSubscriptions(
        query: query.page(limit: pageSize, offset: offset),
        cancelToken: cancelToken,
      );
      merged.addAll(page.data);
      offset += page.data.length;
      if (page.data.length < pageSize || offset >= page.total) break;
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

  /// A 404 means another device already deleted it: the goal state.
  Future<void> deleteSubscription(String id, {CancelToken? cancelToken}) async {
    try {
      await _guard(
        () => _dio.delete<void>(
          SubscriptionTrackerApiPaths.subscription(id),
          cancelToken: cancelToken,
        ),
      );
    } on NotFoundException {
      return;
    }
  }

  // ─── Lifecycle Actions ───────────────────────────────────────────────────────

  Future<TrackedSubscriptionOut> cancelSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SubscriptionTrackerApiPaths.cancel(id),
        data: _emptyBody,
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
        data: _emptyBody,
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
        // Always a JSON object: the handler decodes the body even when no
        // pause date is given, and an empty body fails with EOF.
        data: TrackedSubscriptionPauseInput(pauseUntil: pauseUntil).toJson(),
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
        data: _emptyBody,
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

  /// `GET /subscriptions/monthly-history`. Takes the list endpoint's filters
  /// (category, active, search, tag, status, due, risk, visibility) from
  /// [filter]; its paging/sort fields are not sent. [months] is 1..24.
  Future<List<MonthlySpend>> fetchMonthlyHistory({
    int months = 12,
    SubscriptionListQuery filter = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async {
    final params = filter.toQueryParameters()
      ..removeWhere(
        (k, _) => const {
          'sortKey',
          'sortAsc',
          'limit',
          'offset',
          'unbounded',
        }.contains(k),
      )
      ..['months'] = months.clamp(1, 24);
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        SubscriptionTrackerApiPaths.monthlyHistory,
        queryParameters: params,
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
        data: normalizeExportRequest(request),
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

  /// Maps app-side filter values onto the export handler's vocabulary:
  /// `status` ∈ {active, cancelled, paused} (anything else = all) and
  /// `due` ∈ {all, 7, 30, 90} (anything else is rejected with 400).
  @visibleForTesting
  static Map<String, dynamic> normalizeExportRequest(
    SubscriptionExportRequest request,
  ) {
    final json = request.toJson()..removeWhere((_, v) => v == null);
    final status = switch (request.status?.trim().toLowerCase()) {
      'active' => 'active',
      'cancelled' || 'canceled' || 'inactive' => 'cancelled',
      'paused' => 'paused',
      _ => null,
    };
    if (status == null) {
      json.remove('status');
    } else {
      json['status'] = status;
    }
    final due = switch (request.due?.trim().toLowerCase()) {
      '7' || '7d' => '7',
      '30' || '30d' => '30',
      '90' || '90d' => '90',
      _ => null,
    };
    if (due == null) {
      json.remove('due');
    } else {
      json['due'] = due;
    }
    final category = request.category?.trim();
    if (category == null || category.isEmpty) json.remove('category');
    final search = request.search?.trim();
    if (search == null || search.isEmpty) json.remove('search');
    return json;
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
