import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_service.dart';
import 'package:hoomi_app/features/printing/data/printing_attention_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_label_presets_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_manufacturers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_printers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_settings_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_detail_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_event_listener.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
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

class _TrackingFilamentsController extends PrintingFilamentsController {
  _TrackingFilamentsController({required super.repository})
    : super(cancelToken: CancelToken());

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> load() async {}
}

class _TrackingManufacturersController extends PrintingManufacturersController {
  _TrackingManufacturersController({required super.repository})
    : super(cancelToken: CancelToken());

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> load() async {}
}

class _TrackingSpoolsController extends PrintingSpoolsController {
  _TrackingSpoolsController({required super.repository})
    : super(cancelToken: CancelToken());

  static int instances = 0;
  final int id = instances++;
  int loads = 0;

  @override
  Future<void> load() async => loads++;
}

class _TrackingPrintersController extends PrintingPrintersController {
  _TrackingPrintersController({required super.repository})
    : super(cancelToken: CancelToken());

  static int instances = 0;
  final int id = instances++;

  @override
  Future<void> load() async {}
}

class _TrackingSettingsController extends PrintingSettingsController {
  _TrackingSettingsController({required super.repository})
    : super(cancelToken: CancelToken());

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
  _TrackingSpoolDetailController.forSpool({
    required super.repository,
    required super.spoolId,
  }) : super(cancelToken: CancelToken());

  static final Map<String, int> instances = <String, int>{};
  int refreshes = 0;

  @override
  Future<void> load() async {
    instances[state.spoolId] = (instances[state.spoolId] ?? 0) + 1;
  }

  @override
  Future<void> refresh() async => refreshes++;
}

