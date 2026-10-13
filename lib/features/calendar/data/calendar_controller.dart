import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../subscription_tracker/data/subscription_tracker_sync.dart';
import '../models/calendar_event.dart';
import 'calendar_repository.dart';

enum CalendarLoadStatus { initial, loading, loaded, failure }

enum CalendarFilter { all, maintenance, subscriptions, wardrobe }

class CalendarState {
  const CalendarState({
    required this.status,
    required this.eventsByDay,
    required this.loadedMonths,
    this.filter = CalendarFilter.all,
    this.error,
  });

  const CalendarState.initial()
    : status = CalendarLoadStatus.initial,
      eventsByDay = const {},
      loadedMonths = const {},
      filter = CalendarFilter.all,
      error = null;

  final CalendarLoadStatus status;
  final CalendarFilter filter;

  /// All loaded events keyed by UTC date (time stripped: DateTime.utc(y, m, d)).
  /// Merged across all cached months.
  final Map<DateTime, List<CalendarEvent>> eventsByDay;

  /// Cached month keys — each is DateTime.utc(year, month) with day=1 implicit.
  final Set<DateTime> loadedMonths;

  final Object? error;

  CalendarState copyWith({
    CalendarLoadStatus? status,
    Map<DateTime, List<CalendarEvent>>? eventsByDay,
    Set<DateTime>? loadedMonths,
    CalendarFilter? filter,
    Object? error,
    bool clearError = false,
  }) {
    return CalendarState(
      status: status ?? this.status,
      eventsByDay: eventsByDay ?? this.eventsByDay,
      loadedMonths: loadedMonths ?? this.loadedMonths,
      filter: filter ?? this.filter,
      error: clearError ? null : (error ?? this.error),
    );
  }

  bool isMonthLoaded(DateTime month) =>
      loadedMonths.contains(DateTime.utc(month.year, month.month));

  /// Returns events for a given day, honoring the current filter.
  List<CalendarEvent> eventsForDay(DateTime day) {
    final key = DateTime.utc(day.year, day.month, day.day);
    final events = eventsByDay[key] ?? const [];
    return events.where((e) {
      return switch (filter) {
        CalendarFilter.all => true,
        CalendarFilter.maintenance => e is CalendarEventMaintenance,
        CalendarFilter.subscriptions => e is CalendarEventSubscription,
        CalendarFilter.wardrobe => e is CalendarEventWardrobePlan,
      };
    }).toList();
  }

  /// Days of [month] that have at least one event under the current filter,
  /// ascending.
  List<DateTime> eventDaysInMonth(DateTime month) {
    return eventsByDay.keys
        .where(
          (d) =>
              d.year == month.year &&
              d.month == month.month &&
              eventsForDay(d).isNotEmpty,
        )
        .toList()
      ..sort();
  }
}

// CRITICAL: No ..load() — the screen loads whenever it sees `initial`.
final calendarControllerProvider =
    StateNotifierProvider<CalendarController, CalendarState>((ref) {
      // A collection switch rebuilds the controller (back to `initial`); the
      // screen sees that and reloads, so the old collection's events never
      // linger.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = CalendarController(
        repository: ref.read(calendarRepositoryProvider),
        cancelToken: cancelToken,
      );

      // Reload in place rather than ref.invalidateSelf(): invalidation reset
      // the state to `initial` and only the screen's initState ever loaded,
      // so the calendar went blank after any maintenance change.
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            maintenanceMutated: (_) => controller.reload(),
            // The backend's `item.mutation` arrives as itemUpdated and also
            // covers deletes, which delete the item's maintenance entries;
            // renames change the item name shown on maintenance cards.
            itemUpdated: (_) => controller.reload(),
            itemDeleted: (_) => controller.reload(),
            // Subscription writes (`subscriptions.mutation`) arrive through
            // subscriptionTrackerDataRevisionProvider below.
            wardrobePlanMutation: (_) => controller.reload(),
          );
        });
      });
      ref.listen(subscriptionTrackerDataRevisionProvider, (_, _) {
        controller.reload();
      });

      return controller;
    });

