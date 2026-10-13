import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/notifications/controllers/notifications_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';

class MockNotificationsRepository extends Mock
    implements NotificationsRepository {}

List<AppNotification> _page(String prefix, int count) => [
  for (var i = 0; i < count; i++)
    AppNotification(
      id: '$prefix-$i',
      title: 't$i',
      createdAt: DateTime(2025, 1, 1),
    ),
];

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
          read: any(named: 'read'),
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
          read: any(named: 'read'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        // A full page means there may be more.
        (_) async => PaginatedNotifications(
          items: _page('p1', NotificationsController.pageSize),
          total: 21,
        ),
      );
      when(
        () => mockRepo.fetchNotifications(
          page: 2,
          pageSize: any(named: 'pageSize'),
          read: any(named: 'read'),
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
      expect(items.length, NotificationsController.pageSize + 1);
      expect(items.last.id, notification2.id);
      expect(state.hasMore, isFalse);
    });

    test('NOT-03: deleteNotification() removes item from list', () async {
      when(
        () => mockRepo.fetchNotifications(
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          read: any(named: 'read'),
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

  group('NotificationsController — optimistic updates', () {
    void stubList(List<AppNotification> items) {
      when(
        () => mockRepo.fetchNotifications(
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          read: any(named: 'read'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => PaginatedNotifications(items: items, total: items.length),
      );
    }

    List<AppNotification> items() =>
        container.read(notificationsControllerProvider).notifications.value!;

    test('a short first page means there is nothing more to load', () async {
      stubList([notification1, notification2]);
      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();
      expect(container.read(notificationsControllerProvider).hasMore, isFalse);

      await notifier.loadMore();
      verifyNever(
        () => mockRepo.fetchNotifications(
          page: 2,
          pageSize: any(named: 'pageSize'),
          read: any(named: 'read'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('loadMore drops rows already shown (offset shift)', () async {
      final first = _page('a', NotificationsController.pageSize);
      when(
        () => mockRepo.fetchNotifications(
          page: 1,
          pageSize: any(named: 'pageSize'),
          read: any(named: 'read'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => PaginatedNotifications(items: first, total: 0));
      when(
        () => mockRepo.fetchNotifications(
          page: 2,
          pageSize: any(named: 'pageSize'),
          read: any(named: 'read'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => PaginatedNotifications(
          items: [first.last, notification2],
          total: 0,
        ),
      );
      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();
      await notifier.loadMore();

      final ids = items().map((n) => n.id).toList();
      expect(ids.toSet().length, ids.length);
      expect(ids.last, notification2.id);
    });

    test(
      'markAllRead marks rows and badge read before the server answers',
      () async {
        stubList([notification1, notification2]);
        final gate = Completer<void>();
        when(
          () => mockRepo.markAllRead(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) => gate.future);
        when(
          () =>
              mockRepo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => 0);
        final notifier = container.read(
          notificationsControllerProvider.notifier,
        );
        await notifier.load();
        notifier.state = notifier.state.copyWith(unreadCount: 1);

        final pending = notifier.markAllRead();
        expect(items().every((n) => n.isRead), isTrue);
        expect(container.read(notificationsControllerProvider).unreadCount, 0);
        gate.complete();
        await pending;
      },
    );

    test('markAllRead rolls back and rethrows when the server fails', () async {
      stubList([notification1, notification2]);
      when(
        () => mockRepo.markAllRead(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('boom'));
      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();
      notifier.state = notifier.state.copyWith(unreadCount: 1);

      await expectLater(notifier.markAllRead(), throwsException);
      expect(items().firstWhere((n) => n.id == 'n1').isRead, isFalse);
      expect(container.read(notificationsControllerProvider).unreadCount, 1);
    });

    test('hide + restore puts the row back in place (undo)', () async {
      stubList([notification1, notification2]);
      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();
      notifier.state = notifier.state.copyWith(unreadCount: 1);

      final removed = notifier.hide('n1')!;
      expect(items().map((n) => n.id), ['n2']);
      expect(container.read(notificationsControllerProvider).unreadCount, 0);

      notifier.restore(removed);
      expect(items().map((n) => n.id), ['n1', 'n2']);
      expect(container.read(notificationsControllerProvider).unreadCount, 1);
      verifyNever(
        () => mockRepo.deleteNotification(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('a failed delete restores the row and rethrows', () async {
      stubList([notification1, notification2]);
      when(
        () => mockRepo.deleteNotification(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('403'));
      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();

      final removed = notifier.hide('n2')!;
      await expectLater(notifier.commitDelete(removed), throwsException);
      expect(items().map((n) => n.id), ['n1', 'n2']);
    });

    test('the Unread filter asks the server for read=false (SN12)', () async {
      stubList([notification1]);
      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();
      await notifier.setUnreadOnly(true);

      verify(
        () => mockRepo.fetchNotifications(
          page: 1,
          pageSize: any(named: 'pageSize'),
          read: false,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      await notifier.setUnreadOnly(false);
      verify(
        () => mockRepo.fetchNotifications(
          page: 1,
          pageSize: any(named: 'pageSize'),
          read: null,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(2);
    });

    test('markRead is optimistic and rolls back on failure (SN12)', () async {
      stubList([notification1, notification2]);
      when(
        () => mockRepo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => 1);
      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();
      await notifier.fetchUnreadCount();

      when(
        () => mockRepo.markRead('n1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await notifier.markRead('n1');
      expect(items().first.isRead, isTrue);
      expect(container.read(notificationsControllerProvider).unreadCount, 0);

      // Already read: no second request.
      await notifier.markRead('n1');
      verify(
        () => mockRepo.markRead('n1', cancelToken: any(named: 'cancelToken')),
      ).called(1);

      // A failure puts the unread state back.
      await notifier.load();
      when(
        () => mockRepo.markRead('n1', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('offline'));
      await notifier.markRead('n1');
      expect(items().first.isRead, isFalse);
      expect(container.read(notificationsControllerProvider).unreadCount, 1);
    });

    test('refresh keeps the current list when the reload fails', () async {
      stubList([notification1]);
      when(
        () => mockRepo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => 1);
      final notifier = container.read(notificationsControllerProvider.notifier);
      await notifier.load();

      when(
        () => mockRepo.fetchNotifications(
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          read: any(named: 'read'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('offline'));
      await notifier.refresh();

      final state = container.read(notificationsControllerProvider);
      expect(state.notifications, isA<AsyncData<List<AppNotification>>>());
      expect(items().single.id, 'n1');
    });
  });
}
