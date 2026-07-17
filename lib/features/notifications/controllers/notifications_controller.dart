import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    this.typeFilter,
    this.sectionError,
  });

  const NotificationsState.initial()
    : notifications = const AsyncLoading(),
      currentPage = 1,
      hasMore = true,
      isLoadingMore = false,
      unreadCount = 0,
      typeFilter = null,
      sectionError = null;

  final AsyncValue<List<AppNotification>> notifications;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final int unreadCount;
  final String? typeFilter;
  final String? sectionError;

  NotificationsState copyWith({
    AsyncValue<List<AppNotification>>? notifications,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    int? unreadCount,
    String? typeFilter,
    bool clearTypeFilter = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return NotificationsState(
      notifications: notifications ?? this.notifications,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      unreadCount: unreadCount ?? this.unreadCount,
      typeFilter: clearTypeFilter ? null : (typeFilter ?? this.typeFilter),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final notificationsControllerProvider =
    StateNotifierProvider<NotificationsController, NotificationsState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = NotificationsController(
        repository: ref.read(notificationsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            notificationReceived: (_) => controller.fetchUnreadCount(),
          );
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
  static const _pageSize = 20;

  Future<void> load() async {
    state = state.copyWith(
      notifications: const AsyncLoading(),
      currentPage: 1,
      hasMore: true,
      clearSectionError: true,
    );
    try {
      final result = await _repository.fetchNotifications(
        page: 1,
        pageSize: _pageSize,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        notifications: AsyncData(result.items),
        currentPage: 1,
      );
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, st, '[NotificationsController] load failed');
      state = state.copyWith(notifications: AsyncError(e, st));
    } catch (e, st) {
      printError(e, st, '[NotificationsController] load failed');
      state = state.copyWith(notifications: AsyncError(e, st));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    if (state.notifications is! AsyncData<List<AppNotification>>) return;
    final existing =
        (state.notifications as AsyncData<List<AppNotification>>).value;
    state = state.copyWith(isLoadingMore: true);
    try {
      final nextPage = state.currentPage + 1;
      final result = await _repository.fetchNotifications(
        page: nextPage,
        pageSize: _pageSize,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        notifications: AsyncData([...existing, ...result.items]),
        currentPage: nextPage,
        hasMore: result.items.length == _pageSize,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[NotificationsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
    } catch (e) {
      printError(e, null, '[NotificationsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
    }
  }

  Future<void> deleteNotification(String id) async {
    if (state.notifications is! AsyncData<List<AppNotification>>) return;
    final current =
        (state.notifications as AsyncData<List<AppNotification>>).value;
    // Optimistically remove from list
    state = state.copyWith(
      notifications: AsyncData(current.where((n) => n.id != id).toList()),
    );
    try {
      await _repository.deleteNotification(id, cancelToken: _cancelToken);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(
        e,
        null,
        '[NotificationsController] deleteNotification failed',
      );
      // Restore original list on failure
      await load();
      rethrow;
    } catch (e) {
      printError(
        e,
        null,
        '[NotificationsController] deleteNotification failed',
      );
      // Restore original list on failure
      await load();
      rethrow;
    }
  }

  Future<void> markAllRead() async {
    await _repository.markAllRead(cancelToken: _cancelToken);
    await fetchUnreadCount();
    // Update in-memory list so tiles reflect read state immediately.
    final current = state.notifications.value;
    if (current != null) {
      state = state.copyWith(
        notifications: AsyncData(
          current.map((n) => n.copyWith(isRead: true)).toList(),
        ),
      );
    }
  }

  void setTypeFilter(String? type) {
    state = state.copyWith(typeFilter: type, clearTypeFilter: type == null);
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
}
