import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_date.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../items/models/item_models.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'maintenance_repository.dart';

enum MaintenanceFilterStatus { scheduled, completed }

enum MaintenanceLoadStatus { initial, loading, loaded, failure }

/// Server-side date filter (see [maintenanceDateQuery]). [overdue] only
/// applies to the Scheduled tab.
enum MaintenanceDateFilter { all, overdue, thisWeek, thisMonth }

/// `GET /maintenance` query for [filter]: the Scheduled tab filters on the due
/// date, the Completed tab on the completion date. Weeks start on
/// [firstDayOfWeekIndex] (0 = Sunday, as in `MaterialLocalizations`).
Map<String, String> maintenanceDateQuery(
  MaintenanceDateFilter filter, {
  required bool completedTab,
  required DateTime now,
  int firstDayOfWeekIndex = 1,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final DateTime start;
  final DateTime end;
  switch (filter) {
    case MaintenanceDateFilter.all:
      return const {};
    case MaintenanceDateFilter.overdue:
      return completedTab ? const {} : {'dueBefore': apiDateOnly(today)};
    case MaintenanceDateFilter.thisWeek:
      final firstWeekday = firstDayOfWeekIndex == 0 ? 7 : firstDayOfWeekIndex;
      final offset = (today.weekday - firstWeekday) % 7;
      start = DateTime(today.year, today.month, today.day - offset);
      end = DateTime(start.year, start.month, start.day + 7);
    case MaintenanceDateFilter.thisMonth:
      start = DateTime(today.year, today.month);
      end = DateTime(today.year, today.month + 1);
  }
  final prefix = completedTab ? 'completed' : 'scheduled';
  return {'${prefix}From': apiDateOnly(start), '${prefix}To': apiDateOnly(end)};
}

enum MaintenanceAction {
  complete,
  undoComplete,
  snooze,
  delete,
  edit,
  loadMore,
}

enum MaintenanceSnooze { oneWeek, twoWeeks, oneMonth }

/// One-shot feedback for the screen's snackbar. Compared by identity, so two
/// identical failures in a row still show twice.
class MaintenanceNotice {
  MaintenanceNotice(this.action, {this.error, this.date, this.undoable});

  final MaintenanceAction action;

  /// The entry a successful completion can be undone for (see
  /// [maintenanceCanUndoComplete]); null otherwise.
  final MaintenanceEntrySummary? undoable;

  /// Null on success. A [QueuedOfflineException] means "saved offline".
  final Object? error;

  /// The new scheduled date of a successful snooze.
  final DateTime? date;
}

/// Undoing a completion clears `completedDate` again. Safe only for a
/// one-off entry with a due date: completing a recurring one makes the server
/// schedule a follow-up that an undo would leave behind, and an entry without
/// either date is rejected.
bool maintenanceCanUndoComplete(MaintenanceEntrySummary entry) =>
    entry.recurringIntervalDays <= 0 && entry.scheduledDate != null;

/// The date a snooze moves an entry to. Counts from today when the entry is
/// overdue or undated (snoozing a month-old task by a week would leave it
/// overdue), otherwise from its scheduled date. A month later clamps to the
/// last day of the month (Jan 31 → Feb 28, not Mar 3).
DateTime maintenanceSnoozeTarget(
  MaintenanceEntrySummary entry,
  MaintenanceSnooze snooze,
  DateTime now,
) {
  final today = DateTime(now.year, now.month, now.day);
  final scheduled = entry.scheduledDate;
  final base = scheduled == null || scheduled.isBefore(today)
      ? today
      : DateTime(scheduled.year, scheduled.month, scheduled.day);
  return switch (snooze) {
    MaintenanceSnooze.oneWeek => DateTime(base.year, base.month, base.day + 7),
    MaintenanceSnooze.twoWeeks => DateTime(
      base.year,
      base.month,
      base.day + 14,
    ),
    MaintenanceSnooze.oneMonth => DateTime(
      base.year,
      base.month + 1,
      base.day.clamp(1, DateTime(base.year, base.month + 2, 0).day),
    ),
  };
}

class MaintenanceState {
  const MaintenanceState({
    required this.activeTab,
    required this.status,
    required this.entries,
    required this.isLoadingMore,
    required this.currentPage,
    required this.hasMore,
    this.busyIds = const <String>{},
    this.dateFilter = MaintenanceDateFilter.all,
    this.query = '',
    this.error,
    this.notice,
  });

  const MaintenanceState.initial()
    : activeTab = MaintenanceFilterStatus.scheduled,
      status = MaintenanceLoadStatus.initial,
      entries = const <MaintenanceEntrySummary>[],
      busyIds = const <String>{},
      isLoadingMore = false,
      currentPage = 1,
      hasMore = true,
      dateFilter = MaintenanceDateFilter.all,
      query = '',
      error = null,
      notice = null;

  final MaintenanceFilterStatus activeTab;
  final MaintenanceLoadStatus status;
  final List<MaintenanceEntrySummary> entries;

  /// Entries with a mutation in flight. Per entry, so completing one task
  /// doesn't turn every card's button into a spinner.
  final Set<String> busyIds;
  final bool isLoadingMore;
  final int currentPage;
  final bool hasMore;
  final MaintenanceDateFilter dateFilter;

  /// Server-side text search (`q`: entry or item name).
  final String query;
  final Object? error;
  final MaintenanceNotice? notice;

  bool get isSubmitting => busyIds.isNotEmpty;

  /// True when a date filter or search narrows the list.
  bool get isFiltered =>
      dateFilter != MaintenanceDateFilter.all || query.isNotEmpty;

  MaintenanceState copyWith({
    MaintenanceFilterStatus? activeTab,
    MaintenanceLoadStatus? status,
    List<MaintenanceEntrySummary>? entries,
    Set<String>? busyIds,
    bool? isLoadingMore,
    int? currentPage,
    bool? hasMore,
    MaintenanceDateFilter? dateFilter,
    String? query,
    Object? error,
    bool clearError = false,
    MaintenanceNotice? notice,
  }) {
    return MaintenanceState(
      activeTab: activeTab ?? this.activeTab,
      status: status ?? this.status,
      entries: entries ?? this.entries,
      busyIds: busyIds ?? this.busyIds,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      dateFilter: dateFilter ?? this.dateFilter,
      query: query ?? this.query,
      error: clearError ? null : (error ?? this.error),
      notice: notice ?? this.notice,
    );
  }
}

// CRITICAL: No ..load() — the screen loads whenever it sees `initial`.
final maintenanceControllerProvider =
    StateNotifierProvider<MaintenanceController, MaintenanceState>((ref) {
      // A collection switch rebuilds the controller (back to `initial`); the
      // screen sees that and reloads, so the old collection's list never
      // lingers.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = MaintenanceController(
        repository: ref.read(maintenanceRepositoryProvider),
        cancelToken: cancelToken,
      );

      // Reload in place rather than ref.invalidateSelf(): invalidation reset
      // the tab to Scheduled and left the screen on a spinner forever, since
      // only the screen's initState ever calls load().
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            maintenanceMutated: (_) => controller.reloadIfStarted(),
          );
        });
      });

      return controller;
    });

