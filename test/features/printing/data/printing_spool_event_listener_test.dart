import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/websocket/websocket_service.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_label_presets_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_manufacturers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_printers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_settings_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_detail_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_event_listener.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements PrintingRepository {}

class _MockSpoolDetailRepo extends Mock implements PrintingRepository {}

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

class _TrackingFilamentsController extends PrintingFilamentsController {
  _TrackingFilamentsController(super.repository);

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> load() async {}
}

class _TrackingManufacturersController extends PrintingManufacturersController {
  _TrackingManufacturersController(super.repository);

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> load() async {}
}

class _TrackingSpoolsController extends PrintingSpoolsController {
  _TrackingSpoolsController(super.repository);

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> load() async {}
}

class _TrackingPrintersController extends PrintingPrintersController {
  _TrackingPrintersController(super.repository);

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> load() async {}
}

class _TrackingSettingsController extends PrintingSettingsController {
  _TrackingSettingsController(super.repository);

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> load() async {}
}

class _TrackingLabelPresetsController extends PrintingLabelPresetsController {
  _TrackingLabelPresetsController(super.repository);

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> refresh() async {}
}

class _TrackingSpoolDetailController extends PrintingSpoolDetailController {
  _TrackingSpoolDetailController(super.repository);

  static final Map<String, int> instances = <String, int>{};

  @override
  Future<void> load() async {}
}

