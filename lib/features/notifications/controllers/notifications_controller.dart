import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/notifications_repository.dart';
import '../models/notification_models.dart';

class NotificationsState {
  const NotificationsState({
    required this.notifications,
    required this.currentPage,
    required this.hasMore,
    required this.isLoadingMore,
    required this.unreadCount,
    this.sectionError,
  });

  const NotificationsState.initial()
    : notifications = const AsyncLoading(),
      currentPage = 1,
      hasMore = true,
      isLoadingMore = false,
      unreadCount = 0,
      sectionError = null;

  final AsyncValue<List<AppNotification>> notifications;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final int unreadCount;
  final String? sectionError;

  NotificationsState copyWith({
    AsyncValue<List<AppNotification>>? notifications,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    int? unreadCount,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return NotificationsState(
      notifications: notifications ?? this.notifications,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      unreadCount: unreadCount ?? this.unreadCount,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final notificationsControllerProvider =
    StateNotifierProvider<NotificationsController, NotificationsState>(
      (ref) => throw UnimplementedError(),
    );

class NotificationsController extends StateNotifier<NotificationsState> {
  NotificationsController({required NotificationsRepository repository})
    : _repository = repository,
      super(const NotificationsState.initial());

  final NotificationsRepository _repository;

  Future<void> load() => throw UnimplementedError();

  Future<void> loadMore() => throw UnimplementedError();

  Future<void> deleteNotification(String id) => throw UnimplementedError();

  Future<void> markAllRead() => throw UnimplementedError();

  Future<void> fetchUnreadCount() => throw UnimplementedError();
}
