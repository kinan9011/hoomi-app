import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../_shared/module_definitions.dart';
import '../../items/models/item_models.dart';
import '../../maintenance/data/maintenance_repository.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../wardrobe/data/wardrobe_planning_repository.dart';
import '../models/calendar_event.dart';

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository(
    ref.read(maintenanceRepositoryProvider),
    ref.read(subscriptionTrackerRepositoryProvider),
    ref.read(wardrobePlanningRepositoryProvider),
  );
});

class CalendarRepository {
  CalendarRepository(
    this._maintenance,
    this._subscriptionTracker,
    this._wardrobePlanning,
  );

  final MaintenanceRepository _maintenance;
  final SubscriptionTrackerRepository _subscriptionTracker;
  final WardrobePlanningRepository _wardrobePlanning;

  /// Fetches all events (maintenance, subscriptions, wardrobe plans) for the
  /// given [month] (year + month only), restricted to [usableModules] (Wave 4:
  /// an unusable module — disabled, or premium-locked — must not fire a
  /// doomed/402 request). Each source is independently try/catch'd so one
  /// failing source (a flaky endpoint) doesn't blank the whole month.
  ///
  /// Merges results into a [Map<DateTime, List<CalendarEvent>>] keyed
  /// by UTC date (time stripped). Only entries whose date falls within [month]'s
  /// year and month are included.
  Future<Map<DateTime, List<CalendarEvent>>> fetchMonthEvents(
    DateTime month, {
    required Set<String> usableModules,
    CancelToken? cancelToken,
  }) async {
    final map = <DateTime, List<CalendarEvent>>{};

    Future<void> safe(String source, Future<void> Function() body) async {
      try {
        await body();
      } on DioException catch (e) {
        if (e.type == DioExceptionType.cancel) rethrow;
        printError(e, null, '[CalendarRepository] $source failed');
      } catch (e, stackTrace) {
        printError(e, stackTrace, '[CalendarRepository] $source failed');
      }
    }

    if (usableModules.contains(HoomiModule.maintenance.id)) {
      await safe('maintenance', () async {
        final results = await Future.wait([
          _fetchMaintenancePages('scheduled', cancelToken: cancelToken),
          _fetchMaintenancePages('completed', cancelToken: cancelToken),
        ]);
        final allMaintenance = [...results[0], ...results[1]];
        for (final entry in allMaintenance) {
          final date = entry.scheduledDate ?? entry.completedDate;
          if (date == null) continue;
          if (date.year != month.year || date.month != month.month) continue;
          final key = DateTime.utc(date.year, date.month, date.day);
          map.putIfAbsent(key, () => []).add(CalendarEventMaintenance(entry));
        }
      });
    }

    if (usableModules.contains(HoomiModule.subscriptionTracker.id)) {
      await safe('subscriptions', () async {
        final subCal = await _subscriptionTracker.fetchCalendar(
          year: month.year,
          month: month.month,
          cancelToken: cancelToken,
        );
        for (final entry in subCal.days.entries) {
          // Entry key is "yyyy-MM-dd"
          final parts = entry.key.split('-');
          if (parts.length != 3) continue;
          final year = int.tryParse(parts[0]);
          final m = int.tryParse(parts[1]);
          final d = int.tryParse(parts[2]);
          if (year == null || m == null || d == null) continue;
          if (year != month.year || m != month.month) continue;
          final key = DateTime.utc(year, m, d);
          for (final sub in entry.value) {
            map.putIfAbsent(key, () => []).add(CalendarEventSubscription(sub));
          }
        }
      });
    }

    if (usableModules.contains(HoomiModule.wardrobe.id)) {
      await safe('wardrobe', () async {
        final monthKey =
            '${month.year}-${month.month.toString().padLeft(2, '0')}';
        final response = await _wardrobePlanning.fetchMonth(
          month: monthKey,
          cancelToken: cancelToken,
        );
        for (final day in response.days) {
          if (day.date.year != month.year || day.date.month != month.month) {
            continue;
          }
          final key = DateTime.utc(day.date.year, day.date.month, day.date.day);
          for (final plan in day.plans) {
            map
                .putIfAbsent(key, () => [])
                .add(CalendarEventWardrobePlan(plan, day.date));
          }
        }
      });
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
