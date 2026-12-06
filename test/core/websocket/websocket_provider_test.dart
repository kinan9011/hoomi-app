import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/websocket/websocket_service.dart';
import 'package:hoomi_app/features/calendar/data/calendar_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_controller.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/notifications/controllers/notifications_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:mocktail/mocktail.dart';

// -- Mock repositories (never called; controllers override load to no-op) --
class _MockItemsRepo extends Mock implements ItemsRepository {}

class _MockDashboardRepo extends Mock implements DashboardRepository {}

class _MockLocationsRepo extends Mock implements LocationsRepository {}

class _MockTagsRepo extends Mock implements TagsRepository {}

class _MockMaintenanceRepo extends Mock implements MaintenanceRepository {}

class _MockCalendarRepo extends Mock implements CalendarRepository {}

class _MockNotificationsRepo extends Mock implements NotificationsRepository {}

// -- Stub controllers that bypass real load() calls --

void main() {
  group('wsEventStreamProvider', () {
    test('emits WsEvent objects from the service event stream', () async {
      final eventController = StreamController<WsEvent>.broadcast();
      final mockService = _MockWebSocketService(eventController);

      final container = ProviderContainer(
        overrides: [webSocketServiceProvider.overrideWithValue(mockService)],
      );
      addTearDown(() {
        container.dispose();
        eventController.close();
        mockService.dispose();
      });

      container.listen(wsEventStreamProvider, (_, _) {});

      eventController.add(const WsEvent.itemCreated(itemId: 'item-1'));
      await Future<void>.delayed(Duration.zero);

      final value = container.read(wsEventStreamProvider);
      expect(
        value.valueOrNull,
        isA<WsEventItemCreated>().having((e) => e.itemId, 'itemId', 'item-1'),
      );
    });

    test('emits different event types correctly', () async {
      final eventController = StreamController<WsEvent>.broadcast();
      final mockService = _MockWebSocketService(eventController);

      final container = ProviderContainer(
        overrides: [webSocketServiceProvider.overrideWithValue(mockService)],
      );
      addTearDown(() {
        container.dispose();
        eventController.close();
        mockService.dispose();
      });

      container.listen(wsEventStreamProvider, (_, _) {});

      eventController.add(const WsEvent.locationMutated());
      await Future<void>.delayed(Duration.zero);

      final value = container.read(wsEventStreamProvider);
      expect(value.valueOrNull, isA<WsEventLocationMutated>());
    });
  });

  group('wsEventStreamProvider', () {
    late StreamController<WsEvent> eventController;
    late _MockWebSocketService mockService;
    late _MockNotificationsRepo notificationsRepo;
    late ProviderContainer container;

    setUp(() {
      eventController = StreamController<WsEvent>.broadcast();
      mockService = _MockWebSocketService(eventController);
      notificationsRepo = _MockNotificationsRepo();
      when(
        () => notificationsRepo.fetchNotifications(
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
          read: any(named: 'read'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const PaginatedNotifications(items: [], total: 0),
      );
      when(
        () => notificationsRepo.fetchUnreadCount(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => 7);

      container = ProviderContainer(
        overrides: [
          webSocketServiceProvider.overrideWithValue(mockService),
          itemsControllerProvider.overrideWith(
            (_) => ItemsController(
              repository: _MockItemsRepo(),
              cancelToken: CancelToken(),
            ),
          ),
          dashboardControllerProvider.overrideWith(
            (_) => DashboardController(
              repository: _MockDashboardRepo(),
              cancelToken: CancelToken(),
            ),
          ),
          taxonomyControllerProvider.overrideWith(
            (_) => TaxonomyController(
              locationsRepository: _MockLocationsRepo(),
              tagsRepository: _MockTagsRepo(),
              cancelToken: CancelToken(),
            ),
          ),
          maintenanceControllerProvider.overrideWith(
            (_) => MaintenanceController(
              repository: _MockMaintenanceRepo(),
              cancelToken: CancelToken(),
            ),
          ),
          calendarControllerProvider.overrideWith(
            (_) => CalendarController(
              repository: _MockCalendarRepo(),
              cancelToken: CancelToken(),
            ),
          ),
          notificationsRepositoryProvider.overrideWithValue(notificationsRepo),
        ],
      );
      container.read(notificationsControllerProvider);
    });

    tearDown(() {
      container.dispose();
      eventController.close();
      mockService.dispose();
    });

    test('WS-03a: item created event dispatches without error', () async {
      container.listen(wsEventStreamProvider, (_, _) {});
      container.listen(wsEventStreamProvider, (_, _) {});

      eventController.add(const WsEvent.itemCreated(itemId: 'item-1'));
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(container.read(notificationsControllerProvider).unreadCount, 0);
    });

    test('WS-03a: item updated event dispatches without error', () async {
      container.listen(wsEventStreamProvider, (_, _) {});
      container.listen(wsEventStreamProvider, (_, _) {});

      eventController.add(const WsEvent.itemUpdated(itemId: 'item-2'));
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(container.read(notificationsControllerProvider).unreadCount, 0);
    });

    test('WS-03a: item deleted event dispatches without error', () async {
      container.listen(wsEventStreamProvider, (_, _) {});
      container.listen(wsEventStreamProvider, (_, _) {});

      eventController.add(const WsEvent.itemDeleted(itemId: 'item-3'));
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(container.read(notificationsControllerProvider).unreadCount, 0);
    });

    test('WS-03b: location mutated event dispatches without error', () async {
      container.listen(wsEventStreamProvider, (_, _) {});
      container.listen(wsEventStreamProvider, (_, _) {});

      eventController.add(const WsEvent.locationMutated());
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(container.read(notificationsControllerProvider).unreadCount, 0);
    });

    test('WS-03b: tag mutated event dispatches without error', () async {
      container.listen(wsEventStreamProvider, (_, _) {});
      container.listen(wsEventStreamProvider, (_, _) {});

      eventController.add(const WsEvent.tagMutated());
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(container.read(notificationsControllerProvider).unreadCount, 0);
    });

    test(
      'WS-03c: maintenance mutated event dispatches without error',
      () async {
        container.listen(wsEventStreamProvider, (_, _) {});
        container.listen(wsEventStreamProvider, (_, _) {});

        eventController.add(const WsEvent.maintenanceMutated());
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(container.read(notificationsControllerProvider).unreadCount, 0);
      },
    );

    test(
      'WS-03c: notification received event calls fetchUnreadCount',
      () async {
        container.listen(wsEventStreamProvider, (_, _) {});
        container.listen(wsEventStreamProvider, (_, _) {});

        eventController.add(const WsEvent.notificationReceived());
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(container.read(notificationsControllerProvider).unreadCount, 7);
      },
    );

    test('WS-03d: listener provider can be read without error', () {
      container.read(wsEventStreamProvider);
    });

    test('handles multiple events sequentially', () async {
      container.listen(wsEventStreamProvider, (_, _) {});
      container.listen(wsEventStreamProvider, (_, _) {});

      eventController
        ..add(const WsEvent.itemCreated(itemId: 'a'))
        ..add(const WsEvent.locationMutated())
        ..add(const WsEvent.tagMutated())
        ..add(const WsEvent.maintenanceMutated())
        ..add(const WsEvent.notificationReceived())
        ..add(const WsEvent.itemDeleted(itemId: 'b'));

      await Future<void>.delayed(const Duration(milliseconds: 50));

      // Only the single notification event should trigger fetchUnreadCount.
      expect(container.read(notificationsControllerProvider).unreadCount, 7);
    });
  });
}

/// A lightweight mock [WebSocketService] with a controllable event stream.
class _MockWebSocketService extends WebSocketService {
  _MockWebSocketService(this._eventController)
    : super(baseUrl: 'http://localhost', token: 'test');

  final StreamController<WsEvent> _eventController;

  @override
  Stream<WsEvent> get events => _eventController.stream;

  @override
  void connect() {}

  @override
  void disconnect() {}
}
