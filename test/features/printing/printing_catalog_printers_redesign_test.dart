import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_catalog_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_manufacturers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_printer_detail_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_printers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_settings_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_catalog_screen.dart';
import 'package:hoomi_app/features/printing/ui/printing_manufacturers_screen.dart';
import 'package:hoomi_app/features/printing/ui/printing_materials_screen.dart';
import 'package:hoomi_app/features/printing/ui/printing_printer_detail_screen.dart';
import 'package:hoomi_app/features/printing/ui/printing_printers_list_screen.dart';

import '../../helpers/glass_scroll.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_filter_sheet.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_import_sheet.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_json_preview_sheet.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_filament_form_dialog.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_manufacturer_form_dialog.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_printer_card.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_printer_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

// Keep-list for the Wave 10 S9 redesign (printers, catalog, materials,
// manufacturers): one expectation per user action that existed before the
// rewrite, plus the 320 px / 2x no-overflow check on printer detail.

class _MockDio extends Mock implements Dio {}

PrintingRepository _repo() => PrintingRepository(_MockDio());

/// Repository fake: only the calls these screens make without a stub.
class _FakeRepo implements PrintingRepository {
  _FakeRepo([this.jobs = const []]);

  final List<PrintJobOut> jobs;

  @override
  Future<List<PrintJobOut>> fetchSpoolJobs(
    String spoolId, {
    int? limit = 100,
    CancelToken? cancelToken,
  }) async => jobs;

  @override
  Future<ExternalFilamentPage> browseCatalog({
    String? q,
    int page = 1,
    int limit = 20,
    String? sourceId,
    String? material,
    String? manufacturer,
    double? diameter,
    double? densityMin,
    double? densityMax,
    String? color,
    CancelToken? cancelToken,
  }) async => const ExternalFilamentPage(items: [], total: 0, page: 1);

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final AppLocalizations _en = lookupAppLocalizations(const Locale('en'));

Widget _app({
  required Widget home,
  List<Override> overrides = const [],
  Locale? locale,
  List<RouteBase> extraRoutes = const [],
  String initialLocation = '/',
  double textScale = 1,
  bool reduceMotion = false,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(path: '/', builder: (c, s) => home),
      GoRoute(path: '/start', builder: (c, s) => home),
      ...extraRoutes,
    ],
  );
  return ProviderScope(
    overrides: [dioProvider.overrideWithValue(_MockDio()), ...overrides],
    child: MaterialApp.router(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
          disableAnimations: reduceMotion,
        ),
        child: child!,
      ),
    ),
  );
}

GoRoute _marker(String path, String text) => GoRoute(
  path: path,
  builder: (c, s) => Scaffold(body: Center(child: Text(text))),
);

// ─── Printers ────────────────────────────────────────────────────────────────

class _StubPrinters extends PrintingPrintersController {
  _StubPrinters(List<PrinterOut> seed, {PrintingPrintersStatus? status})
    : super(repository: _repo(), cancelToken: CancelToken()) {
    state = state.copyWith(
      status:
          status ??
          (seed.isEmpty
              ? PrintingPrintersStatus.empty
              : PrintingPrintersStatus.loaded),
      printers: seed,
    );
  }

  final toggles = <(String, bool)>[];
  final deleted = <String>[];
  int refreshes = 0;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async => refreshes++;

  @override
  Future<PrinterOut> toggleEnabled(String id, bool enabled) async {
    toggles.add((id, enabled));
    return state.printers.firstWhere((p) => p.id == id);
  }

  @override
  Future<void> deletePrinter(String id) async => deleted.add(id);
}

class _StubDetail extends PrintingPrinterDetailController {
  _StubDetail(String id, {PrinterOut? printer, PrintingPrinterDetailStatus? st})
    : super(printerId: id, repository: _repo(), cancelToken: CancelToken()) {
    state = state.copyWith(
      status:
          st ??
          (printer == null
              ? PrintingPrinterDetailStatus.notFound
              : PrintingPrinterDetailStatus.loaded),
      printer: printer,
    );
  }

  final toggles = <bool>[];
  int tests = 0;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<PrinterTestResult> testConnection() async {
    tests++;
    return const PrinterTestResult(success: true, version: 'v0.12');
  }

