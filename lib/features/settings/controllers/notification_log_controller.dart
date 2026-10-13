import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import 'active_group_notifier.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class NotificationLogState {
  const NotificationLogState({
    required this.entries,
    required this.isClearing,
    this.topicFilter,
    this.statusFilter,
    this.notifierNames = const {},
    this.topics = const [],
    this.actionError,
    this.hasMore = false,
    this.isLoadingMore = false,
  });

  const NotificationLogState.initial()
    : entries = const AsyncLoading(),
      isClearing = false,
      topicFilter = null,
      statusFilter = null,
      notifierNames = const {},
      topics = const [],
      actionError = null,
      hasMore = false,
      isLoadingMore = false;

  final AsyncValue<List<NotificationLogEntry>> entries;
  final bool isClearing;
  final String? topicFilter;
  final String? statusFilter;

  /// Notifier id → name, so rows show "Family Telegram" instead of a UUID.
  /// Empty when the notifiers could not be loaded.
  final Map<String, String> notifierNames;

  /// Every topic in the collection's log (GET /notifications/topics), for
  /// the topic filter. Module event names like `food.expiring`.
  final List<String> topics;

  /// Last failed clear or load-more; the loaded entries stay visible.
  final Object? actionError;

  /// The last page was full, so older entries may exist.
  final bool hasMore;
  final bool isLoadingMore;

  NotificationLogState copyWith({
    AsyncValue<List<NotificationLogEntry>>? entries,
    bool? isClearing,
    String? Function()? topicFilter,
    String? Function()? statusFilter,
    Map<String, String>? notifierNames,
    List<String>? topics,
    Object? Function()? actionError,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return NotificationLogState(
      entries: entries ?? this.entries,
      isClearing: isClearing ?? this.isClearing,
      topicFilter: topicFilter != null ? topicFilter() : this.topicFilter,
      statusFilter: statusFilter != null ? statusFilter() : this.statusFilter,
      notifierNames: notifierNames ?? this.notifierNames,
      topics: topics ?? this.topics,
      actionError: actionError != null ? actionError() : this.actionError,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

final notificationLogControllerProvider =
    StateNotifierProvider<NotificationLogController, NotificationLogState>((
      ref,
    ) {
      // Rebuild (and reload) on login/logout and collection switch, so a
      // switch never shows the previous collection's data.
      ref.watch(activeAuthTokenProvider);
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return NotificationLogController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class NotificationLogController extends StateNotifier<NotificationLogState> {
  NotificationLogController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const NotificationLogState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;
  int _generation = 0;

  static const pageSize = 50;

  Future<void> load() async {
    // A filter change while a load is in flight must not be overwritten by
    // the older, unfiltered result.
    final generation = ++_generation;
    state = state.copyWith(
      entries: const AsyncLoading(),
      isLoadingMore: false,
    );
    if (state.notifierNames.isEmpty) unawaited(_loadNotifierNames());
    unawaited(_loadTopics());
    try {
      final result = await _repository.fetchNotificationLog(
        topic: state.topicFilter,
        status: state.statusFilter,
        limit: pageSize,
        cancelToken: _cancelToken,
      );
      if (mounted && generation == _generation) {
        state = state.copyWith(
          entries: AsyncData(result),
          hasMore: result.length == pageSize,
        );
      }
    } catch (e, st) {
      if (e is DioException && e.type == DioExceptionType.cancel) return;
      printError(e, st, '[NotificationLogController] load failed');
      if (mounted && generation == _generation) {
        state = state.copyWith(entries: AsyncError(e, st));
      }
    }
  }

  /// Loads the next (older) page, keyed on the last entry's `sentAt`.
  Future<void> loadMore() async {
    final current = state.entries.valueOrNull;
    if (current == null || current.isEmpty) return;
    if (!state.hasMore || state.isLoadingMore) return;
    final generation = _generation;
    state = state.copyWith(isLoadingMore: true, actionError: () => null);
    try {
      final page = await _repository.fetchNotificationLog(
        topic: state.topicFilter,
        status: state.statusFilter,
        limit: pageSize,
        before: current.last.sentAt,
        cancelToken: _cancelToken,
      );
      if (!mounted || generation != _generation) return;
      state = state.copyWith(
        entries: AsyncData([...current, ...page]),
        hasMore: page.length == pageSize,
        isLoadingMore: false,
      );
    } catch (e, st) {
      if (e is DioException && e.type == DioExceptionType.cancel) return;
      printError(e, st, '[NotificationLogController] loadMore failed');
      if (mounted && generation == _generation) {
        state = state.copyWith(isLoadingMore: false, actionError: () => e);
      }
    }
  }

  Future<void> _loadTopics() async {
    try {
      final topics = await _repository.fetchNotificationLogTopics(
        cancelToken: _cancelToken,
      );
      if (mounted) state = state.copyWith(topics: topics);
    } catch (_) {
      // The filter then offers only "All topics" (plus the active one).
    }
  }

  Future<void> _loadNotifierNames() async {
    try {
      final notifiers = await _repository.fetchNotifiers(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        notifierNames: {for (final n in notifiers) n.id: n.name},
      );
    } catch (_) {
      // Optional decoration: rows fall back to a generic label.
    }
  }

  void setTopicFilter(String? topic) {
    if (topic == state.topicFilter) return;
    state = state.copyWith(topicFilter: () => topic);
    load();
  }

  void setStatusFilter(String? status) {
    if (status == state.statusFilter) return;
    state = state.copyWith(statusFilter: () => status);
    load();
  }

  /// Clears the whole log. Returns true on success; on failure the entries
  /// stay and [NotificationLogState.actionError] is set.
  Future<bool> clearLog() async {
    if (state.isClearing) return false;
    state = state.copyWith(isClearing: true, actionError: () => null);
    try {
      await _repository.clearNotificationLog(cancelToken: _cancelToken);
      state = state.copyWith(
        isClearing: false,
        entries: const AsyncData([]),
        hasMore: false,
        topics: const [],
      );
      return true;
    } catch (e, st) {
      if (e is DioException && e.type == DioExceptionType.cancel) return false;
      printError(e, st, '[NotificationLogController] clearLog failed');
      if (mounted) {
        state = state.copyWith(isClearing: false, actionError: () => e);
      }
      return false;
    }
  }

  /// Re-sends the failed entries, then reloads. Null on failure (the
  /// error is in [NotificationLogState.actionError]).
  Future<({int retried, int succeeded})?> retryFailed() async {
    state = state.copyWith(actionError: () => null);
    try {
      final result = await _repository.retryNotificationLog(
        cancelToken: _cancelToken,
      );
      await load();
      return result;
    } catch (e, st) {
      if (e is DioException && e.type == DioExceptionType.cancel) return null;
      printError(e, st, '[NotificationLogController] retryFailed failed');
      if (mounted) state = state.copyWith(actionError: () => e);
      return null;
    }
  }
}
