import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/printing/data/printing_dashboard_config_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_extra_field_defs_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_kanban_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_label_presets_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_settings_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_label_presets_screen.dart';
import 'package:hoomi_app/features/printing/ui/printing_locations_screen.dart';
import 'package:hoomi_app/features/printing/ui/printing_settings_screen.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_extra_field_def_form_dialog.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_filter_sheet.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_label_preset_form_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/screen_matrix.dart';

// ─── Fakes ────────────────────────────────────────────────────────────────────

class _Repo implements PrintingRepository {
  SettingsUpdate? savedSettings;
  DashboardConfigUpdate? savedDashboard;
  final fetchedEntities = <String?>[];
  final deletedDefs = <String>[];
  final deletedPresets = <String>[];
  int exports = 0;

  @override
  Future<SettingsOut> updateSettings(
    SettingsUpdate request, {
    CancelToken? cancelToken,
  }) async {
    savedSettings = request;
    return SettingsOut(
      lowStockThreshold: request.lowStockThreshold ?? 0.10,
      analyticsWindowMonths: request.analyticsWindowMonths ?? 3,
      historyRetentionMonths: request.historyRetentionMonths ?? 12,
      autoArchiveEmpty: request.autoArchiveEmpty ?? true,
      externalCatalogEnabled: request.externalCatalogEnabled ?? false,
    );
  }

  @override
  Future<DashboardConfigOut> updateDashboardConfig(
    DashboardConfigUpdate request, {
    CancelToken? cancelToken,
  }) async {
    savedDashboard = request;
    return DashboardConfigOut(widgets: request.widgets);
  }

  @override
  Future<List<ExtraFieldDefOut>> fetchExtraFieldDefs({
    String? entity,
    CancelToken? cancelToken,
  }) async {
    fetchedEntities.add(entity);
    return [_def];
  }

  @override
  Future<void> deleteExtraFieldDef(
    String id, {
    CancelToken? cancelToken,
  }) async {
    deletedDefs.add(id);
  }

  @override
  Future<BackupExportResponse> exportBackup({CancelToken? cancelToken}) async {
    exports++;
    throw StateError('not used');
  }

  @override
  Future<List<LabelPreset>> fetchLabelPresets({
    int page = 1,
    int limit = 50,
    CancelToken? cancelToken,
  }) async => [_preset];

