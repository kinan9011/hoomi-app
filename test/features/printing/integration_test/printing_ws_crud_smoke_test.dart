// End-to-end CRUD round-trip exercising the full WS event → listener →
// provider invalidation → controller refetch chain. Mirrors the
// `printing_spool_event_listener_test.dart` harness but adds the
// "next-read returns fresh state" assertion that proves the integration
// is wired end-to-end.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/websocket/websocket_service.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_event_listener.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements PrintingRepository {}

class _FakeWebSocketService extends WebSocketService {
  _FakeWebSocketService(this._controller)
    : super(baseUrl: 'http://localhost', token: 'test');

  final StreamController<WsEvent> _controller;

  @override
  Stream<WsEvent> get events => _controller.stream;

  @override
  void connect() {}

  @override
  void disconnect() {}
}

class _CountingFilamentsController extends PrintingFilamentsController {
  _CountingFilamentsController({required PrintingRepository repository})
    : super(repository: repository, cancelToken: CancelToken());

  static int loadCalls = 0;

  @override
  Future<void> load() async {
    loadCalls++;
  }
}

void main() {
  group('WS → listener → provider → refetch (integration smoke)', () {
    late StreamController<WsEvent> eventController;
    late _FakeWebSocketService ws;
    late _MockRepo repo;
    late ProviderContainer container;

    setUp(() {
      eventController = StreamController<WsEvent>.broadcast();
      ws = _FakeWebSocketService(eventController);
      repo = _MockRepo();
      _CountingFilamentsController.loadCalls = 0;
      printingAutoArchiveSnackbarHandler = null;

      container = ProviderContainer(
        overrides: [
          webSocketServiceProvider.overrideWithValue(ws),
          printingRepositoryProvider.overrideWithValue(repo),
          printingFilamentsControllerProvider.overrideWith(
            (_) => _CountingFilamentsController(repository: repo)..load(),
          ),
        ],
      );

      // Trigger the auto-load (counts as 1 call).
      container.read(printingFilamentsControllerProvider);
      expect(_CountingFilamentsController.loadCalls, 1);

      // Start the listener.
      container.listen(printingSpoolEventListenerProvider, (_, __) {});
      container.read(printingSpoolEventListenerProvider);
    });

    tearDown(() async {
      printingAutoArchiveSnackbarHandler = null;
      container.dispose();
      if (!eventController.isClosed) {
        await eventController.close();
      }
      ws.dispose();
    });

    test(
      'printingFilamentCreated event → provider invalidated → next read re-fetches',
      () async {
        eventController.add(
          WsEvent.printingFilamentCreated(
            id: 'f-new',
            name: 'PLA',
            material: 'PLA',
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));

        // Reading the provider after invalidation triggers another load.
        container.read(printingFilamentsControllerProvider);
        expect(_CountingFilamentsController.loadCalls, 2);
      },
    );

    test(
      'printingFilamentUpdated event → provider invalidated → next read re-fetches',
      () async {
        eventController.add(WsEvent.printingFilamentUpdated(id: 'f-1'));
        await Future<void>.delayed(const Duration(milliseconds: 20));

        container.read(printingFilamentsControllerProvider);
        expect(_CountingFilamentsController.loadCalls, 2);
      },
    );

    test(
      'printingFilamentDeleted event → provider invalidated → next read re-fetches',
      () async {
        eventController.add(WsEvent.printingFilamentDeleted(id: 'f-1'));
        await Future<void>.delayed(const Duration(milliseconds: 20));

        container.read(printingFilamentsControllerProvider);
        expect(_CountingFilamentsController.loadCalls, 2);
      },
    );
  });
}