void main() {
  group('PrintingSpoolEventListener', () {
    late StreamController<WsEvent> eventController;
    late _FakeWebSocketService ws;
    late _MockRepo repo;
    late ProviderContainer container;

    setUp(() {
      eventController = StreamController<WsEvent>.broadcast();
      ws = _FakeWebSocketService(eventController);
      repo = _MockRepo();
      _TrackingFilamentsController.instances = 0;
      _TrackingManufacturersController.instances = 0;
      _TrackingSpoolsController.instances = 0;
      _TrackingPrintersController.instances = 0;
      _TrackingSettingsController.instances = 0;
      _TrackingLabelPresetsController.instances = 0;
      _TrackingSpoolDetailController.instances.clear();
      printingAutoArchiveSnackbarHandler = null;

      container = ProviderContainer(
        overrides: [
          webSocketServiceProvider.overrideWithValue(ws),
          printingRepositoryProvider.overrideWithValue(repo),
          printingFilamentsControllerProvider.overrideWith(
            (_) => _TrackingFilamentsController(repo),
          ),
          printingManufacturersControllerProvider.overrideWith(
            (_) => _TrackingManufacturersController(repo),
          ),
          printingSpoolsControllerProvider.overrideWith(
            (_) => _TrackingSpoolsController(repo),
          ),
          printingPrintersControllerProvider.overrideWith(
            (_) => _TrackingPrintersController(repo),
          ),
          printingSettingsControllerProvider.overrideWith(
            (_) => _TrackingSettingsController(repo),
          ),
          printingLabelPresetsControllerProvider.overrideWith(
            (_) => _TrackingLabelPresetsController(repo),
          ),
          printingSpoolDetailControllerProvider.overrideWith(
            (ref, id) =>
                _TrackingSpoolDetailController(repo)..load(spoolId: id),
          ),
        ],
      );
      // Touch every provider once so each stub instance is created and
      // counted.
      container.read(printingFilamentsControllerProvider);
      container.read(printingManufacturersControllerProvider);
      container.read(printingSpoolsControllerProvider);
      container.read(printingPrintersControllerProvider);
      container.read(printingSettingsControllerProvider);
      container.read(printingLabelPresetsControllerProvider);
      container.read(printingSpoolDetailControllerProvider('seed'));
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

    test('regression: printingSpoolLow does NOT invalidate list providers', () async {
      final beforeId = (container.read(printingSpoolsControllerProvider)
              as _TrackingSpoolsController)
          .id;
      eventController.add(
        WsEvent.printingSpoolLow(
          spoolId: 's-1',
          filamentName: 'PLA',
          percentRemaining: 5.0,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingSpoolsControllerProvider)
              as _TrackingSpoolsController)
          .id;
      expect(afterId, beforeId);
    });

    test('printingFilamentCreated invalidates filaments controller', () async {
      final beforeId = (container.read(printingFilamentsControllerProvider)
              as _TrackingFilamentsController)
          .id;
      eventController.add(
        WsEvent.printingFilamentCreated(
          id: 'f-1',
          name: 'PLA',
          material: 'PLA',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingFilamentsControllerProvider)
              as _TrackingFilamentsController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test('printingFilamentUpdated invalidates filaments controller', () async {
      final beforeId = (container.read(printingFilamentsControllerProvider)
              as _TrackingFilamentsController)
          .id;
      eventController.add(WsEvent.printingFilamentUpdated(id: 'f-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingFilamentsControllerProvider)
              as _TrackingFilamentsController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test('printingFilamentDeleted invalidates filaments controller', () async {
      final beforeId = (container.read(printingFilamentsControllerProvider)
              as _TrackingFilamentsController)
          .id;
      eventController.add(WsEvent.printingFilamentDeleted(id: 'f-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingFilamentsControllerProvider)
              as _TrackingFilamentsController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test('printingManufacturerCreated invalidates manufacturers controller',
        () async {
      final beforeId = (container.read(printingManufacturersControllerProvider)
              as _TrackingManufacturersController)
          .id;
      eventController.add(
        WsEvent.printingManufacturerCreated(id: 'm-1', name: 'Prusa'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingManufacturersControllerProvider)
              as _TrackingManufacturersController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test('printingSpoolCreated invalidates spools controller', () async {
      final beforeId = (container.read(printingSpoolsControllerProvider)
              as _TrackingSpoolsController)
          .id;
      eventController.add(
        WsEvent.printingSpoolCreated(
          id: 's-1',
          filamentId: 'f-1',
          weightTotal: 1000,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingSpoolsControllerProvider)
              as _TrackingSpoolsController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test('printingSpoolDeleted invalidates spools controller', () async {
      final beforeId = (container.read(printingSpoolsControllerProvider)
              as _TrackingSpoolsController)
          .id;
      eventController.add(WsEvent.printingSpoolDeleted(id: 's-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingSpoolsControllerProvider)
              as _TrackingSpoolsController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test('printingPrinterCreated invalidates printers controller', () async {
      final beforeId = (container.read(printingPrintersControllerProvider)
              as _TrackingPrintersController)
          .id;
      eventController.add(
        WsEvent.printingPrinterCreated(id: 'p-1', name: 'Voron'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingPrintersControllerProvider)
              as _TrackingPrintersController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test('printingSettingsUpdated invalidates settings controller', () async {
      final beforeId = (container.read(printingSettingsControllerProvider)
              as _TrackingSettingsController)
          .id;
      eventController.add(WsEvent.printingSettingsUpdated(groupId: 'g-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingSettingsControllerProvider)
              as _TrackingSettingsController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test('printingLabelPresetCreated invalidates label-presets controller',
        () async {
      final beforeId = (container.read(printingLabelPresetsControllerProvider)
              as _TrackingLabelPresetsController)
          .id;
      eventController.add(
        WsEvent.printingLabelPresetCreated(id: 'lp-1', name: 'Drawer'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterId = (container.read(printingLabelPresetsControllerProvider)
              as _TrackingLabelPresetsController)
          .id;
      expect(afterId, isNot(beforeId));
    });

    test(
      'printingSpoolBatch invalidates list once AND each detail id once',
      () async {
        // Pre-warm three detail providers.
        container.read(printingSpoolDetailControllerProvider('a'));
        container.read(printingSpoolDetailControllerProvider('b'));
        container.read(printingSpoolDetailControllerProvider('c'));
        expect(_TrackingSpoolDetailController.instances['a'], 1);
        expect(_TrackingSpoolDetailController.instances['b'], 1);
        expect(_TrackingSpoolDetailController.instances['c'], 1);

        final beforeList = (container.read(printingSpoolsControllerProvider)
                as _TrackingSpoolsController)
            .id;

        eventController.add(
          WsEvent.printingSpoolBatch(action: 'archive', ids: ['a', 'b', 'c']),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));

        final afterList = (container.read(printingSpoolsControllerProvider)
                as _TrackingSpoolsController)
            .id;
        expect(afterList, isNot(beforeList));

        // Each detail provider should have been re-created.
        container.read(printingSpoolDetailControllerProvider('a'));
        container.read(printingSpoolDetailControllerProvider('b'));
        container.read(printingSpoolDetailControllerProvider('c'));
        expect(_TrackingSpoolDetailController.instances['a'], 2);
        expect(_TrackingSpoolDetailController.instances['b'], 2);
        expect(_TrackingSpoolDetailController.instances['c'], 2);
      },
    );

    test('regression: printingSpoolUpdated does NOT call snackbar handler when no handler is registered',
        () async {
      // No handler registered — should silently no-op.
      printingAutoArchiveSnackbarHandler = null;
      eventController.add(
        WsEvent.printingSpoolUpdated(
          spoolId: 's-1',
          filamentName: 'PLA',
          previousAutoArchived: false,
          autoArchived: true,
          autoArchiveEmpty: true,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      // No assertion needed — absence of crash is the success criterion.
      expect(true, isTrue);
    });
  });
}