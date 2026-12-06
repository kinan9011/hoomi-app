import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_date.dart';
import '../../../core/logging/logs.dart';
import '../../../core/network/connectivity_service.dart';
import '../../../core/utils/calendar_days.dart';
import '../../_shared/module_definitions.dart';
import '../../items/models/item_models.dart';
import '../../maintenance/data/maintenance_repository.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../wardrobe/data/wardrobe_planning_repository.dart';
import '../models/calendar_event.dart';
import 'recurrence_expander.dart';

/// Reports whether the device is online at call time. Subscriptions and
/// wardrobe plans are online-only, so the calendar skips them offline rather
/// than waiting on a dead network. Tests override this with a fixed value.
final calendarIsOnlineProvider = Provider<bool Function()>(
  (ref) =>
      () => ref.read(onlineStatusProvider).valueOrNull ?? true,
);

final calendarRepositoryProvider = Provider<CalendarRepository>((ref) {
  return CalendarRepository(
    ref.read(maintenanceRepositoryProvider),
    ref.read(subscriptionTrackerRepositoryProvider),
    ref.read(wardrobePlanningRepositoryProvider),
    isOnline: ref.read(calendarIsOnlineProvider),
  );
});

/// A derived, read-only view over maintenance, subscription renewals and
/// wardrobe plans. It has no create/update/delete methods.
///
/// In production the maintenance half goes through the Drift-backed
/// `CachedMaintenanceRepository` (see `cached_calendar_repository_provider`),
/// so it keeps working offline; the other two halves are online-only.
class CalendarRepository {
  CalendarRepository(
    this._maintenance,
    this._subscriptionTracker,
    this._wardrobePlanning, {
    bool Function()? isOnline,
  }) : _isOnline = isOnline ?? _alwaysOnline;

  static bool _alwaysOnline() => true;

  final MaintenanceRepository _maintenance;
  final SubscriptionTrackerRepository _subscriptionTracker;
  final WardrobePlanningRepository _wardrobePlanning;
  final bool Function() _isOnline;

  static const _maintenancePageSize = 200;

  /// Fetches all events (maintenance, subscriptions, wardrobe plans) for the
  /// given [month] (year + month only), restricted to [usableModules] (an
  /// unusable module — disabled, or premium-locked — must not fire a
  /// doomed/402 request).
  ///
  /// Sources load in parallel and fail independently, so one flaky endpoint
  /// doesn't blank the month. Only when every requested source fails does
  /// this throw, so the screen shows an error instead of a false "nothing
  /// scheduled".
  ///
  /// Keys are UTC dates (time stripped). Only days inside [month] are
  /// included; each day lists maintenance, then renewals, then outfit plans.
  Future<Map<DateTime, List<CalendarEvent>>> fetchMonthEvents(
    DateTime month, {
    required Set<String> usableModules,
    CancelToken? cancelToken,
  }) async {
    final online = _isOnline();
    final sources =
        <String, Future<List<(DateTime, CalendarEvent)>> Function()>{
          if (usableModules.contains(HoomiModule.maintenance.id))
            'maintenance': () => _maintenanceEvents(month, cancelToken),
          if (online &&
              usableModules.contains(HoomiModule.subscriptionTracker.id))
            'subscriptions': () => _subscriptionEvents(month, cancelToken),
          if (online && usableModules.contains(HoomiModule.wardrobe.id))
            'wardrobe': () => _wardrobeEvents(month, cancelToken),
        };

    final results = await Future.wait(
      sources.entries.map((source) => _attempt(source.key, source.value)),
    );

    final failures = results.whereType<_SourceFailure>().toList();
    if (sources.isNotEmpty && failures.length == sources.length) {
      throw failures.first.error;
    }

    final map = <DateTime, List<CalendarEvent>>{};
    for (final events in results.whereType<List<(DateTime, CalendarEvent)>>()) {
      for (final (day, event) in events) {
        if (day.year != month.year || day.month != month.month) continue;
        map.putIfAbsent(day, () => []).add(event);
      }
    }
    return map;
  }

