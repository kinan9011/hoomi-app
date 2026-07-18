import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../items/models/item_models.dart';
import '../../maintenance/data/maintenance_repository.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../subscription_tracker/models/subscription_tracker_models.dart';
import '../models/calendar_event.dart';

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository(
    ref.read(maintenanceRepositoryProvider),
    ref.read(subscriptionTrackerRepositoryProvider),
  );
});

class CalendarRepository {
  CalendarRepository(this._maintenance, this._subscriptionTracker);

  final MaintenanceRepository _maintenance;
  final SubscriptionTrackerRepository _subscriptionTracker;

  /// Fetches all events (maintenance & subscriptions) for the given [month] (year + month only).
  ///
  /// Merges results into a [Map<DateTime, List<CalendarEvent>>] keyed
  /// by UTC date (time stripped). Only entries whose date falls within [month]'s
  /// year and month are included.
  Future<Map<DateTime, List<CalendarEvent>>> fetchMonthEvents(
    DateTime month, {
    CancelToken? cancelToken,
  }) async {
    final results = await Future.wait([
      _fetchMaintenancePages('scheduled', cancelToken: cancelToken),
      _fetchMaintenancePages('completed', cancelToken: cancelToken),
      _subscriptionTracker.fetchCalendar(
        year: month.year,
        month: month.month,
        cancelToken: cancelToken,
      ),
    ]);

    final scheduled = results[0] as List<MaintenanceEntrySummary>;
    final completed = results[1] as List<MaintenanceEntrySummary>;
    final subCal = results[2] as SubscriptionCalendarOut;

    final allMaintenance = [...scheduled, ...completed];

    final map = <DateTime, List<CalendarEvent>>{};

    // 1. Add maintenance
    for (final entry in allMaintenance) {
      final date = entry.scheduledDate ?? entry.completedDate;
      if (date == null) continue;

      // Filter: only include entries whose date is in the requested month.
      if (date.year != month.year || date.month != month.month) continue;

      // CRITICAL: normalize key to UTC date with no time component.
      final key = DateTime.utc(date.year, date.month, date.day);
      map.putIfAbsent(key, () => []).add(CalendarEventMaintenance(entry));
    }

    // 2. Add subscriptions
    for (final entry in subCal.days.entries) {
      // Entry key is "yyyy-MM-dd"
      final parts = entry.key.split('-');
      if (parts.length == 3) {
        final year = int.tryParse(parts[0]);
        final m = int.tryParse(parts[1]);
        final d = int.tryParse(parts[2]);
        if (year != null && m != null && d != null) {
          if (year != month.year || m != month.month) continue;
          final key = DateTime.utc(year, m, d);
          for (final sub in entry.value) {
            map.putIfAbsent(key, () => []).add(CalendarEventSubscription(sub));
          }
        }
      }
    }

    return map;
  }

  Future<List<MaintenanceEntrySummary>> _fetchMaintenancePages(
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