void main() {
  group('PrintingSpoolEventListener', () {
    late StreamController<WsEvent> eventController;
    late _FakeWebSocketService ws;
    late _MockRepo repo;
    late ProviderContainer container;
    var attentionLoads = 0;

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
      attentionLoads = 0;

      container = ProviderContainer(
        overrides: [
          printingAttentionProvider.overrideWith((ref) async {
            attentionLoads++;
            return const PrintingAttention();
          }),
          webSocketServiceProvider.overrideWithValue(ws),
          printingRepositoryProvider.overrideWithValue(repo),
          printingFilamentsControllerProvider.overrideWith(
            (_) => _TrackingFilamentsController(repository: repo),
          ),
          printingManufacturersControllerProvider.overrideWith(
            (_) => _TrackingManufacturersController(repository: repo),
          ),
          printingSpoolsControllerProvider.overrideWith(
            (_) => _TrackingSpoolsController(repository: repo),
          ),
          printingPrintersControllerProvider.overrideWith(
            (_) => _TrackingPrintersController(repository: repo),
          ),
          printingSettingsControllerProvider.overrideWith(
            (_) => _TrackingSettingsController(repository: repo),
          ),
          printingLabelPresetsControllerProvider.overrideWith(
            (_) => _TrackingLabelPresetsController(repo),
          ),
          printingSpoolDetailControllerProvider.overrideWith(
            (ref, id) => _TrackingSpoolDetailController.forSpool(
              repository: repo,
              spoolId: id,
            ),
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
      // Keep the (autoDispose) attention lists alive, as the dashboard does.
      container.listen(printingAttentionProvider, (_, _) {});
      // Start the listener.
      container.listen(printingSpoolEventListenerProvider, (_, _) {});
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
      'regression: printingSpoolLow does NOT invalidate list providers',
      () async {
        final beforeNotifier =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;
        eventController.add(
          WsEvent.printingSpoolLow(
            spoolId: 's-1',
            filamentName: 'PLA',
            percentRemaining: 5.0,
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final afterNotifier =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;
        expect(afterNotifier.id, beforeNotifier.id);
      },
    );

    test(
      'printing.usage.review (pending) refetches the attention lists',
      () async {
        await container.read(printingAttentionProvider.future);
        expect(attentionLoads, 1);
        final spools =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;

        eventController.add(
          const WsEvent.printingUsageReview(
            kind: 'pending',
            printerId: 'p-1',
            printerName: 'X1C',
            jobName: 'benchy',
            reason: 'no spool',
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await container.read(printingAttentionProvider.future);

        expect(attentionLoads, 2);
        // Nothing was charged yet, so spool numbers did not move.
        expect(spools.loads, 0);
      },
    );

    test(
      'printing.usage.review (review) also reloads the spool list',
      () async {
        await container.read(printingAttentionProvider.future);
        final spools =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;

        eventController.add(
          const WsEvent.printingUsageReview(
            kind: 'review',
            printerId: 'p-1',
            printerName: 'X1C',
            jobName: 'benchy',
            reason: 'printer reported PETG, spool is PLA',
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));

        expect(spools.loads, 1);
        expect(
          container.read(printingSpoolsControllerProvider.notifier),
          same(spools),
          reason: 'reloaded in place, filters kept',
        );
      },
    );

    test('printingFilamentCreated invalidates filaments controller', () async {
      final beforeNotifier =
          container.read(printingFilamentsControllerProvider.notifier)
              as _TrackingFilamentsController;
      eventController.add(
        WsEvent.printingFilamentCreated(
          id: 'f-1',
          name: 'PLA',
          material: 'PLA',
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingFilamentsControllerProvider.notifier)
              as _TrackingFilamentsController;
      expect(afterNotifier.id, isNot(beforeNotifier.id));
    });

    test('printingFilamentUpdated invalidates filaments controller', () async {
      final beforeNotifier =
          container.read(printingFilamentsControllerProvider.notifier)
              as _TrackingFilamentsController;
      eventController.add(WsEvent.printingFilamentUpdated(id: 'f-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingFilamentsControllerProvider.notifier)
              as _TrackingFilamentsController;
      expect(afterNotifier.id, isNot(beforeNotifier.id));
    });

    test('printingFilamentDeleted invalidates filaments controller', () async {
      final beforeNotifier =
          container.read(printingFilamentsControllerProvider.notifier)
              as _TrackingFilamentsController;
      eventController.add(WsEvent.printingFilamentDeleted(id: 'f-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingFilamentsControllerProvider.notifier)
              as _TrackingFilamentsController;
      expect(afterNotifier.id, isNot(beforeNotifier.id));
    });

    test(
      'printingManufacturerCreated invalidates manufacturers controller',
      () async {
        final beforeNotifier =
            container.read(printingManufacturersControllerProvider.notifier)
                as _TrackingManufacturersController;
        eventController.add(
          WsEvent.printingManufacturerCreated(id: 'm-1', name: 'Prusa'),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final afterNotifier =
            container.read(printingManufacturersControllerProvider.notifier)
                as _TrackingManufacturersController;
        expect(afterNotifier.id, isNot(beforeNotifier.id));
      },
    );

    // Spool events reload the list in place: invalidating it would drop
    // the user's search / archived / type filters.
    test('printingSpoolCreated reloads the spools list in place', () async {
      final beforeNotifier =
          container.read(printingSpoolsControllerProvider.notifier)
              as _TrackingSpoolsController;
      eventController.add(
        WsEvent.printingSpoolCreated(
          id: 's-1',
          filamentId: 'f-1',
          weightTotal: 1000,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingSpoolsControllerProvider.notifier)
              as _TrackingSpoolsController;
      expect(afterNotifier.id, beforeNotifier.id);
      expect(afterNotifier.loads, 1);
    });

    test('printingSpoolDeleted reloads the spools list in place', () async {
      final beforeNotifier =
          container.read(printingSpoolsControllerProvider.notifier)
              as _TrackingSpoolsController;
      eventController.add(WsEvent.printingSpoolDeleted(id: 's-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingSpoolsControllerProvider.notifier)
              as _TrackingSpoolsController;
      expect(afterNotifier.id, beforeNotifier.id);
      expect(afterNotifier.loads, 1);
    });

    test('printingPrinterCreated invalidates printers controller', () async {
      final beforeNotifier =
          container.read(printingPrintersControllerProvider.notifier)
              as _TrackingPrintersController;
      eventController.add(
        WsEvent.printingPrinterCreated(id: 'p-1', name: 'Voron'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingPrintersControllerProvider.notifier)
              as _TrackingPrintersController;
      expect(afterNotifier.id, isNot(beforeNotifier.id));
    });

    test('printingSettingsUpdated invalidates settings controller', () async {
      final beforeNotifier =
          container.read(printingSettingsControllerProvider.notifier)
              as _TrackingSettingsController;
      eventController.add(WsEvent.printingSettingsUpdated(groupId: 'g-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingSettingsControllerProvider.notifier)
              as _TrackingSettingsController;
      expect(afterNotifier.id, isNot(beforeNotifier.id));
    });

    test(
      'printingLabelPresetCreated invalidates label-presets controller',
      () async {
        final beforeNotifier =
            container.read(printingLabelPresetsControllerProvider.notifier)
                as _TrackingLabelPresetsController;
        eventController.add(
          WsEvent.printingLabelPresetCreated(id: 'lp-1', name: 'Drawer'),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final afterNotifier =
            container.read(printingLabelPresetsControllerProvider.notifier)
                as _TrackingLabelPresetsController;
        expect(afterNotifier.id, isNot(beforeNotifier.id));
      },
    );

    test(
      'printingSpoolBatch reloads the list once AND invalidates each detail',
      () async {
        // Pre-warm three detail providers so the family instantiates.
        final beforeA =
            container.read(printingSpoolDetailControllerProvider('a').notifier)
                as _TrackingSpoolDetailController;
        final beforeB =
            container.read(printingSpoolDetailControllerProvider('b').notifier)
                as _TrackingSpoolDetailController;
        final beforeC =
            container.read(printingSpoolDetailControllerProvider('c').notifier)
                as _TrackingSpoolDetailController;

        final beforeListNotifier =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;

        eventController.add(
          WsEvent.printingSpoolBatch(action: 'archive', ids: ['a', 'b', 'c']),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));

        final afterListNotifier =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;
        expect(afterListNotifier.id, beforeListNotifier.id);
        expect(afterListNotifier.loads, 1);

        // Each detail provider should have been re-created.
        final afterA =
            container.read(printingSpoolDetailControllerProvider('a').notifier)
                as _TrackingSpoolDetailController;
        final afterB =
            container.read(printingSpoolDetailControllerProvider('b').notifier)
                as _TrackingSpoolDetailController;
        final afterC =
            container.read(printingSpoolDetailControllerProvider('c').notifier)
                as _TrackingSpoolDetailController;
        expect(identical(afterA, beforeA), isFalse);
        expect(identical(afterB, beforeB), isFalse);
        expect(identical(afterC, beforeC), isFalse);
      },
    );

    test(
      'printingSpoolUpdated reloads the list and refreshes an open detail',
      () async {
        final detail =
            container.read(
                  printingSpoolDetailControllerProvider('s-9').notifier,
                )
                as _TrackingSpoolDetailController;
        eventController.add(
          WsEvent.printingSpoolUpdated(spoolId: 's-9', filamentName: 'PLA'),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final list =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;
        expect(list.loads, 1);
        expect(detail.refreshes, 1);
      },
    );

    test(
      'regression: printingSpoolUpdated does NOT call snackbar handler when no handler is registered',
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
      },
    );

    test(
      'regression: printingSpoolEmpty does not invalidate list providers',
      () async {
        // Phase 154 keeps list providers stable on the per-spool low/empty
        // notifications — only the matching detail family is refreshed.
        final beforeNotifier =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;
        eventController.add(
          WsEvent.printingSpoolEmpty(spoolId: 's-1', filamentName: 'PLA'),
        );
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final afterNotifier =
            container.read(printingSpoolsControllerProvider.notifier)
                as _TrackingSpoolsController;
        expect(afterNotifier.id, beforeNotifier.id);
      },
    );

    test(
      'printingManufacturerUpdated invalidates manufacturers controller',
      () async {
        final beforeNotifier =
            container.read(printingManufacturersControllerProvider.notifier)
                as _TrackingManufacturersController;
        eventController.add(WsEvent.printingManufacturerUpdated(id: 'm-1'));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final afterNotifier =
            container.read(printingManufacturersControllerProvider.notifier)
                as _TrackingManufacturersController;
        expect(afterNotifier.id, isNot(beforeNotifier.id));
      },
    );

    test(
      'printingManufacturerDeleted invalidates manufacturers controller',
      () async {
        final beforeNotifier =
            container.read(printingManufacturersControllerProvider.notifier)
                as _TrackingManufacturersController;
        eventController.add(WsEvent.printingManufacturerDeleted(id: 'm-1'));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final afterNotifier =
            container.read(printingManufacturersControllerProvider.notifier)
                as _TrackingManufacturersController;
        expect(afterNotifier.id, isNot(beforeNotifier.id));
      },
    );

    test('printingPrinterUpdated invalidates printers controller', () async {
      final beforeNotifier =
          container.read(printingPrintersControllerProvider.notifier)
              as _TrackingPrintersController;
      eventController.add(WsEvent.printingPrinterUpdated(id: 'p-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingPrintersControllerProvider.notifier)
              as _TrackingPrintersController;
      expect(afterNotifier.id, isNot(beforeNotifier.id));
    });

    test('printingPrinterDeleted invalidates printers controller', () async {
      final beforeNotifier =
          container.read(printingPrintersControllerProvider.notifier)
              as _TrackingPrintersController;
      eventController.add(WsEvent.printingPrinterDeleted(id: 'p-1'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final afterNotifier =
          container.read(printingPrintersControllerProvider.notifier)
              as _TrackingPrintersController;
      expect(afterNotifier.id, isNot(beforeNotifier.id));
    });

    test(
      'printingLabelPresetUpdated invalidates label-presets controller',
      () async {
        final beforeNotifier =
            container.read(printingLabelPresetsControllerProvider.notifier)
                as _TrackingLabelPresetsController;
        eventController.add(WsEvent.printingLabelPresetUpdated(id: 'lp-1'));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final afterNotifier =
            container.read(printingLabelPresetsControllerProvider.notifier)
                as _TrackingLabelPresetsController;
        expect(afterNotifier.id, isNot(beforeNotifier.id));
      },
    );

    test(
      'printingLabelPresetDeleted invalidates label-presets controller',
      () async {
        final beforeNotifier =
            container.read(printingLabelPresetsControllerProvider.notifier)
                as _TrackingLabelPresetsController;
        eventController.add(WsEvent.printingLabelPresetDeleted(id: 'lp-1'));
        await Future<void>.delayed(const Duration(milliseconds: 20));
        final afterNotifier =
            container.read(printingLabelPresetsControllerProvider.notifier)
                as _TrackingLabelPresetsController;
        expect(afterNotifier.id, isNot(beforeNotifier.id));
      },
    );
  });
}