  @override
  Future<void> deleteLabelPreset(String id, {CancelToken? cancelToken}) async {
    deletedPresets.add(id);
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _def = ExtraFieldDefOut(
  id: 'd1',
  entityType: 'spool',
  name: 'Drawer',
  fieldType: 'select',
  choices: const ['a', 'b'],
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

final _preset = LabelPreset(
  id: 'p1',
  name: 'Drawer labels',
  paperSize: PaperSize.custom,
  widthMm: 70,
  heightMm: 50,
  createdAt: DateTime.utc(2026, 7, 18),
  updatedAt: DateTime.utc(2026, 7, 18),
);

PrintingSettingsController _settings(_Repo repo, [SettingsOut? s]) {
  final c = PrintingSettingsController(
    repository: repo,
    cancelToken: CancelToken(),
  );
  c.state = c.state.copyWith(
    status: PrintingSettingsStatus.loaded,
    settings: s ?? const SettingsOut(),
  );
  return c;
}

List<Override> _settingsOverrides(_Repo repo, [SettingsOut? s]) => [
  printingRepositoryProvider.overrideWithValue(repo),
  printingSettingsControllerProvider.overrideWith((ref) => _settings(repo, s)),
  printingDashboardConfigControllerProvider.overrideWith((ref) {
    final c = PrintingDashboardConfigController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    c.state = c.state.copyWith(
      status: PrintingDashboardConfigStatus.loaded,
      widgets: const [
        WidgetConfig(id: 'stat_cards', visible: true, order: 0),
        WidgetConfig(id: 'spend_chart', visible: true, order: 1),
      ],
    );
    return c;
  }),
  printingExtraFieldDefsControllerProvider.overrideWith((ref) {
    final c = PrintingExtraFieldDefsController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    c.state = c.state.copyWith(
      status: PrintingExtraFieldDefsStatus.loaded,
      defs: [_def],
    );
    return c;
  }),
];

Future<GoRouter> _pumpSettings(
  WidgetTester tester,
  _Repo repo, {
  double width = 390,
  double height = 1400,
  MatrixLocale locale = kMatrixLocaleEn,
  SettingsOut? settings,
}) => pumpScreenAt(
  tester,
  screenBuilder: () => const PrintingSettingsScreen(),
  overrides: _settingsOverrides(repo, settings),
  width: width,
  height: height,
  locale: locale,
);

/// Location of the page on top, including imperatively pushed ones.
String _topPath(GoRouter router) {
  final match = router.routerDelegate.currentConfiguration.last;
  return match is ImperativeRouteMatch
      ? match.matches.uri.path
      : match.matchedLocation;
}

AppLocalizations _l10n(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(PrintingSettingsScreen)))!;

Future<void> _openTab(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

// ─── Locations fakes ──────────────────────────────────────────────────────────

class _MockLocationsRepo extends Mock implements LocationsRepository {}

class _MockItemsRepo extends Mock implements ItemsRepository {}

class _MockDio extends Mock implements Dio {}

class _MockPrefs extends Mock implements SharedPreferences {}

class _FakeKanban extends PrintingKanbanController {
  _FakeKanban(PrintingKanbanState initial)
    : super(
        locationsRepository: _MockLocationsRepo(),
        itemsRepository: _MockItemsRepo(),
        printingRepository: PrintingRepository(_MockDio()),
        prefs: _MockPrefs(),
      ) {
    state = initial;
  }

  int refreshes = 0;
  String? viewMode;
  (String, String, String)? moved;
  (String, String?, String?)? customized;

  @override
  Future<void> refresh() async => refreshes++;

  @override
  Future<void> setViewMode(String mode) async {
    viewMode = mode;
  }

  @override
  Future<bool> moveItem(
    String itemId,
    String sourceLocationId,
    String targetLocationId,
  ) async {
    moved = (itemId, sourceLocationId, targetLocationId);
    return true;
  }

  @override
  Future<void> setLocationCustomizations(
    String locationId,
    String? colorHex,
    String? iconName,
  ) async {
    customized = (locationId, colorHex, iconName);
  }
}

SpoolOut _spool(String id, String name, double percent) => SpoolOut(
  id: id,
  weightTotal: 1000,
  weightUsed: 1000 - percent * 10,
  weightRemaining: percent * 10,
  percentRemaining: percent,
  price: 25,
  notes: '',
  visibility: 'home',
  archived: false,
  filament: FilamentOut(
    id: 'f-$id',
    name: name,
    material: 'PLA',
    type: 'filament',
    colors: const ['#000000'],
  ),
);

PrintingKanbanState _kanbanState({String mode = 'kanban'}) =>
    PrintingKanbanState(
      status: PrintingKanbanStatus.loaded,
      columns: [
        PrintingLocationColumn(
          location: const LocationTreeNode(id: 'loc-1', name: 'Rack'),
          spools: [_spool('s1', 'PLA Black', 80), _spool('s2', 'PETG Red', 5)],
        ),
        PrintingLocationColumn(
          location: const LocationTreeNode(id: 'loc-2', name: 'Shelf'),
          spools: const [],
        ),
      ],
      viewMode: mode,
    );

Future<(GoRouter, _FakeKanban)> _pumpLocations(
  WidgetTester tester, {
  String mode = 'kanban',
  double width = 390,
  double height = 900,
  MatrixLocale locale = kMatrixLocaleEn,
}) async {
  final kanban = _FakeKanban(_kanbanState(mode: mode));
  final router = await pumpScreenAt(
    tester,
    screenBuilder: () => const PrintingLocationsScreen(),
    overrides: [printingKanbanControllerProvider.overrideWith((ref) => kanban)],
    width: width,
    height: height,
    locale: locale,
  );
  return (router, kanban);
}

// ─── Tests ────────────────────────────────────────────────────────────────────

void main() {
  group('printing settings — keep-list', () {
    testWidgets('tabs: all four open their content', (tester) async {
      await _pumpSettings(tester, _Repo());
      final l10n = _l10n(tester);

      expect(find.byType(HToggle), findsNWidgets(2)); // General
      await _openTab(tester, l10n.printingSettingsSheetDashboardEntry);
      expect(find.text(l10n.printingSettingsDashboardHint), findsOne);
      await _openTab(tester, l10n.printingSettingsExtraFieldsLabel);
      expect(find.text('Drawer'), findsOne);
      await _openTab(tester, l10n.printingBackupSettingsSheetEntry);
      expect(find.text(l10n.printingBackupExportButton), findsOne);
      expect(find.text(l10n.printingBackupImportButton), findsOne);
      await _openTab(tester, l10n.printingSettingsSheetSettingsEntry);
      expect(find.byType(HToggle), findsNWidgets(2));
    });

    testWidgets('low-stock slider marks unsaved, Save sends the threshold', (
      tester,
    ) async {
      final repo = _Repo();
      await _pumpSettings(tester, repo);
      final l10n = _l10n(tester);
      expect(find.text(l10n.printingSettingsUnsavedBanner), findsNothing);

      final slider = tester.widget<Slider>(find.byType(Slider));
      slider.onChanged!(35);
      await tester.pumpAndSettle();
      expect(find.text(l10n.printingSettingsUnsavedBanner), findsOne);

      await tester.tap(find.text(l10n.printingSettingsSave));
      await tester.pumpAndSettle();
      expect(repo.savedSettings?.lowStockThreshold, 0.35);
    });

    testWidgets('Discard restores the saved values and hides the banner', (
      tester,
    ) async {
      await _pumpSettings(tester, _Repo());
      final l10n = _l10n(tester);
      await tester.tap(find.byType(HToggle).first);
      await tester.pumpAndSettle();
      expect(find.text(l10n.printingSettingsUnsavedBanner), findsOne);
      await tester.tap(find.text(l10n.printingSettingsUnsavedDiscard));
      await tester.pumpAndSettle();
      expect(find.text(l10n.printingSettingsUnsavedBanner), findsNothing);
      expect(tester.widget<HToggle>(find.byType(HToggle).first).value, isTrue);
    });

    testWidgets('auto-archive toggle is saved', (tester) async {
      final repo = _Repo();
      await _pumpSettings(tester, repo);
      await tester.tap(find.byType(HToggle).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(_l10n(tester).printingSettingsSave));
      await tester.pumpAndSettle();
      expect(repo.savedSettings?.autoArchiveEmpty, isFalse);
    });

    testWidgets('months fields validate 1–120 before saving', (tester) async {
      final repo = _Repo();
      await _pumpSettings(tester, repo);
      final l10n = _l10n(tester);
      final fields = find.byType(TextFormField);
      expect(fields, findsNWidgets(2));
      await tester.ensureVisible(fields.first);
      await tester.enterText(fields.first, '0');
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.printingSettingsSave));
      await tester.pumpAndSettle();
      expect(find.text(l10n.printingSettingsMonthsRange), findsOne);
      expect(repo.savedSettings, isNull);

      await tester.enterText(fields.first, '6');
      await tester.enterText(fields.last, '24');
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.printingSettingsSave));
      await tester.pumpAndSettle();
      expect(repo.savedSettings?.analyticsWindowMonths, 6);
      expect(repo.savedSettings?.historyRetentionMonths, 24);
    });

    testWidgets(
      'external catalog toggle asks for opt-in; Cancel keeps it off',
      (tester) async {
        final repo = _Repo();
        await _pumpSettings(tester, repo);
        final l10n = _l10n(tester);
        await tester.tap(find.byType(HToggle).last);
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.printingSettingsSave));
        await tester.pumpAndSettle();
        expect(find.text(l10n.printingCatalogOptInTitle), findsOne);
        await tester.tap(find.text(l10n.printingCatalogOptInCancel));
        await tester.pumpAndSettle();
        expect(repo.savedSettings, isNull);
        expect(
          tester.widget<HToggle>(find.byType(HToggle).last).value,
          isFalse,
        );
      },
    );

    testWidgets('quick link opens the label presets', (tester) async {
      final router = await _pumpSettings(tester, _Repo());
      final l10n = _l10n(tester);
      await tester.ensureVisible(
        find.text(l10n.printingLabelPresetsSettingsLink),
      );
      await tester.tap(find.text(l10n.printingLabelPresetsSettingsLink));
      await tester.pumpAndSettle();
      expect(_topPath(router), '/3d-printing/label-presets');
    });

    testWidgets('dashboard widgets: toggle saves, drag handles present', (
      tester,
    ) async {
      final repo = _Repo();
      await _pumpSettings(tester, repo);
      await _openTab(tester, _l10n(tester).printingSettingsSheetDashboardEntry);
      expect(find.byType(ReorderableDragStartListener), findsNWidgets(2));
      await tester.tap(find.byType(HToggle).first);
      await tester.pumpAndSettle();
      final saved = repo.savedDashboard!.widgets;
      expect(saved.first.id, 'stat_cards');
      expect(saved.first.visible, isFalse);
    });

    testWidgets('custom fields: entity chips, add, edit, delete', (
      tester,
    ) async {
      final repo = _Repo();
      await _pumpSettings(tester, repo);
      final l10n = _l10n(tester);
      await _openTab(tester, l10n.printingSettingsExtraFieldsLabel);

      // Entity chip reloads the definitions for that entity.
      await tester.tap(find.text(l10n.printingExtraFieldsEntityFilament));
      await tester.pumpAndSettle();
      expect(repo.fetchedEntities, contains('filament'));

      // Add field opens the form dialog.
      await tester.tap(find.text(l10n.printingExtraFieldsAddAction));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingExtraFieldDefFormDialog), findsOne);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();

      // Row tap edits.
      await tester.tap(find.text('Drawer'));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingExtraFieldDefFormDialog), findsOne);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();

      // Row menu → Delete → confirm.
      await tester.tap(find.byWidgetPredicate((w) => w is PopupMenuButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.printingExtraFieldsDeleteAction).last);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOne);
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text(l10n.printingExtraFieldsDeleteAction),
        ),
      );
      await tester.pumpAndSettle();
      expect(repo.deletedDefs, ['d1']);
    });

    testWidgets('backup: export and import actions are enabled', (
      tester,
    ) async {
      await _pumpSettings(tester, _Repo());
      final l10n = _l10n(tester);
      await _openTab(tester, l10n.printingBackupSettingsSheetEntry);
      for (final label in [
        l10n.printingBackupExportButton,
        l10n.printingBackupImportButton,
      ]) {
        final button = tester.widget<HButton>(
          find.widgetWithText(HButton, label),
        );
        expect(button.onPressed, isNotNull, reason: label);
      }
    });

    testWidgets('leaving with unsaved changes asks to discard', (tester) async {
      await _pumpSettings(tester, _Repo());
      final l10n = _l10n(tester);
      await tester.tap(find.byType(HToggle).first);
      await tester.pumpAndSettle();
      // Root of the test router: nothing to pop, so Back is the menu slot.
      final popScope = tester.widget<PopScope<Object?>>(
        find.byWidgetPredicate((w) => w is PopScope).first,
      );
      expect(popScope.canPop, isFalse);
      // The blocked pop (what system/shell Back triggers) asks to discard.
      expect(find.text(l10n.printingSettingsDiscardTitle), findsNothing);
      popScope.onPopInvokedWithResult!(false, null);
      await tester.pumpAndSettle();
      expect(find.text(l10n.printingSettingsDiscardTitle), findsOneWidget);
    });
  });

  group('printing settings — layout', () {
    for (final locale in const [
      MatrixLocale(Locale('de'), 2.0),
      kMatrixLocaleArScaled,
    ]) {
      testWidgets('all tabs fit 320x640 at 2x text ($locale)', (tester) async {
        await _pumpSettings(
          tester,
          _Repo(),
          width: 320,
          height: 640,
          locale: locale,
        );
        expect(tester.takeException(), isNull);
        final l10n = _l10n(tester);
        for (final label in [
          l10n.printingSettingsSheetDashboardEntry,
          l10n.printingSettingsExtraFieldsLabel,
          l10n.printingBackupSettingsSheetEntry,
          l10n.printingSettingsSheetSettingsEntry,
        ]) {
          await _openTab(tester, label);
          expect(tester.takeException(), isNull, reason: label);
        }
        // Unsaved banner (wraps its buttons) at 2x as well.
        await tester.tap(find.byType(HToggle).first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('label presets — keep-list', () {
    List<Override> overrides(_Repo repo) => [
      printingRepositoryProvider.overrideWithValue(repo),
      printingLabelPresetsControllerProvider.overrideWith(
        (_) => PrintingLabelPresetsController(repo),
      ),
    ];

    testWidgets('lists presets, FAB creates, row edits, menu deletes', (
      tester,
    ) async {
      final repo = _Repo();
      await pumpScreenAt(
        tester,
        screenBuilder: () => const PrintingLabelPresetsScreen(),
        overrides: overrides(repo),
      );
      expect(find.text('Drawer labels'), findsOne);
      expect(find.byType(HFab), findsOne);

      await tester.tap(find.byKey(const ValueKey('labelPresetFab')));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingLabelPresetFormDialog), findsOne);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Drawer labels'));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingLabelPresetFormDialog), findsOne);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(find.byWidgetPredicate((w) => w is PopupMenuButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete preset').last);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOne);
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Delete preset'),
        ),
      );
      await tester.pumpAndSettle();
      expect(repo.deletedPresets, ['p1']);
    });

    testWidgets('fits 320x640 at 2x text in Arabic', (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const PrintingLabelPresetsScreen(),
        overrides: overrides(_Repo()),
        width: 320,
        height: 640,
        locale: kMatrixLocaleArScaled,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('locations — keep-list', () {
    testWidgets('search narrows locations and items; clear restores', (
      tester,
    ) async {
      await _pumpLocations(tester);
      expect(find.text('PLA Black'), findsOne);
      await tester.enterText(find.byType(TextField), 'petg');
      await tester.pumpAndSettle();
      expect(find.text('PLA Black'), findsNothing);
      expect(find.text('PETG Red'), findsOne);
      await tester.tap(
        find.byTooltip(
          AppLocalizations.of(
            tester.element(find.byType(PrintingLocationsScreen)),
          )!.printingLocationsClearSearch,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('PLA Black'), findsOne);
    });

    testWidgets('filter button opens the filter sheet', (tester) async {
      await _pumpLocations(tester);
      final l10n = AppLocalizations.of(
        tester.element(find.byType(PrintingLocationsScreen)),
      )!;
      await tester.tap(find.byTooltip(l10n.printingKanbanFilter));
      await tester.pumpAndSettle();
      expect(find.byType(PrintingFilterSheet), findsOne);
    });

    testWidgets('view toggle switches list / kanban, refresh reloads', (
      tester,
    ) async {
      final (_, kanban) = await _pumpLocations(tester);
      final l10n = AppLocalizations.of(
        tester.element(find.byType(PrintingLocationsScreen)),
      )!;
      // The controller loads once on construction.
      final loadsBefore = kanban.refreshes;
      await tester.tap(find.bySemanticsLabel(l10n.printingViewList));
      await tester.pumpAndSettle();
      expect(kanban.viewMode, 'list');
      await tester.tap(find.bySemanticsLabel(l10n.printingViewKanban));
      await tester.pumpAndSettle();
      expect(kanban.viewMode, 'kanban');
      await tester.tap(find.byTooltip(l10n.printingLocationsRefresh));
      await tester.pumpAndSettle();
      expect(kanban.refreshes, loadsBefore + 1);
    });

    testWidgets('card opens the spool detail', (tester) async {
      final (router, _) = await _pumpLocations(tester);
      await tester.tap(find.text('PLA Black'));
      await tester.pumpAndSettle();
      expect(_topPath(router), '/3d-printing/s1');
    });

    testWidgets('move menu moves a spool to another location', (tester) async {
      final (_, kanban) = await _pumpLocations(tester);
      final l10n = AppLocalizations.of(
        tester.element(find.byType(PrintingLocationsScreen)),
      )!;
      await tester.tap(find.byTooltip(l10n.printingItemMove).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.printingItemMoveTo('Shelf')));
      await tester.pumpAndSettle();
      expect(kanban.moved, ('s1', 'loc-1', 'loc-2'));
    });

    testWidgets('customize dialog saves colour and icon, can reset', (
      tester,
    ) async {
      final (_, kanban) = await _pumpLocations(tester);
      final l10n = AppLocalizations.of(
        tester.element(find.byType(PrintingLocationsScreen)),
      )!;
      await tester.tap(
        find.byTooltip(l10n.printingLocationEditTooltip('Rack')),
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.printingEditLocation), findsOne);
      await tester.tap(find.byTooltip(l10n.printingLocationColorOption(1)));
      await tester.tap(find.byTooltip(l10n.printingLocationIconOption(2)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.save));
      await tester.pumpAndSettle();
      expect(kanban.customized, ('loc-1', 'red', 'inventory'));

      await tester.tap(
        find.byTooltip(l10n.printingLocationEditTooltip('Rack')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.printingLocationResetCustomization));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.save));
      await tester.pumpAndSettle();
      expect(kanban.customized, ('loc-1', null, null));
    });

    testWidgets('list view shows reorder handles for each location', (
      tester,
    ) async {
      await _pumpLocations(tester, mode: 'list');
      expect(find.byType(ReorderableDragStartListener), findsNWidgets(2));
      expect(find.text('Rack'), findsOne);
      expect(find.text('Shelf'), findsOne);
    });

    for (final mode in const ['kanban', 'list']) {
      testWidgets('$mode view fits 320x640 at 2x text in German', (
        tester,
      ) async {
        await _pumpLocations(
          tester,
          mode: mode,
          width: 320,
          height: 640,
          locale: const MatrixLocale(Locale('de'), 2.0),
        );
        expect(tester.takeException(), isNull);
      });
    }
  });
}
