import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart';

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  return MaintenanceRepository(ref.watch(dioProvider));
});

class MaintenanceRepository {
  const MaintenanceRepository(this._dio);

  final Dio _dio;

  /// `GET /maintenance`. [status] is `scheduled`, `completed` or `both`
  /// (completed pages come newest first). [filters] passes the server's
  /// `q`, `scheduledFrom/To`, `completedFrom/To`, `dueBefore` and `from/to`
  /// (`YYYY-MM-DD`; `*From` inclusive, `*To` exclusive, `from/to` inclusive).
  Future<MaintenancePage> fetchMaintenance({
    required String status,
    int page = 1,
    int pageSize = 25,
    Map<String, String> filters = const {},
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        ItemsApiPaths.maintenanceList,
        queryParameters: {
          'status': status,
          'page': page,
          'pageSize': pageSize,
          ...filters,
        },
        cancelToken: cancelToken,
      ),
    );
    try {
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return MaintenancePage.fromJson(data);
      }
      if (data is List<dynamic>) {
        final items = data
            .whereType<Map<String, dynamic>>()
            .map(MaintenanceEntrySummary.fromJson)
            .toList(growable: false);
        return MaintenancePage(
          items: items,
          total: items.length,
          page: page,
          pageSize: pageSize,
        );
      }
      return const MaintenancePage();
    } catch (e) {
      printLog('[MaintenanceRepository] parse failed: $e');
      throw Exception('Failed to parse maintenance response');
    }
  }

  /// `PUT /maintenance/{id}` replaces every field (an omitted date, cost,
  /// description or interval is cleared server-side). Only replays full-body
  /// outbox rows queued by older builds; the list actions use [patchEntry].
  Future<MaintenanceEntrySummary> updateEntry(
    String entryId,
    MaintenanceEntryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ItemsApiPaths.maintenance(entryId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  /// `PATCH /maintenance/{id}`: changes only the sent fields (complete:
  /// `{completedDate}`, snooze: `{scheduledDate}`, dates as `YYYY-MM-DD`), so
  /// it can't overwrite another device's edit of the cost or notes.
  Future<void> patchEntry(
    String entryId,
    Map<String, Object?> fields, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.patch<dynamic>(
        ItemsApiPaths.maintenance(entryId),
        data: fields,
        cancelToken: cancelToken,
      ),
    );
  }

  /// A 404 means another device already deleted the entry: the goal state.
  Future<void> deleteEntry(String entryId, {CancelToken? cancelToken}) async {
    try {
      await _guard(
        () => _dio.delete<void>(
          ItemsApiPaths.maintenance(entryId),
          cancelToken: cancelToken,
        ),
      );
    } on NotFoundException {
      return;
    }
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      throw ApiErrorMapper.map(error);
    }
  }
}
