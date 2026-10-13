import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_inventory_screen.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_spool_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

SpoolOut _spool(String id, String name, {bool archived = false}) => SpoolOut(
  id: id,
  weightTotal: 1000,
  weightUsed: 950,
  weightRemaining: 50,
  percentRemaining: 5,
  archived: archived,
  autoArchived: archived,
  filament: FilamentOut(id: 'f-$id', name: name, material: 'PETG'),
);

final _spools = [
  _spool('a', 'Polymaker PolyTerra Matte Charcoal Black Extra Long Name'),
  _spool('b', 'Bambu Basic PLA Jade White'),
  _spool('c', 'Archived Esun ABS+ Fire Engine Red', archived: true),
];

class _FakeSpools extends PrintingSpoolsController {
  _FakeSpools()
    : super(repository: PrintingRepository(Dio()), cancelToken: CancelToken()) {
    state = PrintingSpoolsState(
      status: PrintingSpoolsStatus.loaded,
      allSpools: _spools,
      filteredSpools: _spools,
      searchQuery: '',
      isRefreshing: false,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

Future<void> _pump(
  WidgetTester tester, {
  Locale locale = const Locale('en'),
  double width = 800,
  double textScale = 1,
}) async {
  tester.view.physicalSize = Size(width, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        printingSpoolsControllerProvider.overrideWith((ref) => _FakeSpools()),
        serverPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
      ],
      child: MediaQuery(
        data: MediaQueryData(
          size: Size(width, 1400),
          textScaler: TextScaler.linear(textScale),
        ),
        child: MaterialApp(
          locale: locale,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const PrintingInventoryScreen(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets(
      'grid with archived cards at 320px / 2x text (${locale.languageCode}) '
      'does not overflow',
      (tester) async {
        await _pump(tester, locale: locale, width: 320, textScale: 2);
        // Expand the archived section so the archive chip renders too.
        await tester.tap(
          find.text(
            lookupAppLocalizations(locale).printingInventoryArchivedSection(1),
          ),
        );
        await tester.pumpAndSettle();
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -800));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(PrintingSpoolCard), findsWidgets);
      },
    );
  }

  testWidgets('selection mode shows the count instead of the search field', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.byType(TextField), findsOneWidget);

    await tester.longPress(find.byType(PrintingSpoolCard).first);
    await tester.pumpAndSettle();

    expect(find.text('1 selected'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(
      find.byKey(const ValueKey('inventoryBulkDeleteBtn')),
      findsOneWidget,
    );

    // The close button leaves selection mode and restores the search field.
    await tester.tap(find.byTooltip('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('1 selected'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
  });
}