  @override
  Future<PrinterOut> toggleEnabled(bool enabled) async {
    toggles.add(enabled);
    return state.printer!;
  }
}

const _voron = PrinterOut(
  id: 'p1',
  name: 'Voron 2.4',
  moonrakerUrl: 'http://voron.local:7125',
  status: 'ready',
  hasApiKey: true,
);

Finder _monitoringToggle() => find.byWidgetPredicate(
  (w) => w is Switch || w.runtimeType.toString() == 'HToggle',
);

void main() {
  group('printers list', () {
    Widget list(_StubPrinters c, {bool openCreate = false, Locale? locale}) =>
        _app(
          home: PrintingPrintersListScreen(openCreate: openCreate),
          locale: locale,
          overrides: [
            printingPrintersControllerProvider.overrideWith((ref) => c),
            printingRepositoryProvider.overrideWithValue(_FakeRepo()),
          ],
          extraRoutes: [
            _marker('/3d-printing/printers/:id', 'printer-detail-route'),
          ],
        );

    testWidgets('add action opens the create sheet', (tester) async {
      await tester.pumpWidget(list(_StubPrinters([_voron])));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingPrintersAddTooltip));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingPrinterFormSheet), findsOneWidget);
    });

    testWidgets('row shows name, url and status; tap opens detail', (
      tester,
    ) async {
      await tester.pumpWidget(list(_StubPrinters([_voron])));
      await tester.pumpAndSettle();
      expect(find.text('Voron 2.4'), findsOneWidget);
      expect(find.textContaining('http://voron.local:7125'), findsOneWidget);
      expect(find.text(_en.printingPrinterStatusReady), findsOneWidget);
      await tester.tap(find.text('Voron 2.4'));
      await tester.pumpAndSettle();
      expect(find.text('printer-detail-route'), findsOneWidget);
    });

    testWidgets('monitoring switch toggles enabled', (tester) async {
      final c = _StubPrinters([_voron]);
      await tester.pumpWidget(list(c));
      await tester.pumpAndSettle();
      await tester.tap(_monitoringToggle());
      await tester.pumpAndSettle();
      expect(c.toggles, [('p1', false)]);
    });

    testWidgets('empty state CTA opens the create sheet', (tester) async {
      await tester.pumpWidget(list(_StubPrinters(const [])));
      await tester.pumpAndSettle();
      expect(find.text(_en.printingPrintersEmptyHeading), findsOneWidget);
      await tester.tap(find.text(_en.printingPrintersEmptyCta));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingPrinterFormSheet), findsOneWidget);
    });

    testWidgets('failure state offers retry', (tester) async {
      final c = _StubPrinters(const [], status: PrintingPrintersStatus.failure);
      await tester.pumpWidget(list(c));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.retry));
      await tester.pumpAndSettle();
      expect(c.refreshes, 1);
    });

    testWidgets('openCreate opens the sheet on the first frame', (
      tester,
    ) async {
      await tester.pumpWidget(list(_StubPrinters([_voron]), openCreate: true));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingPrinterFormSheet), findsOneWidget);
    });
  });

  group('printer detail', () {
    Widget detail(
      _StubDetail d, {
      _StubPrinters? list,
      Locale? locale,
      double textScale = 1,
      bool reduceMotion = false,
      List<PrintJobOut> jobs = const [],
    }) {
      final lc = list ?? _StubPrinters([_voron]);
      return _app(
        home: PrintingPrinterDetailScreen(printerId: 'p1'),
        locale: locale,
        textScale: textScale,
        reduceMotion: reduceMotion,
        initialLocation: '/start',
        overrides: [
          printingPrinterDetailControllerProvider.overrideWith((ref, id) => d),
          printingPrintersControllerProvider.overrideWith((ref) => lc),
          printingRepositoryProvider.overrideWithValue(_FakeRepo(jobs)),
        ],
        extraRoutes: [
          _marker('/3d-printing/printers', 'printers-list-route'),
          _marker('/3d-printing/:id', 'spool-detail-route'),
        ],
      );
    }

    testWidgets('shows connection facts, status and no-active-spool', (
      tester,
    ) async {
      await tester.pumpWidget(detail(_StubDetail('p1', printer: _voron)));
      await tester.pumpAndSettle();
      expect(find.text('Voron 2.4'), findsWidgets);
      expect(find.text('http://voron.local:7125'), findsWidgets);
      expect(find.text(_en.printingPrinterApiKeyStored), findsOneWidget);
      expect(find.text(_en.printingPrinterStatusReady), findsWidgets);
      expect(find.text(_en.printingPrinterNoActiveSpool), findsOneWidget);
    });

    testWidgets('edit opens the form sheet', (tester) async {
      await tester.pumpWidget(detail(_StubDetail('p1', printer: _voron)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingPrinterEditTooltip).first);
      await tester.pumpAndSettle();
      expect(find.byType(PrintingPrinterFormSheet), findsOneWidget);
    });

    testWidgets('test connection runs the test and reports the version', (
      tester,
    ) async {
      final d = _StubDetail('p1', printer: _voron);
      await tester.pumpWidget(detail(d));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingPrinterTestConnectionButton));
      await tester.pumpAndSettle();
      expect(d.tests, 1);
      expect(
        find.text(_en.printingPrinterTestSuccess('v0.12')),
        findsOneWidget,
      );
    });

    testWidgets('delete asks for confirmation then deletes and leaves', (
      tester,
    ) async {
      final list = _StubPrinters([_voron]);
      await tester.pumpWidget(
        detail(_StubDetail('p1', printer: _voron), list: list),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(
        find.text(_en.printingPrinterDeleteTooltip).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingPrinterDeleteTooltip).first);
      await tester.pumpAndSettle();
      expect(
        find.text(_en.printingPrinterDeleteConfirm('Voron 2.4')),
        findsOneWidget,
      );
      await tester.tap(
        find.widgetWithText(FilledButton, _en.printingPrinterDeleteTooltip),
      );
      await tester.pumpAndSettle();
      expect(list.deleted, ['p1']);
      expect(find.text('printers-list-route'), findsOneWidget);
    });

    testWidgets('delete confirmation can be cancelled', (tester) async {
      final list = _StubPrinters([_voron]);
      await tester.pumpWidget(
        detail(_StubDetail('p1', printer: _voron), list: list),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(
        find.text(_en.printingPrinterDeleteTooltip).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingPrinterDeleteTooltip).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.cancel));
      await tester.pumpAndSettle();
      expect(list.deleted, isEmpty);
    });

    testWidgets('active spool opens the spool detail', (tester) async {
      final printer = _voron.copyWith(
        activeSpoolId: 's9',
        activeSpoolName: 'Galaxy Black',
      );
      await tester.pumpWidget(detail(_StubDetail('p1', printer: printer)));
      await tester.pumpAndSettle();
      await tester.ensureCentered(find.text('Galaxy Black'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Galaxy Black'));
      await tester.pumpAndSettle();
      expect(find.text('spool-detail-route'), findsOneWidget);
    });

    testWidgets('monitoring switch toggles enabled', (tester) async {
      final d = _StubDetail('p1', printer: _voron);
      await tester.pumpWidget(detail(d));
      await tester.pumpAndSettle();
      await tester.ensureVisible(_monitoringToggle());
      await tester.pumpAndSettle();
      await tester.tap(_monitoringToggle());
      await tester.pumpAndSettle();
      expect(d.toggles, [false]);
    });

    testWidgets('a printing printer shows its running job with an activity '
        'bar', (tester) async {
      final printer = _voron.copyWith(
        status: 'printing',
        activeSpoolId: 's9',
        activeSpoolName: 'Galaxy Black',
      );
      await tester.pumpWidget(
        detail(
          _StubDetail('p1', printer: printer),
          reduceMotion: true,
          jobs: const [
            PrintJobOut(
              id: 'j1',
              name: 'benchy.gcode',
              status: 'in_progress',
              printerId: 'p1',
            ),
            PrintJobOut(
              id: 'j2',
              name: 'other-printer.gcode',
              status: 'in_progress',
              printerId: 'p2',
              printerName: 'Prusa',
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      // Hero card and the auto-tracked list both name it; the other
      // printer's job never shows.
      expect(
        find.descendant(
          of: find.byType(PrintingPrinterCard),
          matching: find.text('benchy.gcode'),
        ),
        findsOneWidget,
      );
      expect(find.text('other-printer.gcode'), findsNothing);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      expect(
        find.bySemanticsLabel(_en.printingHomePrintInProgress),
        findsOneWidget,
      );
    });

    testWidgets('a printing printer without a running job falls back to the '
        'loaded spool', (tester) async {
      final printer = _voron.copyWith(
        status: 'printing',
        activeSpoolId: 's9',
        activeSpoolName: 'Galaxy Black',
      );
      await tester.pumpWidget(
        detail(_StubDetail('p1', printer: printer), reduceMotion: true),
      );
      await tester.pumpAndSettle();
      expect(
        find.text(_en.printingPrinterLoadedSpool('Galaxy Black')),
        findsOneWidget,
      );
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    });

    testWidgets('an idle printer shows no running job', (tester) async {
      final printer = _voron.copyWith(activeSpoolId: 's9');
      await tester.pumpWidget(
        detail(
          _StubDetail('p1', printer: printer),
          jobs: const [
            PrintJobOut(
              id: 'j1',
              name: 'stale.gcode',
              status: 'in_progress',
              printerId: 'p1',
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(LinearProgressIndicator), findsNothing);
    });

    testWidgets('auto-tracked jobs section is present', (tester) async {
      await tester.pumpWidget(detail(_StubDetail('p1', printer: _voron)));
      await tester.pumpAndSettle();
      expect(find.text(_en.printingPrinterAutoJobsTitle), findsOneWidget);
      expect(find.text(_en.printingPrinterAutoJobsEmpty), findsOneWidget);
    });

    testWidgets('not found shows the message and a way back', (tester) async {
      await tester.pumpWidget(detail(_StubDetail('p1')));
      await tester.pumpAndSettle();
      expect(find.text(_en.printingPrinterNotFound), findsOneWidget);
      expect(find.text(_en.printingPrinterNotFoundAction), findsOneWidget);
    });

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets('320 px wide at 2x text (${locale.languageCode}): no '
          'overflow', (tester) async {
        tester.view.physicalSize = const Size(640, 1280);
        tester.view.devicePixelRatio = 2;
        addTearDown(tester.view.reset);
        final printer = _voron.copyWith(
          name: 'Voron Trident 350 mit sehr langem Namen für den Test',
          lastError: 'Klipper reports: MCU shutdown, timer too close',
          activeSpoolId: 's9',
          activeSpoolName: 'Polymaker PolyTerra Charcoal Black Matte',
        );
        await tester.pumpWidget(
          detail(
            _StubDetail('p1', printer: printer),
            locale: locale,
            textScale: 2,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        // The bottom of the page is reachable too.
        await tester.drag(
          find.byType(Scrollable).first,
          const Offset(0, -2000),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('catalog', () {
    Widget catalog(_StubCatalog c, {bool enabled = true, Locale? locale}) {
      final settings = PrintingSettingsController(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      settings.state = settings.state.copyWith(
        status: PrintingSettingsStatus.loaded,
        settings: SettingsOut(externalCatalogEnabled: enabled),
      );
      return _app(
        home: const PrintingCatalogScreen(),
        locale: locale,
        overrides: [
          printingCatalogControllerProvider.overrideWith((ref) => c),
          printingSettingsControllerProvider.overrideWith((ref) => settings),
          printingRepositoryProvider.overrideWithValue(_FakeRepo()),
        ],
        extraRoutes: [_marker('/3d-printing/settings', 'settings-route')],
      );
    }

    testWidgets('search typing is forwarded to the controller', (tester) async {
      final c = _StubCatalog.loaded();
      await tester.pumpWidget(catalog(c));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'petg');
      expect(c.queries, ['petg']);
    });

    testWidgets('filter action opens the filter sheet', (tester) async {
      await tester.pumpWidget(catalog(_StubCatalog.loaded()));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(_en.printingCatalogFilterTitle));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingCatalogFilterSheet), findsOneWidget);
    });

    testWidgets('JSON preview action opens the preview sheet', (tester) async {
      await tester.pumpWidget(catalog(_StubCatalog.loaded()));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(_en.printingCatalogJsonPreview));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingCatalogJsonPreviewSheet), findsOneWidget);
    });

    testWidgets('list / grid / table switch', (tester) async {
      await tester.pumpWidget(catalog(_StubCatalog.loaded()));
      await tester.pumpAndSettle();
      expect(find.byType(DataTable), findsNothing);
      await tester.tap(find.byIcon(Icons.table_chart_outlined));
      await tester.pumpAndSettle();
      expect(find.byType(DataTable), findsOneWidget);
      await tester.tap(find.byIcon(Icons.format_list_bulleted));
      await tester.pumpAndSettle();
      expect(find.byType(DataTable), findsNothing);
      expect(find.text('Prusament PETG Jet Black'), findsOneWidget);
    });

    testWidgets('select all, selected count, bulk import, clear selection', (
      tester,
    ) async {
      final c = _StubCatalog.loaded();
      await tester.pumpWidget(catalog(c));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('catalogSelectAll')));
      await tester.pumpAndSettle();
      expect(c.current.selectedCount, 2);
      expect(find.text(_en.printingCatalogSelectedCount(2)), findsOneWidget);
      expect(find.text(_en.printingCatalogBulkImport), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('catalogClearSelection')));
      await tester.pumpAndSettle();
      expect(c.current.selectedCount, 0);
    });

    testWidgets('checkbox on a row selects it', (tester) async {
      final c = _StubCatalog.loaded();
      await tester.pumpWidget(catalog(c));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Checkbox).first);
      await tester.pumpAndSettle();
      expect(c.current.selectedCount, 1);
    });

    testWidgets('pagination previous / next go to the neighbouring page', (
      tester,
    ) async {
      final c = _StubCatalog.loaded(page: 2);
      await tester.pumpWidget(catalog(c));
      await tester.pumpAndSettle();
      expect(find.text(_en.printingCatalogPageIndicator(2, 3)), findsOneWidget);
      await tester.tap(find.byTooltip(_en.printingCatalogPaginationNext));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(_en.printingCatalogPaginationPrev));
      await tester.pumpAndSettle();
      expect(c.pages, [3, 1]);
    });

    testWidgets('tapping an entry opens the import sheet', (tester) async {
      await tester.pumpWidget(catalog(_StubCatalog.loaded()));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Prusament PETG Jet Black'));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingCatalogImportSheet), findsOneWidget);
    });

    testWidgets('active filters show as removable chips', (tester) async {
      final c = _StubCatalog.loaded(material: 'PLA');
      await tester.pumpWidget(catalog(c));
      await tester.pumpAndSettle();
      expect(
        find.text('${_en.printingCatalogFilterMaterial}: PLA'),
        findsOneWidget,
      );
      await tester.tap(find.text('${_en.printingCatalogFilterMaterial}: PLA'));
      await tester.pumpAndSettle();
      expect(c.clearedMaterial, isTrue);
    });

    testWidgets('disabled catalog links to printing settings', (tester) async {
      await tester.pumpWidget(catalog(_StubCatalog.loaded(), enabled: false));
      await tester.pumpAndSettle();
      expect(find.text(_en.printingCatalogDisabledTitle), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('catalogEnableInSettings')));
      await tester.pumpAndSettle();
      expect(find.text('settings-route'), findsOneWidget);
    });

    testWidgets('JSON preview banner offers a way back', (tester) async {
      final c = _StubCatalog.loaded(preview: true);
      await tester.pumpWidget(catalog(c, enabled: false));
      await tester.pumpAndSettle();
      expect(find.text(_en.printingCatalogJsonPreviewBack), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('catalogPreviewBack')));
      await tester.pumpAndSettle();
      expect(c.current.isPreviewActive, isFalse);
    });
  });

  group('narrow layouts (320 px, 2x text)', () {
    void narrow(WidgetTester tester) {
      tester.view.physicalSize = const Size(640, 1280);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
    }

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets('printers list (${locale.languageCode})', (tester) async {
        narrow(tester);
        final c = _StubPrinters([
          _voron.copyWith(
            name: 'Voron Trident 350 mit sehr langem Namen für den Test',
            status: 'printing',
            activeSpoolName: 'Polymaker PolyTerra Charcoal Black Matte',
          ),
          _voron.copyWith(id: 'p2', status: 'disconnected', enabled: false),
        ]);
        await tester.pumpWidget(
          _app(
            home: const PrintingPrintersListScreen(),
            locale: locale,
            textScale: 2,
            overrides: [
              printingPrintersControllerProvider.overrideWith((ref) => c),
            ],
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });

      testWidgets(
        'catalog list, grid, table + selection (${locale.languageCode})',
        (tester) async {
          narrow(tester);
          final c = _StubCatalog.loaded(material: 'PLA');
          c.toggleVisibleSelection();
          final settings = PrintingSettingsController(
            repository: _repo(),
            cancelToken: CancelToken(),
          );
          settings.state = settings.state.copyWith(
            status: PrintingSettingsStatus.loaded,
            settings: const SettingsOut(externalCatalogEnabled: true),
          );
          await tester.pumpWidget(
            _app(
              home: const PrintingCatalogScreen(),
              locale: locale,
              textScale: 2,
              overrides: [
                printingCatalogControllerProvider.overrideWith((ref) => c),
                printingSettingsControllerProvider.overrideWith(
                  (ref) => settings,
                ),
              ],
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          for (final icon in const [
            Icons.grid_view_outlined,
            Icons.table_chart_outlined,
            Icons.format_list_bulleted,
          ]) {
            await tester.tap(find.byIcon(icon));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          }
        },
      );

      testWidgets('materials + manufacturers (${locale.languageCode})', (
        tester,
      ) async {
        narrow(tester);
        await tester.pumpWidget(
          _app(
            home: const PrintingMaterialsScreen(),
            locale: locale,
            textScale: 2,
            overrides: [
              printingFilamentsControllerProvider.overrideWith(
                (ref) => _StubFilaments(const [
                  FilamentOut(
                    id: 'f1',
                    name: 'Polymaker PolyTerra Charcoal Black Matte',
                    material: 'PLA+ Silk',
                    type: 'filament',
                    diameter: 1.75,
                    printTempMin: 190,
                    printTempMax: 220,
                    colors: ['#222222', '#ff0000'],
                    manufacturer: ManufacturerOut(id: 'm1', name: 'Polymaker'),
                    manufacturerId: 'm1',
                  ),
                ]),
              ),
            ],
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.tap(find.byIcon(Icons.grid_view));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('materials', () {
    final seed = [
      const FilamentOut(
        id: 'f1',
        name: 'PolyTerra Charcoal',
        material: 'PLA',
        type: 'filament',
        manufacturer: ManufacturerOut(id: 'm1', name: 'Polymaker'),
        manufacturerId: 'm1',
      ),
      const FilamentOut(
        id: 'f2',
        name: 'Elegoo Standard Grey',
        material: 'Standard',
        type: 'resin',
      ),
    ];

    Widget materials() {
      final c = _StubFilaments(seed);
      return _app(
        home: const PrintingMaterialsScreen(),
        overrides: [
          printingFilamentsControllerProvider.overrideWith((ref) => c),
        ],
        extraRoutes: [
          _marker('/3d-printing/catalog', 'catalog-route'),
          _marker('/3d-printing/manufacturers', 'manufacturers-route'),
        ],
      );
    }

    Future<void> openMenu(WidgetTester tester) async {
      await tester.tap(find.byTooltip(_en.printingMaterialsMoreActions));
      await tester.pumpAndSettle();
    }

    testWidgets('search narrows the list', (tester) async {
      await tester.pumpWidget(materials());
      await tester.pumpAndSettle();
      final searchIcon = find.byTooltip(_en.search);
      if (searchIcon.evaluate().isNotEmpty) {
        await tester.tap(searchIcon);
        await tester.pumpAndSettle();
      }
      await tester.enterText(find.byType(TextField).first, 'elegoo');
      await tester.pumpAndSettle();
      expect(find.text('Elegoo Standard Grey'), findsOneWidget);
      expect(find.text('PolyTerra Charcoal'), findsNothing);
    });

    testWidgets('filter sheet applies a type filter and chips clear it', (
      tester,
    ) async {
      await tester.pumpWidget(materials());
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(_en.printingMaterialsFilterTitle));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingFilamentTypeResin).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.apply));
      await tester.pumpAndSettle();
      expect(find.text('PolyTerra Charcoal'), findsNothing);
      expect(find.text('Elegoo Standard Grey'), findsOneWidget);
      expect(
        find.text(
          '${_en.printingMaterialsFilterType}: ${_en.printingFilamentTypeResin}',
        ),
        findsOneWidget,
      );
    });

    testWidgets('add opens the material form', (tester) async {
      await tester.pumpWidget(materials());
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingAddMaterialFabTooltip));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingFilamentFormDialog), findsOneWidget);
    });

    testWidgets('tapping a material opens it for editing', (tester) async {
      await tester.pumpWidget(materials());
      await tester.pumpAndSettle();
      await tester.tap(find.text('PolyTerra Charcoal'));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingFilamentFormDialog), findsOneWidget);
    });

    testWidgets('row menu edits', (tester) async {
      await tester.pumpWidget(materials());
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.more_vert).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.edit).last);
      await tester.pumpAndSettle();
      expect(find.byType(PrintingFilamentFormDialog), findsOneWidget);
    });

    testWidgets('menu links to the catalog', (tester) async {
      await tester.pumpWidget(materials());
      await tester.pumpAndSettle();
      await openMenu(tester);
      await tester.tap(find.text(_en.printingCatalogBrowseSemantic).last);
      await tester.pumpAndSettle();
      expect(find.text('catalog-route'), findsOneWidget);
    });

    testWidgets('menu links to manufacturers', (tester) async {
      await tester.pumpWidget(materials());
      await tester.pumpAndSettle();
      await openMenu(tester);
      await tester.tap(
        find.text(_en.printingMaterialsManufacturersTooltip).last,
      );
      await tester.pumpAndSettle();
      expect(find.text('manufacturers-route'), findsOneWidget);
    });

    testWidgets('no match offers to clear the filters', (tester) async {
      await tester.pumpWidget(materials());
      await tester.pumpAndSettle();
      final searchIcon = find.byTooltip(_en.search);
      if (searchIcon.evaluate().isNotEmpty) {
        await tester.tap(searchIcon);
        await tester.pumpAndSettle();
      }
      await tester.enterText(find.byType(TextField).first, 'zzzz');
      await tester.pumpAndSettle();
      expect(find.text(_en.printingMaterialsEmptySearchTitle), findsOneWidget);
      await tester.tap(find.text(_en.printingMaterialsFilterClear));
      await tester.pumpAndSettle();
      expect(find.text('PolyTerra Charcoal'), findsOneWidget);
    });

    testWidgets('empty state CTA opens the material form', (tester) async {
      final c = _StubFilaments(const []);
      await tester.pumpWidget(
        _app(
          home: const PrintingMaterialsScreen(),
          overrides: [
            printingFilamentsControllerProvider.overrideWith((ref) => c),
          ],
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingMaterialsEmptyCta));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingFilamentFormDialog), findsOneWidget);
    });
  });

  group('manufacturers', () {
    final seed = [
      const ManufacturerOut(id: 'm1', name: 'Polymaker', comment: 'PLA maker'),
      const ManufacturerOut(id: 'm2', name: 'Prusament'),
    ];

    Widget mfrs(List<ManufacturerOut> s) => _app(
      home: const PrintingManufacturersScreen(),
      overrides: [
        printingManufacturersControllerProvider.overrideWith(
          (ref) => _StubManufacturers(s),
        ),
      ],
    );

    testWidgets('search narrows the list; no match says so', (tester) async {
      await tester.pumpWidget(mfrs(seed));
      await tester.pumpAndSettle();
      final searchIcon = find.byTooltip(_en.search);
      if (searchIcon.evaluate().isNotEmpty) {
        await tester.tap(searchIcon);
        await tester.pumpAndSettle();
      }
      await tester.enterText(find.byType(TextField).first, 'prus');
      await tester.pumpAndSettle();
      expect(find.text('Prusament'), findsOneWidget);
      expect(find.text('Polymaker'), findsNothing);
      await tester.enterText(find.byType(TextField).first, 'zzzz');
      await tester.pumpAndSettle();
      expect(
        find.text(_en.printingManufacturersEmptySearchTitle),
        findsOneWidget,
      );
    });

    testWidgets('add opens the create form', (tester) async {
      await tester.pumpWidget(mfrs(seed));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingManufacturersAddTooltip));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingManufacturerFormDialog), findsOneWidget);
    });

    testWidgets('tap edits, row menu edits and deletes', (tester) async {
      await tester.pumpWidget(mfrs(seed));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Polymaker'));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingManufacturerFormDialog), findsOneWidget);
      await tester.tap(find.text(_en.printingManufacturersDialogDismiss));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.more_vert).first);
      await tester.pumpAndSettle();
      expect(find.text(_en.printingManufacturersEdit), findsOneWidget);
      expect(find.text(_en.printingManufacturersDelete), findsOneWidget);
    });

    testWidgets('list / grid switch keeps every manufacturer', (tester) async {
      await tester.pumpWidget(mfrs(seed));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.grid_view));
      await tester.pumpAndSettle();
      expect(find.text('Polymaker'), findsOneWidget);
      expect(find.text('Prusament'), findsOneWidget);
    });

    testWidgets('empty state CTA opens the create form', (tester) async {
      await tester.pumpWidget(mfrs(const []));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_en.printingManufacturersAddBtn));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingManufacturerFormDialog), findsOneWidget);
    });
  });
}

