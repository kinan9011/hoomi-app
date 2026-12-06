import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../data/notifications_repository.dart';
import '../models/notification_models.dart';

class NotificationsState {
  const NotificationsState({
    required this.notifications,
    required this.currentPage,
    required this.hasMore,
    required this.isLoadingMore,
    required this.unreadCount,
    this.unreadOnly = false,
    this.sectionError,
  });

  const NotificationsState.initial()
    : notifications = const AsyncLoading(),
      currentPage = 1,
      hasMore = true,
      isLoadingMore = false,
      unreadCount = 0,
      unreadOnly = false,
      sectionError = null;

  final AsyncValue<List<AppNotification>> notifications;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final int unreadCount;

  /// "Unread" filter, applied by the server (`read=false`, SN12).
  final bool unreadOnly;

  /// Set when loading the next page failed; the list keeps what it has.
  final String? sectionError;

  NotificationsState copyWith({
    AsyncValue<List<AppNotification>>? notifications,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    int? unreadCount,
    bool? unreadOnly,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return NotificationsState(
      notifications: notifications ?? this.notifications,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      unreadCount: unreadCount ?? this.unreadCount,
      unreadOnly: unreadOnly ?? this.unreadOnly,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

/// A notification hidden by a swipe, kept so the delete can be undone.
typedef RemovedNotification = ({AppNotification item, int index});

final notificationsControllerProvider =
    StateNotifierProvider<NotificationsController, NotificationsState>((ref) {
      // The feed is per user (the backend ignores the collection), so rebuild
      // on sign-in/out: a new account must never see the previous user's
      // list or badge. A token refresh keeps it non-null, so no rebuild.
      final signedIn = ref.watch(
        activeAuthTokenProvider.select((token) => token != null),
      );
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = NotificationsController(
        repository: ref.watch(notificationsRepositoryProvider),
        cancelToken: cancelToken,
      );
      if (signedIn) {
        controller
          ..load()
          ..fetchUnreadCount();
      }

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(notificationReceived: (_) => controller.refresh());
        });
      });

      return controller;
    });

