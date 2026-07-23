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
  testWidgets(
    'tapping an item card navigates to Routes.printingSpoolDetail_',
    (tester) async {
      final spool = SpoolOut(
        id: 'spool-123',
        weightTotal: 1000,
        weightUsed: 200,
        weightRemaining: 800,
        percentRemaining: 0.8,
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

      const locationNode = LocationTreeNode(
        id: 'loc-1',
        name: 'Storage Rack',
      );

      final kanbanState = PrintingKanbanState(
        status: PrintingKanbanStatus.loaded,
        columns: [
          PrintingLocationColumn(
            location: locationNode,
            spools: [spool],
          ),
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
              return Scaffold(body: Text('Spool Detail ${state.pathParameters['id']}'));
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

      await tester.tap(find.text('PLA Black'));
      await tester.pumpAndSettle();

      expect(pushedPath, Routes.printingSpoolDetail_(id: 'spool-123'));
    },
  );
}