// ─── Stubs for catalog / materials / manufacturers ───────────────────────────

class _StubCatalog extends PrintingCatalogController {
  _StubCatalog._(PrintingCatalogState seed)
    : super(repository: _repo(), cancelToken: CancelToken()) {
    state = seed;
  }

  factory _StubCatalog.loaded({
    int page = 1,
    String? material,
    bool preview = false,
  }) => _StubCatalog._(
    const PrintingCatalogState.initial().copyWith(
      status: PrintingCatalogStatus.loaded,
      items: _items,
      total: 60,
      totalPages: 3,
      page: page,
      filterMaterial: material,
      isPreviewActive: preview,
      previewItems: preview ? _items : const [],
    ),
  );

  final queries = <String>[];
  final pages = <int>[];
  bool clearedMaterial = false;

  @override
  Future<void> setSearchQuery(String value) async => queries.add(value);

  @override
  Future<void> goToPage(int page) async => pages.add(page);

  @override
  Future<void> setFilters({
    String? filterMaterial,
    bool clearMaterial = false,
    String? filterManufacturer,
    bool clearManufacturer = false,
    double? filterDiameter,
    bool clearDiameter = false,
  }) async {
    if (clearMaterial) clearedMaterial = true;
  }

  @override
  Future<void> refresh() async {}
}

