import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart' show HFab;
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/supplies/data/supplies_categories_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_detail_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/supplies/ui/supplies_categories_screen.dart';
import 'package:hoomi_app/features/supplies/ui/supplies_list_screen.dart';
import 'package:hoomi_app/features/supplies/ui/supply_item_create_screen.dart';
import 'package:hoomi_app/features/supplies/ui/supply_item_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeRepo extends SuppliesRepository {
  _FakeRepo() : super(Dio());
}

class _StubDetail extends SuppliesDetailController {
  _StubDetail(SuppliesDetailState s)
    : super(
        itemId: s.itemId,
        repository: _FakeRepo(),
        cancelToken: CancelToken(),
      ) {
    state = s;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _StubList extends SuppliesController {
  _StubList(List<SupplyItemOut> items)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = const SuppliesState.initial().copyWith(
      items: items,
      total: items.length,
      status: SuppliesStatus.loaded,
    );
  }

  SupplyItemUpdate? lastUpdate;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> search(String value) async {}

  @override
  Future<bool> updateItem(String id, SupplyItemUpdate request) async {
    lastUpdate = request;
    return true;
  }
}

class _StubCategories extends SuppliesCategoriesController {
  _StubCategories(List<SupplyCategoryOut> categories)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = const SuppliesCategoriesState.initial().copyWith(
      categories: categories,
      status: SuppliesCategoriesStatus.loaded,
    );
  }

  int creates = 0;

  @override
  Future<void> load() async {}

  @override
  Future<void> createCategory(SupplyCategoryCreate request) async {
    creates++;
  }
}

class _FakeLocations extends LocationsRepository {
  _FakeLocations() : super(Dio());

  @override
  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async => const <LocationSummary>[];
}

class _MemoryPrefs implements ServerPreferencesStore {
  @override
  Future<String?> getString(String key) async => null;

  @override
  Future<void> setString(String key, String value) async {}

  @override
  Future<void> remove(String key) async {}
}

const _category = SupplyCategoryOut(
  id: 'cat-1',
  name: 'Cleaning products and household chemicals',
  description: '',
  itemCount: 1,
);

SupplyItemOut _item({num quantity = 4}) => SupplyItemOut(
  id: 'item-1',
  name: 'Dishwasher tablets with an unusually long product name',
  description: 'For the kitchen',
  quantity: quantity,
  unit: PantryUnit.package,
  lowStockThreshold: 5,
  price: 12.5,
  expiryDate: '2027-02-01',
  barcode: '4006381333931',
  notes: '',
  icon: '',
  category: _category,
  location: const SupplyLocationSummary(
    id: 'loc-1',
    name: 'Utility room cabinet',
    description: '',
  ),
  batches: [
    SupplyItemBatchOut(
      id: 'b1',
      quantity: quantity,
      price: 12.5,
      expiryDate: DateTime(2027, 2, 1),
      batchNumber: 'LOT-2027-0001',
      lotNumber: '',
      manufacturer: 'Hoomi Home GmbH',
      notes: '',
    ),
  ],
);

late _StubList _list;
late _StubCategories _categories;

