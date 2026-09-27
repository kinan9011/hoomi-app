import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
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

  /// Returns events for a given day, honoring the current filter.
  List<CalendarEvent> eventsForDay(DateTime day) {
    final key = DateTime.utc(day.year, day.month, day.day);
    final events = eventsByDay[key] ?? const [];
    return events.where((e) {
      if (filter == CalendarFilter.maintenance &&
          e is! CalendarEventMaintenance) {
        return false;
      }
      if (filter == CalendarFilter.subscriptions &&
          e is! CalendarEventSubscription) {
        return false;
      }
      if (filter == CalendarFilter.wardrobe &&
          e is! CalendarEventWardrobePlan) {
        return false;
      }
      return true;
    }).toList();
  }
}

// CRITICAL: No ..load() call — CalendarScreen initState triggers load via
// addPostFrameCallback (same pattern as MaintenanceController).
final calendarControllerProvider =
    StateNotifierProvider<CalendarController, CalendarState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = CalendarController(
        repository: ref.read(calendarRepositoryProvider),
        cancelToken: cancelToken,
      );

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(maintenanceMutated: (_) => ref.invalidateSelf());
        });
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

  /// Load events for [month]. Skips fetch if month is already cached.
  ///
  /// [usableModules] restricts which sources are fetched (Wave 4: a disabled
  /// or premium-locked module must not fire a request) — see
  /// `usableModulesProvider`.
  ///
  /// On success: merges new events into [CalendarState.eventsByDay] and adds
  /// the month key to [CalendarState.loadedMonths].
  /// On failure: sets status to [CalendarLoadStatus.failure] with the error.
  Future<void> loadMonth(
    DateTime month, {
    required Set<String> usableModules,
  }) async {
    final key = DateTime.utc(month.year, month.month);

    // Cache hit — skip fetch entirely.
    if (state.loadedMonths.contains(key)) return;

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

      // Merge new events into existing eventsByDay map.
      final merged = Map<DateTime, List<CalendarEvent>>.from(state.eventsByDay)
        ..addAll(newEvents);

      state = state.copyWith(
        status: CalendarLoadStatus.loaded,
        eventsByDay: merged,
        loadedMonths: {...state.loadedMonths, key},
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[CalendarController] loadMonth failed');
      state = state.copyWith(status: CalendarLoadStatus.failure, error: e);
    } catch (e) {
      printError(e, null, '[CalendarController] loadMonth failed');
      state = state.copyWith(status: CalendarLoadStatus.failure, error: e);
    }
  }

  void setFilter(CalendarFilter filter) {
    state = state.copyWith(filter: filter);
  }

  /// Synchronous helper — returns filtered events for [day] from cached state.
  List<CalendarEvent> getEventsForDay(DateTime day) {
    return state.eventsForDay(day);
  }
}
