// ignore_for_file: prefer_initializing_formals

import 'dart:async';

import 'package:dio/dio.dart';

import '../../../core/logging/logs.dart';
import '../../_shared/module_definitions.dart';
import '../../maintenance/data/cached_maintenance_repository.dart';
import '../../subscription_tracker/data/subscription_tracker_repository.dart';
import '../../wardrobe/data/wardrobe_planning_repository.dart';
import '../models/calendar_event.dart';
import 'calendar_repository.dart';
import 'recurrence_expander.dart';

/// Cache-aware decorator that wraps [CalendarRepository] with a Drift-backed
/// maintenance cache + live subscription fetch.
///
/// Phase 163 (Tier 2) extends the items pilot to the calendar:
/// - The maintenance half is served from the [CachedMaintenanceRepository]
///   cache; the calendar never reads `MaintenanceRepository` directly.
/// - The subscription tracker half is online-only and stays live (D-03,
///   ROLLOUT-03). When offline, the calendar returns the maintenance half
///   only — subscriptions simply don't appear in the offline view.
/// - Recurring maintenance entries are expanded into the visible month via
///   [expandMaintenanceOccurrences] so the local recurrence math matches
///   the server's stored-entry behavior exactly (ROLLOUT-02).
///
/// The calendar is a derived view; it has no create/update/delete methods.
class CachedCalendarRepository implements CalendarRepository {
  CachedCalendarRepository({
    required CalendarRepository inner,
    required CachedMaintenanceRepository maintenance,
    required SubscriptionTrackerRepository subscriptionTracker,
    required WardrobePlanningRepository wardrobePlanning,
    required this.activeGroupId,
    required this.onlineStatus,
  }) : _inner = inner,
       _maintenance = maintenance,
       _subscriptionTracker = subscriptionTracker,
       _wardrobePlanning = wardrobePlanning;

  final CalendarRepository _inner;
  final CachedMaintenanceRepository _maintenance;
  final SubscriptionTrackerRepository _subscriptionTracker;
  final WardrobePlanningRepository _wardrobePlanning;
  final int? Function() activeGroupId;
  final OnlineStatusSnapshot onlineStatus;

  @override
  Future<Map<DateTime, List<CalendarEvent>>> fetchMonthEvents(
    DateTime month, {
    required Set<String> usableModules,
    CancelToken? cancelToken,
  }) async {
    final groupId = activeGroupId();
    if (groupId == null) {
      // ignore: discarded_futures
      return _inner.fetchMonthEvents(
        month,
        usableModules: usableModules,
        cancelToken: cancelToken,
      );
    }

    final rangeStart = DateTime.utc(month.year, month.month, 1);
    final rangeEnd = DateTime.utc(month.year, month.month + 1, 0);
    final map = <DateTime, List<CalendarEvent>>{};

    // 1. Maintenance half: read both statuses from the cache via the
    //    maintenance decorator's public fetch path (which is already
    //    cache-aware). Recurrence expansion produces the synthetic
    //    occurrences within the visible month.
    if (usableModules.contains(HoomiModule.maintenance.id)) {
      final scheduledPage = await _maintenance.fetchMaintenance(
        status: 'scheduled',
        page: 1,
        pageSize: 200,
        cancelToken: cancelToken,
      );
      final completedPage = await _maintenance.fetchMaintenance(
        status: 'completed',
        page: 1,
        pageSize: 200,
        cancelToken: cancelToken,
      );
      final maintenanceEntries = [
        ...scheduledPage.items,
        ...completedPage.items,
      ];

      final storedIds = maintenanceEntries.map((e) => e.id).toSet();
      for (final entry in maintenanceEntries) {
        final occurrences = expandMaintenanceOccurrences(
          entry: entry,
          rangeStart: rangeStart,
          rangeEnd: rangeEnd,
          storedEntryIdsForDedup: storedIds,
        );
        for (final occ in occurrences) {
          final key = DateTime.utc(occ.date.year, occ.date.month, occ.date.day);
          map.putIfAbsent(key, () => []).add(CalendarEventMaintenance(entry));
        }
      }
    }

    // 2. Subscription tracker half: live network call. Online-only — skip
    //    when offline to avoid hanging the calendar view on a dead network.
    if (onlineStatus.isOnline &&
        usableModules.contains(HoomiModule.subscriptionTracker.id)) {
      try {
        final subCal = await _subscriptionTracker.fetchCalendar(
          year: month.year,
          month: month.month,
          cancelToken: cancelToken,
        );
        for (final entry in subCal.days.entries) {
          final parts = entry.key.split('-');
          if (parts.length != 3) continue;
          final y = int.tryParse(parts[0]);
          final m = int.tryParse(parts[1]);
          final d = int.tryParse(parts[2]);
          if (y == null || m == null || d == null) continue;
          if (y != month.year || m != month.month) continue;
          final key = DateTime.utc(y, m, d);
          for (final sub in entry.value) {
            map.putIfAbsent(key, () => []).add(CalendarEventSubscription(sub));
          }
        }
      } catch (e) {
        // Subscription call failure is graceful — return the maintenance
        // half without surfacing an error to the caller.
        printLog('[CachedCalendarRepository] subscription fetch failed: $e');
      }
    }

    // 3. Wardrobe plans half: same online-only, best-effort pattern as
    //    subscriptions (Wave 4).
    if (onlineStatus.isOnline &&
        usableModules.contains(HoomiModule.wardrobe.id)) {
      try {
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
      } catch (e) {
        printLog('[CachedCalendarRepository] wardrobe fetch failed: $e');
      }
    }

    return map;
  }
}

/// Tiny adapter that surfaces a boolean `isOnline` from the project's
/// online status provider. Lets the calendar decorator be tested with a
/// simple bool without pulling in a Riverpod Provider for the test.
abstract class OnlineStatusSnapshot {
  bool get isOnline;
}