Future<void> _pump(
  WidgetTester tester,
  Widget home, {
  Size size = const Size(360, 780),
  Locale locale = const Locale('en'),
  double textScale = 1,
  List<SupplyCategoryOut> categories = const [_category],
  bool dark = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final item = _item();
  _list = _StubList([item, _item(quantity: 9).copyWith(id: 'item-2')]);
  _categories = _StubCategories(categories);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        suppliesDetailControllerProvider(item.id).overrideWith(
          (ref) => _StubDetail(
            SuppliesDetailState.initial(
              item.id,
            ).copyWith(status: SuppliesDetailStatus.loaded, detail: item),
          ),
        ),
        suppliesControllerProvider.overrideWith((ref) => _list),
        suppliesCategoriesControllerProvider.overrideWith((ref) => _categories),
        usableModulesProvider.overrideWithValue(const <String>{}),
        locationsRepositoryProvider.overrideWithValue(_FakeLocations()),
        serverPreferencesStoreProvider.overrideWithValue(_MemoryPrefs()),
      ],
      child: MaterialApp.router(
        // Screens pop via GoRouter; '/' is the page they return to.
        routerConfig: GoRouter(
          initialLocation: '/screen',
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => const SizedBox.shrink(),
              routes: [GoRoute(path: 'screen', builder: (_, _) => home)],
            ),
          ],
        ),
        locale: locale,
        themeMode: dark ? ThemeMode.dark : ThemeMode.light,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        darkTheme: ThemeData.dark().copyWith(
          extensions: [HoomiColors.forHue(340, Brightness.dark)],
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('detail screen', () {
    testWidgets('phone width shows the body and both stock actions', (
      tester,
    ) async {
      await _pump(tester, const SupplyItemDetailScreen(itemId: 'item-1'));

      // The stacked action bar used to take the whole screen height.
      final body = find.byType(ListView);
      expect(tester.getSize(body).height, greaterThan(200));
      expect(find.text('Restock'), findsOneWidget);
      expect(find.text('Consume'), findsWidgets);
    });

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets('320dp, 2x text, ${locale.languageCode}: no overflow', (
        tester,
      ) async {
        await _pump(
          tester,
          const SupplyItemDetailScreen(itemId: 'item-1'),
          size: const Size(320, 700),
          locale: locale,
          textScale: 2,
          dark: locale.languageCode == 'ar',
        );
        expect(tester.takeException(), isNull);
        if (locale.languageCode == 'ar') {
          final dir = Directionality.of(
            tester.element(find.byType(ListView).first),
          );
          expect(dir, TextDirection.rtl);
        }
      });
    }

    testWidgets('Add batch opens the full batch form with expiry', (
      tester,
    ) async {
      await _pump(
        tester,
        const SupplyItemDetailScreen(itemId: 'item-1'),
        size: const Size(800, 1000),
      );

      await tester.tap(find.text('Add batch').first);
      await tester.pumpAndSettle();

      final sheet = tester.widget<PantryBatchFormSheet>(
        find.byType(PantryBatchFormSheet),
      );
      expect(sheet.mode, PantryBatchFormMode.addBatch);
      expect(sheet.wholeQuantity, isTrue);
      expect(find.text('Expiry date (optional)'), findsOneWidget);
    });

    testWidgets('Restock asks for a quantity only (endpoint contract)', (
      tester,
    ) async {
      await _pump(
        tester,
        const SupplyItemDetailScreen(itemId: 'item-1'),
        size: const Size(800, 1000),
      );

      await tester.tap(find.text('Restock'));
      await tester.pumpAndSettle();

      expect(find.text('Add stock'), findsOneWidget);
      expect(find.text('Quantity'), findsOneWidget);
      expect(find.text('Notes'), findsNothing);
      expect(find.text('Purchase date (optional)'), findsNothing);
    });
  });

  group('list screen', () {
    for (final locale in const [Locale('en'), Locale('de'), Locale('ar')]) {
      testWidgets('320dp, 2x text, ${locale.languageCode}: no overflow', (
        tester,
      ) async {
        await _pump(
          tester,
          const SuppliesListScreen(),
          size: const Size(320, 800),
          locale: locale,
          textScale: 2,
          dark: locale.languageCode == 'ar',
        );
        expect(tester.takeException(), isNull);
        // At 2x text the toolbar fills the first screen; rows follow.
        final name = find.textContaining('Dishwasher tablets');
        for (var i = 0; i < 6 && name.evaluate().isEmpty; i++) {
          await tester.drag(
            find.byType(CustomScrollView),
            const Offset(0, -300),
          );
          await tester.pumpAndSettle();
        }
        expect(name, findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('320dp phone at 2x text: the first row shows unscrolled', (
      tester,
    ) async {
      await _pump(
        tester,
        const SuppliesListScreen(),
        size: const Size(320, 640),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(
        find.textContaining('Dishwasher tablets').hitTestable(),
        findsWidgets,
      );
    });

    testWidgets('tablet width at 1x renders every view mode', (tester) async {
      await _pump(
        tester,
        const SuppliesListScreen(),
        size: const Size(1024, 800),
      );
      for (final label in ['Grid', 'Table', 'List']) {
        final toggle = find.text(label);
        if (toggle.evaluate().isEmpty) continue;
        await tester.tap(toggle.first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('list rows announce the item name to screen readers', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await _pump(
        tester,
        const SuppliesListScreen(),
        size: const Size(400, 800),
      );
      expect(
        find.bySemanticsLabel(RegExp('^Dishwasher tablets.*, ')),
        findsWidgets,
      );
      handle.dispose();
    });
  });

  group('create / edit screen', () {
    testWidgets('edit by id (reload/deep link) loads the item and keeps '
        'category and barcode on save', (tester) async {
      await _pump(
        tester,
        const SupplyItemCreateScreen(itemId: 'item-1'),
        size: const Size(400, 900),
      );

      expect(find.text('Edit supply'), findsOneWidget);
      expect(find.text(_category.name), findsOneWidget);

      // Save is the last control of the scrolling page.
      await tester.ensureVisible(find.text('Save changes'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      final update = _list.lastUpdate!;
      expect(update.categoryId, 'cat-1');
      expect(update.barcode, '4006381333931');
      expect(update.locationId, 'loc-1');
    });

    testWidgets('create offers an optional starting quantity', (tester) async {
      await _pump(
        tester,
        const SupplyItemCreateScreen(),
        size: const Size(320, 900),
        locale: const Locale('de'),
        textScale: 1.5,
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Anfangsmenge (optional)'), findsOneWidget);
    });
  });

  group('unsaved changes', () {
    testWidgets('leaving an edited form asks first', (tester) async {
      await _pump(tester, const SupplyItemCreateScreen());
      final l10n = AppLocalizations.of(
        tester.element(find.byType(SupplyItemCreateScreen)),
      )!;

      // Pristine: Close just leaves.
      await tester.tap(find.byTooltip(l10n.commonClose));
      await tester.pumpAndSettle();
      expect(find.byType(SupplyItemCreateScreen), findsNothing);

      await _pump(tester, const SupplyItemCreateScreen());
      await tester.enterText(find.byType(TextFormField).first, 'Batteries');
      await tester.pump();
      await tester.tap(find.byTooltip(l10n.commonClose));
      await tester.pumpAndSettle();
      expect(find.text(l10n.pantrySuppliesDiscardChangesTitle), findsOneWidget);

      await tester.tap(find.text(l10n.pantrySuppliesKeepEditing));
      await tester.pumpAndSettle();
      expect(find.byType(SupplyItemCreateScreen), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.commonClose));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.pantrySuppliesDiscardAction));
      await tester.pumpAndSettle();
      expect(find.byType(SupplyItemCreateScreen), findsNothing);
    });
  });

  group('categories', () {
    testWidgets('duplicate names are rejected before the request', (
      tester,
    ) async {
      await _pump(
        tester,
        const SuppliesCategoriesScreen(),
        size: const Size(400, 800),
        categories: const [
          SupplyCategoryOut(
            id: 'c1',
            name: 'Cleaning',
            description: '',
            itemCount: 2,
          ),
        ],
      );

      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).first, ' cleaning ');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(
        find.text('A category with this name already exists.'),
        findsOneWidget,
      );
      expect(_categories.creates, 0);
    });

    testWidgets('320dp, 2x text, ar: no overflow', (tester) async {
      await _pump(
        tester,
        const SuppliesCategoriesScreen(),
        size: const Size(320, 800),
        locale: const Locale('ar'),
        textScale: 2,
        dark: true,
      );
      expect(tester.takeException(), isNull);
    });
  });
}
