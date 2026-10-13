import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_catalog_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_settings_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_catalog_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Repo implements PrintingRepository {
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

PrintingSettingsController _seededSettings(
  PrintingRepository repo, {
  bool externalCatalogEnabled = false,
}) {
  final controller = PrintingSettingsController(
    repository: repo,
    cancelToken: CancelToken(),
  );
  controller.state = controller.state.copyWith(
    status: PrintingSettingsStatus.loaded,
    settings: SettingsOut(externalCatalogEnabled: externalCatalogEnabled),
  );
  return controller;
}

Widget _app(
  PrintingCatalogController controller,
  PrintingSettingsController settings, {
  Locale? locale,
}) => ProviderScope(
  overrides: [
    printingCatalogControllerProvider.overrideWith((ref) => controller),
    printingSettingsControllerProvider.overrideWith((ref) => settings),
  ],
  child: MaterialApp(
    locale: locale,
    theme: ThemeData.light(useMaterial3: false).copyWith(
      splashFactory: NoSplash.splashFactory,
      extensions: [HoomiColors.light],
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const PrintingCatalogScreen(),
  ),
);

Widget _appEnabled(
  PrintingCatalogController controller,
  PrintingRepository repo, {
  Locale? locale,
}) => _app(
  controller,
  _seededSettings(repo, externalCatalogEnabled: true),
  locale: locale,
);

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

PrintingCatalogController _loaded(PrintingRepository repo) {
  final controller = PrintingCatalogController(
    repository: repo,
    cancelToken: CancelToken(),
  );
  controller.state = controller.state.copyWith(
    status: PrintingCatalogStatus.loaded,
    items: _items,
    total: 60,
    totalPages: 3,
  );
  return controller;
}

void main() {
  testWidgets('shows initial empty state and refresh action', (tester) async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingCatalogStatus.empty,
    );
    await tester.pumpWidget(_appEnabled(controller, repo));
    await tester.pumpAndSettle();
    expect(find.text('No catalog entries yet'), findsOneWidget);
    expect(find.text('Refresh catalog'), findsWidgets);
  });

  testWidgets('renders populated catalog row and pagination controls', (
    tester,
  ) async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingCatalogStatus.loaded,
      items: const [
        ExternalFilament(
          id: '1',
          name: 'PLA Pro',
          manufacturer: 'M',
          material: 'PLA',
        ),
      ],
      total: 21,
      totalPages: 2,
    );
    await tester.pumpWidget(_appEnabled(controller, repo));
    await tester.pumpAndSettle();
    expect(find.text('PLA Pro', skipOffstage: false), findsOneWidget);
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });

  testWidgets('shows disabled-state deep link when external catalog is off', (
    tester,
  ) async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingCatalogStatus.loaded,
      items: const [
        ExternalFilament(
          id: '1',
          name: 'PLA Pro',
          manufacturer: 'M',
          material: 'PLA',
        ),
      ],
    );
    await tester.pumpWidget(_app(controller, _seededSettings(repo)));
    await tester.pumpAndSettle();
    expect(find.text('External catalog disabled'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('catalogEnableInSettings')),
      findsOneWidget,
    );
  });

  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets('phone width + 2x text with selection and pagination: '
        'no overflow ($locale)', (tester) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = 2.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final repo = _Repo();
      final controller = _loaded(repo);
      controller.state = controller.state.copyWith(
        selected: {for (final i in _items) i.id: i},
      );
      await tester.pumpWidget(_appEnabled(controller, repo, locale: locale));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // List view too.
      await tester.tap(find.byIcon(Icons.format_list_bulleted));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('select-all label next to the view toggle does not overflow in '
      'German at phone width', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repo = _Repo();
    await tester.pumpWidget(
      _appEnabled(_loaded(repo), repo, locale: const Locale('de')),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('catalogSelectAll')), findsOneWidget);
  });

  testWidgets('filters with no results offer "clear filters", not refresh', (
    tester,
  ) async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingCatalogStatus.empty,
      filterMaterial: 'PETG',
    );
    await tester.pumpWidget(_appEnabled(controller, repo));
    await tester.pumpAndSettle();

    expect(find.text('No matches'), findsOneWidget);
    expect(
      find.text('No catalog entries match the active filters.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Clear Filters'));
    await tester.pumpAndSettle();
    expect(controller.state.filterMaterial, isNull);
  });

  testWidgets('table view: localized headers and row tap opens the import '
      'sheet', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repo = _Repo();
    final controller = _loaded(repo);
    await tester.pumpWidget(_appEnabled(controller, repo));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.table_chart_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Manufacturer'), findsOneWidget);
    expect(find.text('Density (g/cm3)'), findsOneWidget);
    expect(find.text('Diameter (mm)'), findsOneWidget);
    // Locale-formatted values, units live in the header.
    expect(find.text('2.85'), findsOneWidget);

    await tester.tap(find.text('Prusa'));
    await tester.pumpAndSettle();
    expect(find.text('Import filament'), findsWidgets);
    // Row tap no longer toggles selection.
    expect(controller.state.selectedCount, 0);
  });
}
