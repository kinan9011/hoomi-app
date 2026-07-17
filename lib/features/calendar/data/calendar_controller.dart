import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../items/models/item_models.dart';
import 'calendar_repository.dart';

enum CalendarLoadStatus { initial, loading, loaded, failure }

class CalendarState {
  const CalendarState({
    required this.status,
    required this.eventsByDay,
    required this.loadedMonths,
    this.error,
  });

  const CalendarState.initial()
    : status = CalendarLoadStatus.initial,
      eventsByDay = const {},
      loadedMonths = const {},
      error = null;

  final CalendarLoadStatus status;

  /// All loaded events keyed by UTC date (time stripped: DateTime.utc(y, m, d)).
  /// Merged across all cached months.
  final Map<DateTime, List<MaintenanceEntrySummary>> eventsByDay;

  /// Cached month keys — each is DateTime.utc(year, month) with day=1 implicit.
  final Set<DateTime> loadedMonths;

  final Object? error;

  CalendarState copyWith({
    CalendarLoadStatus? status,
    Map<DateTime, List<MaintenanceEntrySummary>>? eventsByDay,
    Set<DateTime>? loadedMonths,
    Object? error,
    bool clearError = false,
  }) {
    return CalendarState(
      status: status ?? this.status,
      eventsByDay: eventsByDay ?? this.eventsByDay,
      loadedMonths: loadedMonths ?? this.loadedMonths,
      error: clearError ? null : (error ?? this.error),
    );
  }

  /// Synchronous lookup for events on a given day.
  ///
  /// Normalizes [day] to UTC date so it matches the keys in [eventsByDay].
  List<MaintenanceEntrySummary> eventsForDay(DateTime day) {
    final key = DateTime.utc(day.year, day.month, day.day);
    return eventsByDay[key] ?? const [];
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
  /// On success: merges new events into [CalendarState.eventsByDay] and adds
  /// the month key to [CalendarState.loadedMonths].
  /// On failure: sets status to [CalendarLoadStatus.failure] with the error.
  Future<void> loadMonth(DateTime month) async {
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
        cancelToken: _cancelToken,
      );

      // Merge new events into existing eventsByDay map.
      final merged = Map<DateTime, List<MaintenanceEntrySummary>>.from(
        state.eventsByDay,
      )..addAll(newEvents);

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

  /// Synchronous helper — returns events for [day] from cached state.
  ///
  /// Normalizes [day] to UTC date to match [CalendarState.eventsByDay] keys.
  List<MaintenanceEntrySummary> getEventsForDay(DateTime day) {
    final key = DateTime.utc(day.year, day.month, day.day);
    return state.eventsByDay[key] ?? const [];
  }
}
