import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/printing_api_paths.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_analytics_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_locations_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_printers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_detail_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_dashboard_screen.dart';
import 'package:hoomi_app/features/printing/ui/printer_status_label.dart';
import 'package:hoomi_app/features/printing/ui/printing_spool_detail_screen.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_printer_auto_jobs_section.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_spool_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/shell_route_harness.dart';
import '../../helpers/still_background.dart';

/// Wave 10 Task 10.5 (S8): 3D printing root + spool detail in the design.

final _en = lookupAppLocalizations(const Locale('en'));

class _MockLocationsRepo extends Mock implements LocationsRepository {}

/// Repository whose only reachable call is the printer's current job.
class _FakeRepo extends PrintingRepository {
  _FakeRepo({this.jobs = const []}) : super(Dio());

  final List<PrintJobOut> jobs;

  @override
  Future<List<PrintJobOut>> fetchSpoolJobs(
    String spoolId, {
    int? limit = 100,
    CancelToken? cancelToken,
  }) async => jobs;
}

/// One printer to load into; the PUT waits for [gate].
class _LoadRepo extends _FakeRepo {
  _LoadRepo(this.gate);

  final Completer<void> gate;
  final updates = <String>[];

  @override
  Future<List<PrinterOut>> fetchPrinters({CancelToken? cancelToken}) async =>
      const [PrinterOut(id: 'p1', name: 'Prusa MK4')];

  @override
  Future<PrinterOut> updatePrinter(
    String id,
    PrinterUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updates.add(id);
    await gate.future;
    return PrinterOut(id: id, name: 'Prusa MK4', activeSpoolId: 's1');
  }
}

final _stubRepo = PrintingRepository(Dio());