class MaintenanceController extends StateNotifier<MaintenanceState> {
  MaintenanceController({
    required MaintenanceRepository repository,
    required CancelToken cancelToken,
    DateTime Function()? clock,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _clock = clock ?? DateTime.now,
       super(const MaintenanceState.initial());

  static const pageSize = 25;

  final MaintenanceRepository _repository;
  final CancelToken _cancelToken;
  final DateTime Function() _clock;
  Timer? _searchDebounce;
  int _firstDayOfWeekIndex = 1;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Map<String, String> _filters() => {
    ...maintenanceDateQuery(
      state.dateFilter,
      completedTab: state.activeTab == MaintenanceFilterStatus.completed,
      now: _clock(),
      firstDayOfWeekIndex: _firstDayOfWeekIndex,
    ),
    if (state.query.isNotEmpty) 'q': state.query,
  };

  /// Bumped by every [load] / tab switch so a response for a superseded
  /// request (e.g. the Scheduled page arriving after switching to Completed)
  /// is dropped instead of rendered under the wrong tab.
  int _generation = 0;

  Future<void> load() async {
    final generation = ++_generation;
    state = state.copyWith(
      status: state.entries.isEmpty
          ? MaintenanceLoadStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final page = await _repository.fetchMaintenance(
        status: state.activeTab.name,
        page: 1,
        pageSize: pageSize,
        filters: _filters(),
        cancelToken: _cancelToken,
      );
      if (!mounted || generation != _generation) return;
      state = state.copyWith(
        status: MaintenanceLoadStatus.loaded,
        entries: page.items,
        currentPage: 1,
        hasMore: page.total > page.items.length,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadFailed(e, generation);
    } catch (error) {
      _onLoadFailed(error, generation);
    }
  }

  void _onLoadFailed(Object error, int generation) {
    if (!mounted || generation != _generation) return;
    printError(error, null, '[MaintenanceController] load failed');
    state = state.copyWith(
      status: MaintenanceLoadStatus.failure,
      error: error,
      isLoadingMore: false,
    );
  }

  /// Live-event refresh: a no-op before the screen's first load and after
  /// disposal.
  void reloadIfStarted() {
    if (mounted && state.status != MaintenanceLoadStatus.initial) load();
  }

  Future<void> loadMore() async {
    if (!state.hasMore ||
        state.status != MaintenanceLoadStatus.loaded ||
        state.isLoadingMore) {
      return;
    }
    final generation = _generation;
    state = state.copyWith(isLoadingMore: true);

    try {
      final nextPage = state.currentPage + 1;
      final page = await _repository.fetchMaintenance(
        status: state.activeTab.name,
        page: nextPage,
        pageSize: pageSize,
        filters: _filters(),
        cancelToken: _cancelToken,
      );
      if (!mounted || generation != _generation) return;
      // An entry completed or added between pages shifts the offsets; skip
      // ids already shown instead of rendering a duplicate card.
      final seen = {for (final e in state.entries) e.id};
      final allEntries = [
        ...state.entries,
        ...page.items.where((e) => !seen.contains(e.id)),
      ];
      state = state.copyWith(
        entries: allEntries,
        currentPage: nextPage,
        hasMore: page.items.isNotEmpty && page.total > nextPage * pageSize,
        isLoadingMore: false,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      if (!mounted || generation != _generation) return;
      printError(error, null, '[MaintenanceController] loadMore failed');
      state = state.copyWith(
        isLoadingMore: false,
        notice: MaintenanceNotice(MaintenanceAction.loadMore, error: error),
      );
    }
  }

  void switchTab(MaintenanceFilterStatus tab) {
    if (tab == state.activeTab &&
        state.status != MaintenanceLoadStatus.initial) {
      return;
    }
    state = state.copyWith(
      activeTab: tab,
      entries: const [],
      status: MaintenanceLoadStatus.loading,
      isLoadingMore: false,
      currentPage: 1,
      hasMore: true,
      dateFilter: MaintenanceDateFilter.all,
      clearError: true,
    );
    load();
  }

  /// Filters on the server, so every match is reachable without paging
  /// through unrelated entries first.
  void setDateFilter(MaintenanceDateFilter filter, {int? firstDayOfWeekIndex}) {
    _firstDayOfWeekIndex = firstDayOfWeekIndex ?? _firstDayOfWeekIndex;
    if (filter == state.dateFilter) return;
    state = state.copyWith(dateFilter: filter, currentPage: 1, hasMore: true);
    load();
  }

  /// Drops the date filter and the search.
  void clearFilters() {
    _searchDebounce?.cancel();
    if (!state.isFiltered) return;
    state = state.copyWith(
      dateFilter: MaintenanceDateFilter.all,
      query: '',
      currentPage: 1,
      hasMore: true,
    );
    load();
  }

  /// Debounced server search; clearing applies at once.
  void setQuery(String query) {
    _searchDebounce?.cancel();
    final trimmed = query.trim();
    void apply() {
      if (!mounted || trimmed == state.query) return;
      state = state.copyWith(query: trimmed, currentPage: 1, hasMore: true);
      load();
    }

    if (trimmed.isEmpty) {
      apply();
    } else {
      _searchDebounce = Timer(
        Duration(milliseconds: Env.searchDebounceMsec),
        apply,
      );
    }
  }

  /// Sends only the completion date (PATCH), so a concurrent edit of the
  /// cost or notes on another device survives.
  Future<bool> markComplete(MaintenanceEntrySummary entry) => _mutate(
    entry.id,
    MaintenanceAction.complete,
    () => _repository.patchEntry(entry.id, {
      'completedDate': apiDateOnly(_clock()),
    }, cancelToken: _cancelToken),
    undoable: maintenanceCanUndoComplete(entry) ? entry : null,
  );

  /// Reverts [markComplete] (PATCH `completedDate: ""` clears it).
  Future<bool> undoComplete(MaintenanceEntrySummary entry) => _mutate(
    entry.id,
    MaintenanceAction.undoComplete,
    () => _repository.patchEntry(entry.id, {
      'completedDate': '',
    }, cancelToken: _cancelToken),
  );

  Future<bool> snooze(MaintenanceEntrySummary entry, MaintenanceSnooze by) =>
      snoozeToDate(entry, maintenanceSnoozeTarget(entry, by, _clock()));

  Future<bool> snoozeToDate(
    MaintenanceEntrySummary entry,
    DateTime newScheduledDate,
  ) {
    final date = DateTime(
      newScheduledDate.year,
      newScheduledDate.month,
      newScheduledDate.day,
    );
    return _mutate(
      entry.id,
      MaintenanceAction.snooze,
      () => _repository.patchEntry(entry.id, {
        'scheduledDate': apiDateOnly(date),
      }, cancelToken: _cancelToken),
      date: date,
    );
  }

  /// Saves the edit form. Works offline (the repository queues the PUT and
  /// patches the module cache); the form shows its own inline error on false.
  Future<bool> updateEntry(String entryId, MaintenanceEntryUpdate request) =>
      _mutate(
        entryId,
        MaintenanceAction.edit,
        () => _repository.updateEntry(
          entryId,
          request,
          cancelToken: _cancelToken,
        ),
      );

  Future<bool> deleteEntry(String entryId) => _mutate(
    entryId,
    MaintenanceAction.delete,
    () => _repository.deleteEntry(entryId, cancelToken: _cancelToken),
  );

  /// Runs one entry mutation, then reloads the list. A write queued in the
  /// offline outbox counts as success and is reported as "saved offline".
  /// Returns false only when the change did not take.
  Future<bool> _mutate(
    String entryId,
    MaintenanceAction action,
    Future<void> Function() request, {
    DateTime? date,
    MaintenanceEntrySummary? undoable,
  }) async {
    if (state.busyIds.contains(entryId)) return false;
    state = state.copyWith(busyIds: {...state.busyIds, entryId});

    Object? error;
    try {
      await request();
    } on QueuedOfflineException catch (e) {
      error = e;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      error = e;
    } catch (e) {
      error = e;
    }
    if (!mounted) return false;

    final failed = error != null && error is! QueuedOfflineException;
    if (failed) {
      printError(error, null, '[MaintenanceController] ${action.name} failed');
    }
    // A 404 means another device deleted the entry: drop it from the list.
    if (!failed || error is NotFoundException) {
      await load();
      if (!mounted) return true;
    }
    state = state.copyWith(
      busyIds: {...state.busyIds}..remove(entryId),
      notice: MaintenanceNotice(
        action,
        error: error,
        date: date,
        undoable: error == null ? undoable : null,
      ),
    );
    return !failed;
  }

  /// Pull-to-refresh: reloads page 1 while the current list stays visible
  /// (the indicator is the feedback; blanking the list made it flash).
  Future<void> refresh() => load();
}