  /// Runs one source, returning its events or a [_SourceFailure]. A cancel
  /// is rethrown so the controller can drop the whole load.
  Future<Object> _attempt(
    String source,
    Future<List<(DateTime, CalendarEvent)>> Function() body,
  ) async {
    try {
      return await body();
    } on DioException catch (e, stackTrace) {
      if (e.type == DioExceptionType.cancel) rethrow;
      printError(e, stackTrace, '[CalendarRepository] $source failed');
      return _SourceFailure(e);
    } catch (e, stackTrace) {
      printError(e, stackTrace, '[CalendarRepository] $source failed');
      return _SourceFailure(e);
    }
  }

  Future<List<(DateTime, CalendarEvent)>> _maintenanceEvents(
    DateTime month,
    CancelToken? cancelToken,
  ) async {
    final rangeStart = DateTime.utc(month.year, month.month, 1);
    final rangeEnd = DateTime.utc(month.year, month.month + 1, 0);
    // One range-filtered call: open entries scheduled in the month, entries
    // completed in it, and recurring open entries scheduled before its end
    // (projected below).
    final entries = await _fetchMaintenancePages({
      'from': apiDateOnly(rangeStart),
      'to': apiDateOnly(rangeEnd),
    }, cancelToken);
    return [
      for (final entry in entries)
        for (final occurrence in expandMaintenanceOccurrences(
          entry: entry,
          rangeStart: rangeStart,
          rangeEnd: rangeEnd,
        ))
          (occurrence.date, CalendarEventMaintenance(entry, occurrence.date)),
    ];
  }

  Future<List<MaintenanceEntrySummary>> _fetchMaintenancePages(
    Map<String, String> filters,
    CancelToken? cancelToken,
  ) async {
    final allItems = <MaintenanceEntrySummary>[];
    for (var page = 1; ; page++) {
      final result = await _maintenance.fetchMaintenance(
        status: 'both',
        page: page,
        pageSize: _maintenancePageSize,
        filters: filters,
        cancelToken: cancelToken,
      );
      allItems.addAll(result.items);
      // An empty page ends the loop even if `total` over-counts, which used
      // to spin forever.
      if (result.items.isEmpty || allItems.length >= result.total) break;
    }
    return allItems;
  }

  Future<List<(DateTime, CalendarEvent)>> _subscriptionEvents(
    DateTime month,
    CancelToken? cancelToken,
  ) async {
    final subCal = await _subscriptionTracker.fetchCalendar(
      year: month.year,
      month: month.month,
      cancelToken: cancelToken,
    );
    // The server projects every renewal into the month, so a subscription
    // can sit on several days (weekly ones four or five times).
    final out = <(DateTime, CalendarEvent)>[];
    final days = subCal.days.keys.toList()..sort();
    for (final dayKey in days) {
      // Keys are "yyyy-MM-dd".
      final parts = dayKey.split('-');
      if (parts.length != 3) continue;
      final y = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final d = int.tryParse(parts[2]);
      if (y == null || m == null || d == null) continue;
      final day = DateTime.utc(y, m, d);
      for (final sub in subCal.days[dayKey]!) {
        out.add((day, CalendarEventSubscription(sub)));
      }
    }
    return out;
  }

  Future<List<(DateTime, CalendarEvent)>> _wardrobeEvents(
    DateTime month,
    CancelToken? cancelToken,
  ) async {
    final monthKey =
        '${month.year.toString().padLeft(4, '0')}-'
        '${month.month.toString().padLeft(2, '0')}';
    final response = await _wardrobePlanning.fetchMonth(
      month: monthKey,
      cancelToken: cancelToken,
    );
    return [
      for (final day in response.days)
        for (final plan in day.plans)
          (calendarDate(day.date), CalendarEventWardrobePlan(plan, day.date)),
    ];
  }
}

class _SourceFailure {
  const _SourceFailure(this.error);
  final Object error;
}