class _FakeSpools extends PrintingSpoolsController {
  _FakeSpools(List<SpoolOut> spools)
    : super(repository: _stubRepo, cancelToken: CancelToken()) {
    state = state.copyWith(
      status: PrintingSpoolsStatus.loaded,
      allSpools: spools,
      filteredSpools: spools,
      lowStockSpools: spools
          .where((s) => s.weightRemaining / s.weightTotal < 0.1)
          .toList(),
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _FakeAnalytics extends PrintingAnalyticsController {
  _FakeAnalytics() : super(repository: _stubRepo, cancelToken: CancelToken());

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _FakePrinters extends PrintingPrintersController {
  _FakePrinters(List<PrinterOut> printers)
    : super(repository: _stubRepo, cancelToken: CancelToken()) {
    state = state.copyWith(
      status: printers.isEmpty
          ? PrintingPrintersStatus.empty
          : PrintingPrintersStatus.loaded,
      printers: printers,
    );
  }

  @override
  Future<void> load() async {}
}

class _FakeDetail extends PrintingSpoolDetailController {
  _FakeDetail(SpoolOut spool)
    : super(
        spoolId: spool.id,
        repository: _stubRepo,
        cancelToken: CancelToken(),
      ) {
    state = PrintingSpoolDetailState(
      spoolId: spool.id,
      status: PrintingSpoolDetailStatus.loaded,
      spool: spool,
      jobs: const [],
      mutationStatus: PrintingMutationStatus.idle,
    );
  }

  final adjustments = <WeightAdjustment>[];

  @override
  Future<void> adjustWeight(WeightAdjustment request) async {
    adjustments.add(request);
    state = state.copyWith(mutationStatus: PrintingMutationStatus.success);
  }

  @override
  Future<void> refresh() async {}
}

class _StubLocations extends PrintingLocationsController {
  _StubLocations() : super(_MockLocationsRepo());

  @override
  PrintingLocationsState get state => const PrintingLocationsState(
    status: PrintingLocationsStatus.loaded,
    locations: [],
  );

  @override
  Future<void> refresh() async {}
}

SpoolOut _spool(
  String id,
  String name, {
  double total = 1000,
  double remaining = 750,
  double? empty,
  FilamentOut? filament,
}) => SpoolOut(
  id: id,
  weightTotal: total,
  weightUsed: total - remaining,
  weightRemaining: remaining,
  emptySpoolWeight: empty,
  filament:
      filament ??
      FilamentOut(
        id: 'f-$id',
        name: name,
        material: 'PLA',
        colors: const ['#1E88E5'],
        manufacturer: const ManufacturerOut(id: 'm1', name: 'Prusament'),
      ),
);

final _low = _spool('low', 'Galaxy Black', remaining: 50);
final _ok = _spool('ok', 'Jade White', remaining: 750);

Widget _app(Widget home, List<Override> overrides, {Locale? locale}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        locale: locale ?? const Locale('en'),
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

List<Override> _dashOverrides({
  List<SpoolOut>? spools,
  List<PrinterOut> printers = const [],
  List<PrintJobOut> jobs = const [],
}) => [
  printingRepositoryProvider.overrideWithValue(_FakeRepo(jobs: jobs)),
  printingSpoolsControllerProvider.overrideWith(
    (ref) => _FakeSpools(spools ?? [_low, _ok]),
  ),
  printingAnalyticsControllerProvider.overrideWith((ref) => _FakeAnalytics()),
  printingPrintersControllerProvider.overrideWith(
    (ref) => _FakePrinters(printers),
  ),
];

Future<_FakeDetail> _pumpDetail(WidgetTester tester, SpoolOut spool) async {
  tester.view.physicalSize = const Size(420, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final detail = _FakeDetail(spool);
  await tester.pumpWidget(
    _app(PrintingSpoolDetailScreen(spoolId: spool.id), [
      printingRepositoryProvider.overrideWithValue(_FakeRepo()),
      usableModulesProvider.overrideWithValue(const {'shopping'}),
      printingSpoolDetailControllerProvider.overrideWith((ref, id) => detail),
      printingLocationsControllerProvider.overrideWith(
        (ref) => _StubLocations(),
      ),
    ]),
  );
  await tester.pumpAndSettle();
  return detail;
}

Future<void> _weigh(WidgetTester tester, String value) async {
  final field = find.descendant(
    of: find.byType(HField),
    matching: find.byType(TextField),
  );
  await tester.ensureVisible(field);
  await tester.enterText(field, value);
  await tester.tap(find.widgetWithText(HButton, _en.commonSave));
  await tester.pumpAndSettle();
}

void main() {
  group('root', () {
    Future<void> pumpRoot(
      WidgetTester tester, {
      List<PrinterOut> printers = const [],
      List<PrintJobOut> jobs = const [],
      bool settle = true,
    }) async {
      tester.view.physicalSize = const Size(420, 2600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(
          const PrintingDashboardScreen(),
          _dashOverrides(printers: printers, jobs: jobs),
        ),
      );
      if (settle) {
        await tester.pumpAndSettle();
      } else {
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    testWidgets('ring shows remaining fraction and danger when low', (
      tester,
    ) async {
      await pumpRoot(tester);
      final g = tester.element(find.byType(PrintingDashboardScreen)).glass;

      HRing ringOf(String id) => tester.widget<HRing>(
        find.descendant(
          of: find.byKey(ValueKey('printing-spool-$id')),
          matching: find.byType(HRing),
        ),
      );

      expect(ringOf('low').value, closeTo(0.05, 1e-9));
      expect(ringOf('low').color, g.danger.fg);
      expect(ringOf('ok').value, closeTo(0.75, 1e-9));
      expect(ringOf('ok').color, g.accent);
      expect(find.text(_en.printingHomeRunningLow), findsOneWidget);
      expect(find.text(_en.printingHomePercentLeft('75')), findsOneWidget);
      expect(
        find.text(_en.printingHomeGramsLeft('Prusament', '50')),
        findsOneWidget,
      );
      // BigTitle subtitle: 2 spools · 1 running low.
      expect(find.text(_en.printingHomeSubtitle(2, 1)), findsOneWidget);
    });

    testWidgets('printing job shows progress bar', (tester) async {
      await pumpRoot(
        tester,
        settle: false,
        printers: const [
          PrinterOut(
            id: 'p1',
            name: 'Prusa MK4',
            status: 'printing',
            activeSpoolId: 'ok',
            activeSpoolName: 'Jade White',
          ),
          PrinterOut(
            id: 'p2',
            name: 'Ender 3',
            status: 'ready',
            activeSpoolId: 'low',
            activeSpoolName: 'Galaxy Black',
          ),
        ],
        jobs: const [
          PrintJobOut(id: 'j1', name: 'Plant pot', status: 'in_progress'),
          PrintJobOut(
            id: 'j2',
            name: 'Plant pot holder',
            status: 'in_progress',
            printerId: 'p1',
          ),
        ],
      );
      await tester.pump();

      expect(find.text(_en.printingPrintersTitle), findsOneWidget);
      // Current job of the printing printer, with the progress bar.
      expect(find.text('Plant pot holder'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              w.properties.label == _en.printingHomePrintInProgress,
        ),
        findsOneWidget,
      );
      expect(find.text(_en.printingPrinterStatusPrinting), findsOneWidget);
      // An idle printer shows its loaded spool instead.
      expect(find.text(_en.printingHomeLoaded('Galaxy Black')), findsOneWidget);
      expect(find.text(_en.printingPrinterStatusReady), findsOneWidget);
    });

    // FINAL review Important 3: the root reads the printer detail's job
    // cache and status mapping, so both pages agree.
    testWidgets('printer rows share the detail job cache and status pill', (
      tester,
    ) async {
      const printing = PrinterOut(
        id: 'p1',
        name: 'Prusa MK4',
        status: 'printing',
        activeSpoolId: 'ok',
      );
      await pumpRoot(
        tester,
        settle: false,
        printers: const [
          printing,
          PrinterOut(id: 'p3', name: 'Voron', status: 'disconnected'),
        ],
        jobs: const [
          PrintJobOut(
            id: 'j2',
            name: 'Plant pot holder',
            status: 'in_progress',
            printerId: 'p1',
          ),
        ],
      );
      await tester.pump();

      final container = ProviderScope.containerOf(
        tester.element(find.byType(PrintingDashboardScreen)),
      );
      // Same family entry the detail's hero + jobs list watch.
      final jobs = container
          .read(printerJobsProvider(printerJobsKey(printing)))
          .valueOrNull;
      expect(jobs?.map((j) => j.id), ['j2']);

      expect(find.byType(PrinterStatusPill), findsNWidgets(2));
      // "Disconnected" is the shared neutral pill (as on the list and
      // detail), not a warn HPill.
      final disconnected = find.ancestor(
        of: find.text(_en.printingPrinterStatusDisconnected),
        matching: find.byType(PrinterStatusPill),
      );
      expect(disconnected, findsOneWidget);
      expect(
        find.descendant(of: disconnected, matching: find.byType(HPill)),
        findsNothing,
      );
      expect(printerStatusTone('disconnected'), isNull);
      expect(find.byType(PrintProgressBar), findsOneWidget);
    });

    testWidgets('keep-list: every dashboard action stays reachable', (
      tester,
    ) async {
      await pumpRoot(tester);
      // Top-bar tools (design) and the old quick actions.
      for (final label in [
        _en.printingCatalogTitle,
        _en.printingMaterialsTitle,
        _en.printingManufacturersTitle,
        _en.printingLabelPresetsTitle,
        _en.printingLocationsTitle,
        _en.printingSettingsTitle,
      ]) {
        expect(find.byTooltip(label), findsOneWidget, reason: label);
      }
      // Add spool FAB, Scan, Batch create.
      expect(find.text(_en.printingAddSpoolTooltip), findsOneWidget);
      expect(find.text(_en.printingHomeScanLabel), findsOneWidget);
      expect(find.text(_en.printingBatchCreateTooltip), findsOneWidget);
      // Spools / Bottles (Active Spools "See all") and Printers "See all".
      expect(find.text(_en.printingActiveSpoolsSection), findsOneWidget);
      expect(find.text(_en.printingSeeAll), findsNWidgets(2));
      // Printers list (empty row links to the printers screen).
      expect(find.text(_en.printingPrintersEmptyHeading), findsOneWidget);
      // Low stock alerts.
      expect(find.text(_en.printingLowStockSection), findsOneWidget);
      // Analytics stay below the design part.
      expect(find.text(_en.printingWidgetStatCardsTitle), findsOneWidget);

      // Long-press → multi-select with bulk actions.
      await tester.longPress(find.byKey(const ValueKey('printing-spool-ok')));
      await tester.pumpAndSettle();
      expect(find.text(_en.printingSelectedCount(1)), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('bulkActionsBtn')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('bulkArchiveBtn')), findsOneWidget);
      expect(find.byKey(const ValueKey('bulkUnarchiveBtn')), findsOneWidget);
      expect(find.byKey(const ValueKey('bulkDeleteBtn')), findsOneWidget);
    });

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets('320 px / 2x text (${locale.languageCode}) has no overflow', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 640),
              textScaler: TextScaler.linear(2),
            ),
            child: _app(
              const PrintingDashboardScreen(),
              _dashOverrides(
                printers: const [
                  PrinterOut(
                    id: 'p2',
                    name: 'Ender 3 V2 Neo Workshop',
                    status: 'disconnected',
                  ),
                ],
              ),
              locale: locale,
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.drag(
          find.byType(CustomScrollView),
          const Offset(0, -1200),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('spool detail', () {
    testWidgets('weigh saves remaining = input − empty weight', (tester) async {
      final detail = await _pumpDetail(
        tester,
        _spool('s1', 'Galaxy Black', remaining: 750, empty: 250),
      );
      expect(find.text(_en.printingWeighBody('250')), findsOneWidget);

      await _weigh(tester, '1070');

      // 1070 − 250 = 820 g left of 1000 → 180 g used.
      expect(detail.adjustments, hasLength(1));
      expect(detail.adjustments.single.weightUsed, closeTo(180, 1e-9));
      expect(find.text(_en.printingWeightAdjustSuccess), findsOneWidget);
    });

    testWidgets('weigh falls back to the manufacturer empty weight and caps '
        'at the total', (tester) async {
      final detail = await _pumpDetail(
        tester,
        _spool(
          's2',
          'Jade',
          filament: const FilamentOut(
            id: 'f',
            name: 'Jade',
            material: 'PETG',
            manufacturer: ManufacturerOut(
              id: 'm',
              name: 'Esun',
              emptySpoolWeight: 200,
            ),
          ),
        ),
      );
      await _weigh(tester, '1500');
      // 1500 − 200 = 1300 > 1000 total → full spool, nothing used.
      expect(detail.adjustments.single.weightUsed, 0);
    });

    testWidgets('weight below empty weight shows error', (tester) async {
      final detail = await _pumpDetail(
        tester,
        _spool('s1', 'Galaxy Black', remaining: 750, empty: 250),
      );

      await _weigh(tester, '200');

      expect(find.text(_en.printingWeighBelowEmpty('250')), findsOneWidget);
      expect(detail.adjustments, isEmpty);
    });

    // S11: `double.tryParse` accepts "NaN" / "Infinity".
    for (final raw in ['NaN', 'Infinity']) {
      testWidgets('weigh rejects $raw', (tester) async {
        final detail = await _pumpDetail(
          tester,
          _spool('s1', 'Galaxy Black', remaining: 750, empty: 250),
        );
        await _weigh(tester, raw);
        expect(find.text(_en.printingWeighInvalid), findsOneWidget);
        expect(detail.adjustments, isEmpty);
      });
    }

    // S11: leaving during the PUT must still refresh the printers.
    testWidgets('Load into printer refreshes printers after leaving', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(420, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final gate = Completer<void>();
      final repo = _LoadRepo(gate);
      var printerLoads = 0;
      final spool = _spool('s1', 'Galaxy Black');
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (c) => TextButton(
              onPressed: () => Navigator.of(c).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const PrintingSpoolDetailScreen(spoolId: 's1'),
                ),
              ),
              child: const Text('open'),
            ),
          ),
          [
            printingRepositoryProvider.overrideWithValue(repo),
            usableModulesProvider.overrideWithValue(const {'shopping'}),
            printingSpoolDetailControllerProvider.overrideWith(
              (ref, id) => _FakeDetail(spool),
            ),
            printingLocationsControllerProvider.overrideWith(
              (ref) => _StubLocations(),
            ),
            printingPrintersControllerProvider.overrideWith((ref) {
              printerLoads++;
              return _FakePrinters(const []);
            }),
          ],
        ),
      );
      final container = ProviderScope.containerOf(
        tester.element(find.text('open')),
      );
      final sub = container.listen(
        printingPrintersControllerProvider,
        (_, _) {},
      );
      addTearDown(sub.close);
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final before = printerLoads;

      await tester.tap(find.text(_en.printingSpoolLoad));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Prusa MK4'));
      await tester.pumpAndSettle();
      expect(repo.updates, ['p1']);
      // Leave while the PUT is in flight.
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();
      gate.complete();
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(printerLoads, before + 1);
    });

    testWidgets('hero ring, low banner and print settings', (tester) async {
      await _pumpDetail(
        tester,
        _spool(
          's3',
          'Galaxy Black',
          remaining: 100,
          filament: const FilamentOut(
            id: 'f',
            name: 'Galaxy Black',
            material: 'PLA',
            diameter: 1.75,
            printTempMin: 200,
            printTempMax: 220,
            bedTempMin: 60,
            bedTempMax: 60,
          ),
        ),
      );
      final g = tester.element(find.byType(PrintingSpoolDetailScreen)).glass;
      final ring = tester.widget<HRing>(find.byType(HRing));
      expect(ring.value, closeTo(0.1, 1e-9));
      expect(ring.color, g.danger.fg);
      expect(find.text(_en.printingSpoolGrams('100')), findsOneWidget);
      expect(find.text(_en.printingSpoolRingOf('1000')), findsOneWidget);
      expect(find.text('PLA · 1.75 mm'), findsOneWidget);
      expect(find.text(_en.printingHomeRunningLow), findsOneWidget);
      expect(find.text(_en.printingSpoolBuyMore), findsOneWidget);
      expect(
        find.text(_en.printingSpoolTempRange('200', '220')),
        findsOneWidget,
      );
      expect(find.text(_en.printingSpoolTemp('60')), findsOneWidget);
    });

    testWidgets('keep-list: every spool action stays reachable', (
      tester,
    ) async {
      await _pumpDetail(tester, _spool('s1', 'Galaxy Black', empty: 250));
      expect(find.byTooltip(_en.printingWeightHistoryTooltip), findsOneWidget);
      expect(find.byTooltip(_en.printingAdjustWeightTooltip), findsOneWidget);
      expect(find.text(_en.printingSpoolPrintLabel), findsOneWidget);
      expect(find.text(_en.printingSpoolLoad), findsOneWidget);
      expect(find.text(_en.printingBulkActionArchive), findsOneWidget);
      expect(find.text(_en.printingAddJob), findsOneWidget);
      // "Used for" links to the weight history.
      expect(find.text(_en.printingWeightHistoryTitle), findsOneWidget);
      expect(find.text(_en.printingSpoolLocation), findsOneWidget);

      await tester.tap(find.byTooltip(_en.printingSpoolMoreActions));
      await tester.pumpAndSettle();
      expect(find.text(_en.printingSpoolEditMenu), findsOneWidget);
      expect(find.text(_en.printingSpoolLabelMenu), findsOneWidget);
      expect(find.byKey(const ValueKey('spoolArchiveMenu')), findsOneWidget);
      expect(find.text(_en.printingDeleteSpoolMenu), findsOneWidget);
    });

    testWidgets('D8: "Dry it" is omitted (no drying API)', (tester) async {
      await _pumpDetail(tester, _spool('s1', 'Galaxy Black'));
      expect(find.text('Dry it'), findsNothing);
      expect(find.byIcon(Icons.heat_pump_outlined), findsNothing);
    });
  });

  testWidgets('ring card is low below 20 %', (tester) async {
    expect(printingSpoolIsLow(_spool('a', 'A', remaining: 199)), isTrue);
    expect(printingSpoolIsLow(_spool('b', 'B', remaining: 200)), isFalse);
  });

  // Wave 10 S11: table over every manifest route with module
  // `threeDPrinting` that renders in the shell, pumped at its path through
  // the real route tree (shell-drawn bars count, e.g. printingLocations).
  // Reads hit an offline Dio, so data screens show their error state.
  group('all printing routes build', () {
    setUp(stillGlassBackground);
    final routes = shellRoutesOf('threeDPrinting');

    test('all printing routes build: table is not empty', () {
      expect(routes.length, greaterThan(10));
    });

    Future<void> pumpRoute(
      WidgetTester tester,
      RouteSpec spec, {
      Map<String, Object> fixtures = const {},
    }) async {
      final root = rootPathOf(spec);
      final router = harnessRouter(initialLocation: root);
      await pumpHarness(
        tester,
        router,
        await harnessOverrides(fixtures: fixtures),
      );
      if (spec.path != root) {
        router.push(concretePath(spec));
        await pumpFrames(tester);
      }
      expect(tester.takeException(), isNull);
      expect(routerPath(router), concretePath(spec));
      expect(topBars, findsWidgets, reason: '${spec.id} has no top bar');
    }

    for (final spec in routes) {
      testWidgets('all printing routes build: ${spec.id}', (tester) async {
        await pumpRoute(tester, spec);
      });
    }

    // `:id` routes again with the spool / printer GET answered.
    final fixtures = <String, Object>{
      PrintingApiPaths.spool('x1'): _spool('x1', 'Galaxy Black'),
      PrintingApiPaths.spoolJobs('x1'): const <Object>[],
      PrintingApiPaths.printer('x1'): const PrinterOut(
        id: 'x1',
        name: 'Prusa MK4',
      ),
    };
    const loaded = {
      'printingSpoolDetail': 'Galaxy Black',
      'printingPrinterDetail': 'Prusa MK4',
    };
    for (final spec in routes.where((r) => r.path.contains(':'))) {
      testWidgets('all printing routes build: ${spec.id} (loaded)', (
        tester,
      ) async {
        await pumpRoute(tester, spec, fixtures: fixtures);
        final text = loaded[spec.id];
        if (text != null) expect(find.text(text), findsWidgets);
      });
    }
  });
}