class NotificationsController extends StateNotifier<NotificationsState> {
  NotificationsController({
    required NotificationsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const NotificationsState.initial());

  final NotificationsRepository _repository;
  final CancelToken _cancelToken;

  /// Page size sent as `limit`; a shorter page means the list is exhausted.
  static const pageSize = 20;

  /// Bumped by every first-page fetch so a slower, older page result
  /// (e.g. an in-flight loadMore) cannot overwrite the fresh list.
  int _generation = 0;

  List<AppNotification>? get _items => state.notifications.valueOrNull;

  bool? get _readFilter => state.unreadOnly ? false : null;

  /// Full reload with a loading state (first open, retry after an error).
  Future<void> load() async {
    state = state.copyWith(
      notifications: const AsyncLoading(),
      currentPage: 1,
      hasMore: true,
      isLoadingMore: false,
      clearSectionError: true,
    );
    await _fetchFirstPage(keepOnError: false);
  }

  /// Reloads page 1 while keeping the current list on screen
  /// (pull-to-refresh, push events). Also refreshes the unread badge.
  Future<void> refresh() async {
    await Future.wait([
      if (_items == null) load() else _fetchFirstPage(keepOnError: true),
      fetchUnreadCount(),
    ]);
  }

  Future<void> _fetchFirstPage({required bool keepOnError}) async {
    final generation = ++_generation;
    try {
      final result = await _repository.fetchNotifications(
        page: 1,
        pageSize: pageSize,
        read: _readFilter,
        cancelToken: _cancelToken,
      );
      if (!mounted || generation != _generation) return;
      state = state.copyWith(
        notifications: AsyncData(result.items),
        currentPage: 1,
        hasMore: result.items.length >= pageSize,
        isLoadingMore: false,
        clearSectionError: true,
      );
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      _onFirstPageError(e, st, generation, keepOnError);
    } catch (e, st) {
      _onFirstPageError(e, st, generation, keepOnError);
    }
  }

  void _onFirstPageError(
    Object e,
    StackTrace st,
    int generation,
    bool keepOnError,
  ) {
    printError(e, st, '[NotificationsController] load failed');
    if (!mounted || generation != _generation) return;
    if (keepOnError && _items != null) {
      // ErrorView would hide a perfectly good list; the next refresh retries.
      return;
    }
    state = state.copyWith(notifications: AsyncError(e, st));
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    if (_items == null) return;
    final generation = _generation;
    state = state.copyWith(isLoadingMore: true, clearSectionError: true);
    try {
      final nextPage = state.currentPage + 1;
      final result = await _repository.fetchNotifications(
        page: nextPage,
        pageSize: pageSize,
        read: _readFilter,
        cancelToken: _cancelToken,
      );
      if (!mounted || generation != _generation) return;
      final existing = _items ?? const <AppNotification>[];
      // Offset paging shifts when items arrive or are deleted meanwhile;
      // drop the overlap instead of showing a notification twice.
      final seen = {for (final n in existing) n.id};
      state = state.copyWith(
        notifications: AsyncData([
          ...existing,
          ...result.items.where((n) => !seen.contains(n.id)),
        ]),
        currentPage: nextPage,
        hasMore: result.items.length >= pageSize,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _onLoadMoreError(e, generation);
    } catch (e) {
      _onLoadMoreError(e, generation);
    }
  }

  void _onLoadMoreError(Object e, int generation) {
    printError(e, null, '[NotificationsController] loadMore failed');
    if (!mounted || generation != _generation) return;
    state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
  }

  /// Optimistically hides [id] from the list. Returns what is needed to
  /// [restore] it, or null when it is not in the list.
  RemovedNotification? hide(String id) {
    final current = _items;
    if (current == null) return null;
    final index = current.indexWhere((n) => n.id == id);
    if (index < 0) return null;
    final item = current[index];
    state = state.copyWith(
      notifications: AsyncData([...current]..removeAt(index)),
      unreadCount: item.isRead ? null : _decrement(state.unreadCount),
    );
    return (item: item, index: index);
  }

  /// Puts a [hide]-den notification back where it was (undo or failure).
  void restore(RemovedNotification removed) {
    final current = _items;
    if (!mounted || current == null) return;
    if (current.any((n) => n.id == removed.item.id)) return;
    final index = removed.index.clamp(0, current.length);
    state = state.copyWith(
      notifications: AsyncData([...current]..insert(index, removed.item)),
      unreadCount: removed.item.isRead ? null : state.unreadCount + 1,
    );
  }

  /// Deletes a hidden notification on the server. Restores it and rethrows
  /// when the server refuses.
  Future<void> commitDelete(RemovedNotification removed) async {
    try {
      await _repository.deleteNotification(
        removed.item.id,
        cancelToken: _cancelToken,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[NotificationsController] delete failed');
      restore(removed);
      rethrow;
    } catch (e) {
      printError(e, null, '[NotificationsController] delete failed');
      restore(removed);
      rethrow;
    }
  }

  /// Hide + delete in one step (no undo window).
  Future<void> deleteNotification(String id) async {
    final removed = hide(id);
    if (removed == null) return;
    await commitDelete(removed);
  }

  /// Marks everything read immediately; rolls back and rethrows on failure.
  Future<void> markAllRead() async {
    final previousList = state.notifications;
    final previousCount = state.unreadCount;
    final current = _items;
    state = state.copyWith(
      unreadCount: 0,
      notifications: current == null
          ? null
          : AsyncData([for (final n in current) n.copyWith(isRead: true)]),
    );
    try {
      await _repository.markAllRead(cancelToken: _cancelToken);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _rollbackMarkAll(previousList, previousCount);
      rethrow;
    } catch (_) {
      _rollbackMarkAll(previousList, previousCount);
      rethrow;
    }
    await fetchUnreadCount();
  }

  void _rollbackMarkAll(
    AsyncValue<List<AppNotification>> previousList,
    int previousCount,
  ) {
    if (!mounted) return;
    state = state.copyWith(
      notifications: previousList,
      unreadCount: previousCount,
    );
  }

  /// Switches the server-side "Unread" filter and reloads page 1.
  Future<void> setUnreadOnly(bool value) async {
    if (value == state.unreadOnly) return;
    state = state.copyWith(unreadOnly: value);
    await load();
  }

  /// Marks one notification read (tap). Optimistic; rolled back silently
  /// on failure — opening the notification still works.
  Future<void> markRead(String id) async {
    final current = _items;
    final index = current?.indexWhere((n) => n.id == id) ?? -1;
    if (current == null || index < 0 || current[index].isRead) return;
    state = state.copyWith(
      notifications: AsyncData(
        [...current]..[index] = current[index].copyWith(isRead: true),
      ),
      unreadCount: _decrement(state.unreadCount),
    );
    try {
      await _repository.markRead(id, cancelToken: _cancelToken);
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) return;
      printLog('[NotificationsController] markRead failed: $e');
      final now = _items;
      if (!mounted || now == null) return;
      state = state.copyWith(
        notifications: AsyncData([
          for (final n in now) n.id == id ? n.copyWith(isRead: false) : n,
        ]),
        unreadCount: state.unreadCount + 1,
      );
    }
  }

  Future<void> fetchUnreadCount() async {
    try {
      final count = await _repository.fetchUnreadCount(
        cancelToken: _cancelToken,
      );
      if (mounted) {
        state = state.copyWith(unreadCount: count);
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printLog('[NotificationsController] fetchUnreadCount failed: $e');
    } catch (e) {
      printLog('[NotificationsController] fetchUnreadCount failed: $e');
    }
  }

  static int _decrement(int count) => count > 0 ? count - 1 : 0;
}
