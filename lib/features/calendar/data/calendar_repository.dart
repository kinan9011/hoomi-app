import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../items/models/item_models.dart';
import '../../maintenance/data/maintenance_repository.dart';

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository(ref.read(maintenanceRepositoryProvider));
});

class CalendarRepository {
  CalendarRepository(this._maintenance);

  final MaintenanceRepository _maintenance;

  /// Fetches all maintenance entries for the given [month] (year + month only).
  ///
  /// Fetches ALL pages for both 'scheduled' and 'completed' status in parallel,
  /// merges results into a [Map<DateTime, List<MaintenanceEntrySummary>>] keyed
  /// by UTC date (time stripped). Only entries whose date falls within [month]'s
  /// year and month are included.
  ///
  /// Throws if either parallel fetch fails — CalendarController catches and sets
  /// failure state.
  Future<Map<DateTime, List<MaintenanceEntrySummary>>> fetchMonthEvents(
    DateTime month, {
    CancelToken? cancelToken,
  }) async {
    final results = await Future.wait([
      _fetchAllPages('scheduled', cancelToken: cancelToken),
      _fetchAllPages('completed', cancelToken: cancelToken),
    ]);

    final allEntries = [...results[0], ...results[1]];

    final map = <DateTime, List<MaintenanceEntrySummary>>{};
    for (final entry in allEntries) {
      final date = entry.scheduledDate ?? entry.completedDate;
      if (date == null) continue;

      // Filter: only include entries whose date is in the requested month.
      if (date.year != month.year || date.month != month.month) continue;

      // CRITICAL: normalize key to UTC date with no time component.
      final key = DateTime.utc(date.year, date.month, date.day);
      map.putIfAbsent(key, () => []).add(entry);
    }

    return map;
  }

  Future<List<MaintenanceEntrySummary>> _fetchAllPages(
    String status, {
    CancelToken? cancelToken,
  }) async {
    final allItems = <MaintenanceEntrySummary>[];
    int page = 1;
    const pageSize = 50;
    while (true) {
      final result = await _maintenance.fetchMaintenance(
        status: status,
        page: page,
        pageSize: pageSize,
        cancelToken: cancelToken,
      );
      allItems.addAll(result.items);
      if (allItems.length >= result.total) break;
      page++;
    }
    return allItems;
  }
}