const _items = [
  ExternalFilament(
    id: '1',
    name: 'Polymaker PolyTerra PLA Charcoal Black',
    manufacturer: 'Polymaker International',
    material: 'PLA',
    density: 1.24,
    diameter: 1.75,
    colorHex: '#222222',
  ),
  ExternalFilament(
    id: '2',
    name: 'Prusament PETG Jet Black',
    manufacturer: 'Prusa',
    material: 'PETG',
    density: 1.27,
    diameter: 2.85,
  ),
];

class _StubFilaments extends PrintingFilamentsController {
  _StubFilaments(List<FilamentOut> seed)
    : super(repository: _repo(), cancelToken: CancelToken()) {
    state = state.copyWith(
      status: seed.isEmpty
          ? PrintingFilamentsStatus.empty
          : PrintingFilamentsStatus.loaded,
      filaments: seed,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _StubManufacturers extends PrintingManufacturersController {
  _StubManufacturers(List<ManufacturerOut> seed)
    : super(repository: _repo(), cancelToken: CancelToken()) {
    state = state.copyWith(
      status: seed.isEmpty
          ? PrintingManufacturersStatus.empty
          : PrintingManufacturersStatus.loaded,
      manufacturers: seed,
    );
  }

  @override
  Future<void> load() async {}
}