class CalendarController extends StateNotifier<CalendarState> {
  CalendarController({
    required CalendarRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const CalendarState.initial());

  final CalendarRepository _repository;
  final CancelToken _cancelToken;

  /// Months with a fetch in flight, so a page swipe racing the first load
  /// doesn't fire the same request twice.
  final Set<DateTime> _inFlight = {};

  /// Months whose forced reload arrived while they were loading: refetched
  /// once that load ends, so a burst of live events can't drop a change.
  final Set<DateTime> _reloadQueued = {};

  DateTime? _lastMonth;
  Set<String> _lastUsableModules = const {};

  /// Load events for [month]. Skips the fetch if the month is already cached,
  /// unless [force] is set.
  ///
  /// [usableModules] restricts which sources are fetched (a disabled or
  /// premium-locked module must not fire a request) — see
  /// `usableModulesProvider`.
  ///
  /// On success the month's days are replaced (so removed events disappear)
  /// and the month is marked loaded. On failure the status becomes
  /// [CalendarLoadStatus.failure]; already loaded months stay visible.
  Future<void> loadMonth(
    DateTime month, {
    required Set<String> usableModules,
    bool force = false,
  }) async {
    final key = DateTime.utc(month.year, month.month);
    _lastMonth = key;
    _lastUsableModules = usableModules;

    if (!force && state.loadedMonths.contains(key)) {
      // Back on a cached month: a stale failure from another month must not
      // keep showing its error banner here.
      if (state.status == CalendarLoadStatus.failure && _inFlight.isEmpty) {
        state = state.copyWith(
          status: CalendarLoadStatus.loaded,
          clearError: true,
        );
      }
      return;
    }
    if (!_inFlight.add(key)) {
      if (force) _reloadQueued.add(key);
      return;
    }

    state = state.copyWith(
      status: CalendarLoadStatus.loading,
      clearError: true,
    );

    try {
      final newEvents = await _repository.fetchMonthEvents(
        month,
        usableModules: usableModules,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;

      final merged = Map<DateTime, List<CalendarEvent>>.from(state.eventsByDay)
        ..removeWhere((d, _) => d.year == key.year && d.month == key.month)
        ..addAll(newEvents);

      _inFlight.remove(key);
      state = state.copyWith(
        status: _inFlight.isEmpty
            ? CalendarLoadStatus.loaded
            : CalendarLoadStatus.loading,
        eventsByDay: merged,
        loadedMonths: {...state.loadedMonths, key},
      );
    } on DioException catch (e) {
      _inFlight.remove(key);
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[CalendarController] loadMonth failed');
      state = state.copyWith(status: CalendarLoadStatus.failure, error: e);
    } catch (e) {
      _inFlight.remove(key);
      if (!mounted) return;
      printError(e, null, '[CalendarController] loadMonth failed');
      state = state.copyWith(status: CalendarLoadStatus.failure, error: e);
    }
    // Only for the month still shown; others refetch when visited.
    if (_reloadQueued.remove(key) && mounted && key == _lastMonth) {
      await loadMonth(key, usableModules: _lastUsableModules, force: true);
    }
  }

  /// Refetches the month last shown and forgets the others, so they refetch
  /// when visited. No-op before the first load (the screen loads on
  /// `initial`). Pass [usableModules] when the enabled modules changed.
  Future<void> reload({Set<String>? usableModules}) async {
    final month = _lastMonth;
    if (!mounted || month == null) return;
    state = state.copyWith(loadedMonths: const {});
    await loadMonth(
      month,
      usableModules: usableModules ?? _lastUsableModules,
      force: true,
    );
  }

  void setFilter(CalendarFilter filter) {
    state = state.copyWith(filter: filter);
  }

  /// Synchronous helper — returns filtered events for [day] from cached state.
  List<CalendarEvent> getEventsForDay(DateTime day) {
    return state.eventsForDay(day);
  }
}
