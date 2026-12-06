import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/exceptions.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_import_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Repo implements PrintingRepository {
  Object? error;
  ExternalFilamentImportRequest? lastRequest;
  String? lastId;
  String? lastSourceId;
  List<ManufacturerOut> manufacturers = const [];
  int fetchManufacturersCount = 0;
  @override
  Future<FilamentOut> importCatalogEntry(
    String id,
    ExternalFilamentImportRequest request, {
    String? sourceId,
    CancelToken? cancelToken,
  }) async {
    lastId = id;
    lastRequest = request;
    lastSourceId = sourceId;
    if (error != null) throw error!;
    return FilamentOut(
      id: 'new',
      name: request.name ?? 'Imported',
      material: request.material ?? 'PLA',
    );
  }

  @override
  Future<List<ManufacturerOut>> fetchManufacturers({
    CancelToken? cancelToken,
  }) async {
    fetchManufacturersCount++;
    return manufacturers;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ExternalFilament _item() => const ExternalFilament(
  id: 'ext-1',
  name: 'PLA Pro',
  manufacturer: 'Maker',
  material: 'PLA',
  density: 1.24,
  diameter: 1.75,
  colorHex: '#ff0000',
);

Widget _app(_Repo repo) => ProviderScope(
  overrides: [printingRepositoryProvider.overrideWithValue(repo)],
  child: MaterialApp(
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: PrintingCatalogImportSheet(item: _item())),
  ),
);

void main() {
  testWidgets('renders catalog preview values', (tester) async {
    await tester.pumpWidget(_app(_Repo()));
    // Pre-fill duplicates the preview values into editable TextFields, so
    // the count is now "at least one" instead of "exactly one".
    expect(find.text('Maker'), findsAtLeastNWidgets(1));
    expect(find.text('PLA'), findsAtLeastNWidgets(1));
    expect(find.text('1.24'), findsAtLeastNWidgets(1));
    expect(find.text('1.75'), findsAtLeastNWidgets(1));
  });

  testWidgets('shows duplicate validation banner and keeps sheet open', (
    tester,
  ) async {
    final repo = _Repo()
      ..error = const ValidationException(
        message: 'external id already exists',
      );
    await tester.pumpWidget(_app(repo));
    await tester.ensureVisible(find.text('Import filament').last);
    await tester.tap(find.text('Import filament').last);
    await tester.pump();
    expect(
      find.text('This catalog entry is already linked to a filament'),
      findsOneWidget,
    );
    expect(
      find.text('Open the existing material or choose another catalog entry.'),
      findsOneWidget,
    );
  });

  testWidgets('pre-fills text fields with catalog values', (tester) async {
    await tester.pumpWidget(_app(_Repo()));
    expect(find.widgetWithText(TextField, 'PLA Pro'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'PLA'), findsOneWidget);
    expect(find.widgetWithText(TextField, '1.24'), findsOneWidget);
    expect(find.widgetWithText(TextField, '1.75'), findsOneWidget);
  });

  testWidgets('submit sends explicit catalog values, not empty overrides', (
    tester,
  ) async {
    final repo = _Repo();
    await tester.pumpWidget(_app(repo));
    await tester.ensureVisible(find.text('Import filament').last);
    await tester.tap(find.text('Import filament').last);
    await tester.pump();
    expect(repo.lastId, 'ext-1');
    final req = repo.lastRequest!;
    expect(req.name, 'PLA Pro');
    expect(req.material, 'PLA');
    expect(req.density, 1.24);
    expect(req.diameter, 1.75);
    expect(req.colors, isEmpty);
  });

  testWidgets('submit sends externalId (SKU) to the import endpoint, not the '
      'catalog row id (UUID)', (tester) async {
    final item = const ExternalFilament(
      id: '9b2f7b8b-e5b9-4632-9219-35236b248cb7', // catalog DB UUID
      externalId: '3dxtech_asa_3dxmaxblack_1000_175_p', // SpoolmanDB SKU
      name: '3DXMAX Black',
      manufacturer: '3DXTECH',
      material: 'ASA',
      diameter: 1.75,
    );
    final repo = _Repo();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [printingRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: PrintingCatalogImportSheet(item: item)),
        ),
      ),
    );
    await tester.ensureVisible(find.text('Import filament').last);
    await tester.tap(find.text('Import filament').last);
    await tester.pump();
    expect(repo.lastId, '3dxtech_asa_3dxmaxblack_1000_175_p');
  });

  testWidgets('shows conflict view on 409 with existing, Open existing pops '
      'with the existing filament', (tester) async {
    tester.view.physicalSize = const Size(1080, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final existing = FilamentOut(
      id: 'ebab0d55-ddbe-444e-b518-22814f976666',
      name: '3DXMAX Black',
      material: 'ASA',
      diameter: 2.85,
      netWeight: 4000,
      spoolWeight: 1000,
    );
    final repo = _Repo()
      ..error = FilamentNameConflictException(
        message: 'printing: filament name already exists in group',
        externalId: '3dxtech_asa_3dxmaxblack_1000_175_p',
        candidate: const CatalogCandidate(
          externalId: '3dxtech_asa_3dxmaxblack_1000_175_p',
          manufacturerExternalId:
              'spoolmandb-mfr-06c7320634c4d6876a5430a1454706d7',
          manufacturerName: '3DXTECH',
          name: '3DXMAX Black',
          material: 'ASA',
          density: 1.07,
          diameter: 1.75,
          colorName: '3DXMAX Black',
          colors: ['#000000'],
          netWeight: 1000,
          spoolWeight: 340,
        ),
        existing: existing,
      );
    await tester.pumpWidget(_app(repo));
    await tester.ensureVisible(find.text('Import filament').last);
    await tester.tap(find.text('Import filament').last);
    await tester.pump();

    expect(
      find.text('3DXMAX Black already exists in this group'),
      findsOneWidget,
    );
    // Diff rows appear (label appears twice — once in preview, once in diff).
    expect(find.text('Diameter (mm)'), findsAtLeastNWidgets(1));
    expect(find.textContaining('1.75'), findsWidgets);
    expect(find.textContaining('2.85'), findsWidgets);

    await tester.ensureVisible(find.text('Open existing'));
    await tester.tap(find.text('Open existing'));
    await tester.pumpAndSettle();
    // Sheet popped; verify it is gone and no exception was thrown.
    expect(find.text('Open existing'), findsNothing);
  });

  testWidgets(
    'Import as new disambiguates name by differing diameter and clears '
    'the conflict so the user can resubmit',
    (tester) async {
      tester.view.physicalSize = const Size(1080, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final repo = _Repo()
        ..error = FilamentNameConflictException(
          message: 'printing: filament name already exists in group',
          externalId: 'ext-1',
          candidate: const CatalogCandidate(
            externalId: 'ext-1',
            manufacturerExternalId: 'mfr',
            manufacturerName: 'Maker',
            name: 'PLA Pro',
            material: 'PLA',
            density: 1.24,
            diameter: 1.75,
            colorName: 'Red',
            colors: ['#ff0000'],
          ),
          existing: FilamentOut(
            id: 'existing-1',
            name: 'PLA Pro',
            material: 'PLA',
            diameter: 2.85,
          ),
        );
      await tester.pumpWidget(_app(repo));
      await tester.ensureVisible(find.text('Import filament').last);
      await tester.tap(find.text('Import filament').last);
      await tester.pump();
      repo.error = null;

      expect(find.text('Open existing'), findsOneWidget);
      await tester.ensureVisible(find.text('Import as new'));
      await tester.tap(find.text('Import as new'));
      await tester.pump();

      // Conflict cleared, name field pre-filled with disambiguator.
      expect(find.text('Open existing'), findsNothing);
      expect(
        find.widgetWithText(TextField, 'PLA Pro (1.75mm)'),
        findsOneWidget,
      );
    },
  );

  testWidgets('successful import refreshes the manufacturers controller BEFORE '
      'popping the sheet, so the caller can open the edit dialog with an '
      'up-to-date manufacturer dropdown (regression)', (tester) async {
    final repo = _Repo();
    await tester.pumpWidget(_app(repo));
    final callsBefore = repo.fetchManufacturersCount;
    await tester.ensureVisible(find.text('Import filament').last);
    await tester.tap(find.text('Import filament').last);
    await tester.pumpAndSettle();

    // Refresh must have run *after* the import — the upstream
    // PrintingManufacturersController routes `refresh()` through
    // `PrintingRepository.fetchManufacturers`. Without the fix, this delta
    // stays 0 and the next screen opens with a stale manufacturer list.
    expect(repo.fetchManufacturersCount, greaterThan(callsBefore));
    // Sheet popped with the freshly imported filament.
    expect(repo.lastId, 'ext-1');
    expect(repo.lastRequest!.name, 'PLA Pro');
  });

  testWidgets('density override accepts decimal comma, junk blocks submit', (
    tester,
  ) async {
    final repo = _Repo();
    await tester.pumpWidget(_app(repo));

    await tester.enterText(find.widgetWithText(TextField, '1.24'), 'abc');
    await tester.ensureVisible(find.text('Import filament').last);
    await tester.tap(find.text('Import filament').last);
    await tester.pump();
    expect(repo.lastRequest, isNull);
    expect(find.text('Enter a valid number'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'abc'), '1,3');
    await tester.tap(find.text('Import filament').last);
    await tester.pumpAndSettle();
    expect(repo.lastRequest?.density, 1.3);
  });

  testWidgets('generic failure is not reported as "already linked"', (
    tester,
  ) async {
    final repo = _Repo()..error = const ServerException(message: 'boom');
    await tester.pumpWidget(_app(repo));
    await tester.ensureVisible(find.text('Import filament').last);
    await tester.tap(find.text('Import filament').last);
    await tester.pump();

    expect(
      find.text("Couldn't import this filament. Try again."),
      findsOneWidget,
    );
    expect(
      find.text('This catalog entry is already linked to a filament'),
      findsNothing,
    );
  });
}
