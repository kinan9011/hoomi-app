import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/printing/data/printing_kanban_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_locations_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockLocationsRepo extends Mock implements LocationsRepository {}

class _MockItemsRepo extends Mock implements ItemsRepository {}

class _MockDio extends Mock implements Dio {}

class _MockPrefs extends Mock implements SharedPreferences {}

class _FakeKanbanController extends PrintingKanbanController {
  _FakeKanbanController(PrintingKanbanState initialState)
    : super(
        locationsRepository: _MockLocationsRepo(),
        itemsRepository: _MockItemsRepo(),
        printingRepository: PrintingRepository(_MockDio()),
        prefs: _MockPrefs(),
      ) {
    state = initialState;
  }

  @override
  Future<void> refresh() async {}
}

void main() {
  testWidgets('tapping an item card navigates to Routes.printingSpoolDetail_', (
    tester,
  ) async {
    final spool = SpoolOut(
      id: 'spool-123',
      weightTotal: 1000,
      weightUsed: 200,
      weightRemaining: 800,
      percentRemaining: 80,
      price: 25,
      notes: '',
      visibility: 'home',
      archived: false,
      filament: const FilamentOut(
        id: 'fil-1',
        name: 'PLA Black',
        material: 'PLA',
        type: 'filament',
        colors: ['#000000'],
      ),
    );

    const locationNode = LocationTreeNode(id: 'loc-1', name: 'Storage Rack');

    final kanbanState = PrintingKanbanState(
      status: PrintingKanbanStatus.loaded,
      columns: [
        PrintingLocationColumn(location: locationNode, spools: [spool]),
      ],
      viewMode: 'kanban',
    );

    String? pushedPath;

    final router = GoRouter(
      initialLocation: '/locations',
      routes: [
        GoRoute(
          path: '/locations',
          builder: (context, state) => const PrintingLocationsScreen(),
        ),
        GoRoute(
          path: Routes.printingSpoolDetail.path,
          builder: (context, state) {
            pushedPath = state.uri.toString();
            return Scaffold(
              body: Text('Spool Detail ${state.pathParameters['id']}'),
            );
          },
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          printingKanbanControllerProvider.overrideWith(
            (ref) => _FakeKanbanController(kanbanState),
          ),
        ],
        child: MaterialApp.router(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('PLA Black'), findsOneWidget);
    // Backend percentRemaining is 0–100; 80 must render as 80%, not 100%.
    expect(find.text('80% Remaining'), findsOneWidget);

    await tester.tap(find.text('PLA Black'));
    await tester.pumpAndSettle();

    expect(pushedPath, Routes.printingSpoolDetail_(id: 'spool-123'));
  });

  for (final mode in const ['kanban', 'list']) {
    testWidgets('$mode view fits a 320px phone at 1.5x text in German', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final spool = SpoolOut(
        id: 's-1',
        weightTotal: 1000,
        weightUsed: 950,
        weightRemaining: 50,
        percentRemaining: 5,
        price: 25,
        filament: const FilamentOut(
          id: 'f-1',
          name: 'Polylactid Seidenglanz Regenbogen',
          material: 'PLA',
          type: 'filament',
        ),
      );
      final state = PrintingKanbanState(
        status: PrintingKanbanStatus.loaded,
        columns: [
          PrintingLocationColumn(
            location: const LocationTreeNode(
              id: 'loc-1',
              name: 'Werkstattregal Kellergeschoss',
            ),
            spools: [spool],
          ),
        ],
        viewMode: mode,
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            printingKanbanControllerProvider.overrideWith(
              (ref) => _FakeKanbanController(state),
            ),
          ],
          child: MaterialApp(
            theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
            locale: const Locale('de'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const MediaQuery(
              data: MediaQueryData(
                size: Size(320, 800),
                textScaler: TextScaler.linear(1.5),
              ),
              child: PrintingLocationsScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final l10n = lookupAppLocalizations(const Locale('de'));
      // 5 % left is below the 10 % low-stock cut-off.
      expect(find.text(l10n.printingLowStock), findsOne);
    });
  }
}
