import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/notifications/controllers/notifications_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';

class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}

void main() {
  late MockNotificationsRepository mockRepo;
  late ProviderContainer container;

  final notification1 = AppNotification(
    id: 'n1',
    title: 'Alert 1',
    message: 'Message 1',
    isRead: false,
    createdAt: DateTime(2025, 1, 1),
  );
  final notification2 = AppNotification(
    id: 'n2',
    title: 'Alert 2',
    message: 'Message 2',
    isRead: true,
    createdAt: DateTime(2025, 1, 2),
  );

  setUp(() {
    mockRepo = MockNotificationsRepository();
    container = ProviderContainer(
      overrides: [
        notificationsControllerProvider.overrideWith(
          (ref) => NotificationsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('NotificationsController', () {
    test('NOT-01: load() populates notifications list', () async {
      when(
        () => mockRepo.fetchNotifications(
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => PaginatedNotifications(
          items: [notification1, notification2],
          total: 2,
        ),
      );

      await container.read(notificationsControllerProvider.notifier).load();

      final state = container.read(notificationsControllerProvider);
      expect(state.notifications, isA<AsyncData<List<AppNotification>>>());
      expect(
        (state.notifications as AsyncData<List<AppNotification>>).value.length,
        2,
      );
    });

    test('NOT-02: loadMore() appends next page items', () async {
      when(
        () => mockRepo.fetchNotifications(
          page: 1,
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => PaginatedNotifications(items: [notification1], total: 2),
      );
      when(
        () => mockRepo.fetchNotifications(
          page: 2,
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => PaginatedNotifications(items: [notification2], total: 2),
      );

      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();
      await notifier.loadMore();

      final state = container.read(notificationsControllerProvider);
      final items =
          (state.notifications as AsyncData<List<AppNotification>>).value;
      expect(items.length, 2);
      expect(items.last.id, notification2.id);
    });

    test('NOT-03: deleteNotification() removes item from list', () async {
      when(
        () => mockRepo.fetchNotifications(
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => PaginatedNotifications(
          items: [notification1, notification2],
          total: 2,
        ),
      );
      when(
        () => mockRepo.deleteNotification(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();
      await notifier.deleteNotification(notification1.id);

      final state = container.read(notificationsControllerProvider);
      final items =
          (state.notifications as AsyncData<List<AppNotification>>).value;
      expect(items.any((n) => n.id == notification1.id), isFalse);
    });

    test(
      'NOT-04: markAllRead() calls repo.markAllRead then fetchUnreadCount',
      () async {
        when(
          () => mockRepo.markAllRead(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {});
        when(
          () =>
              mockRepo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => 0);

        await container
            .read(notificationsControllerProvider.notifier)
            .markAllRead();

        verify(
          () => mockRepo.markAllRead(cancelToken: any(named: 'cancelToken')),
        ).called(1);
        verify(
          () =>
              mockRepo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
        ).called(1);
      },
    );

    test('NOT-05: fetchUnreadCount() updates unreadCount in state', () async {
      when(
        () => mockRepo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => 3);

      await container
          .read(notificationsControllerProvider.notifier)
          .fetchUnreadCount();

      final state = container.read(notificationsControllerProvider);
      expect(state.unreadCount, 3);
    });
  });
}
