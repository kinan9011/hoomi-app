import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/food/data/food_detail_controller.dart';
import 'package:hoomi_app/features/food/data/food_price_history_provider.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_item_detail_screen.dart';
import 'package:hoomi_app/features/food/ui/widgets/food_price_history_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeFoodRepository extends FoodRepository {
  _FakeFoodRepository() : super(Dio());
}

class _StubFoodDetailController extends FoodDetailController {
  _StubFoodDetailController(FoodDetailState initialState)
    : super(
        itemId: initialState.itemId,
        repository: _FakeFoodRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  ConsumeRequest? consumed;
  FoodItemBatchCreate? addedBatch;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}

  @override
  Future<bool> consumeItem(ConsumeRequest request) async {
    consumed = request;
    return true;
  }

  @override
  Future<void> addBatch(FoodItemBatchCreate request) async {
    addedBatch = request;
    state = state.copyWith(batchStatus: FoodMutationStatus.success);
  }
}

final _item = FoodItemOut(
  id: 'item-1',
  name: 'Extra virgin olive oil with a long item name',
  description: 'Everyday cooking oil.',
  quantity: 4,
  unit: PantryUnit.liter,
  expiryDate: DateTime(2027, 8, 12),
  lowStockThreshold: 5,
  price: 12.5,
  barcode: '',
  notes: 'Keep in a cool cupboard.',
  icon: '🫒',
  imageURL: '',
  category: const FoodCategoryOut(
    id: 'category-1',
    name: 'Cooking oils and pantry essentials',
    description: '',
    itemCount: 1,
  ),
  location: const FoodLocationSummary(
    id: 'location-1',
    name: 'Kitchen cupboard',
    description: '',
  ),
  warnings: const [
    FoodWarningOut(
      id: 'warning-1',
      warningId: 'recall-1',
      title: 'First safety warning',
      detailUrl: '',
    ),
    FoodWarningOut(
      id: 'warning-2',
      warningId: 'recall-2',
      title: 'Second safety warning',
      detailUrl: '',
    ),
  ],
  batches: [
    FoodItemBatchOut(
      id: 'batch-1',
      quantity: 4,
      expiryDate: DateTime(2027, 8, 12),
      price: 12.5,
      batchNumber: 'BATCH-2027-LONG-NUMBER',
      lotNumber: 'LOT-1',
      manufacturer: 'Local producer',
      purchaseDate: DateTime(2026, 7, 1),
      notes: 'First press',
      createdAt: DateTime(2026, 7, 1),
    ),
  ],
);

double _contrastRatio(Color first, Color second) {
  final light = first.computeLuminance();
  final dark = second.computeLuminance();
  final high = light > dark ? light : dark;
  final low = light > dark ? dark : light;
  return (high + 0.05) / (low + 0.05);
}

void main() {
  Future<_StubFoodDetailController> pumpScreen(
    WidgetTester tester, {
    required Size size,
    Brightness brightness = Brightness.light,
    Locale locale = const Locale('en'),
    FoodItemOut? item,
    double textScale = 1,
    Set<String> usableModules = const {},
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    final detail = item ?? _item;
    final controller = _StubFoodDetailController(
      FoodDetailState.initial(
        detail.id,
      ).copyWith(status: FoodDetailStatus.loaded, detail: detail),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          foodDetailControllerProvider(
            detail.id,
          ).overrideWith((ref) => controller),
          // Wave 4: also stops the add-to-shopping-list gating watch from
          // falling through to a real network call for subscription status,
          // which would leave a pending Timer at teardown.
          usableModulesProvider.overrideWithValue(usableModules),
          foodPriceHistoryProvider.overrideWith((ref, id) async => const []),
        ],
        child: MaterialApp(
          locale: locale,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          darkTheme: ThemeData.dark().copyWith(
            extensions: [
              HoomiColors.forAccent(
                HoomiAccentPalette.terracotta,
                Brightness.dark,
              ),
            ],
          ),
          themeMode: brightness == Brightness.dark
              ? ThemeMode.dark
              : ThemeMode.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: FoodItemDetailScreen(itemId: detail.id, showAppBar: true),
        ),
      ),
    );
    await tester.pump();
    return controller;
  }

  tearDown(() {
    TestWidgetsFlutterBinding.instance.platformDispatcher.clearAllTestValues();
  });

  testWidgets('stock actions use stepper and carry quantity into batch form', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(390, 844));
    // The stock-actions card sits below the overview + warnings banner and
    // starts outside the 844-tall viewport for this fixture. Scroll to the
    // restock stepper's increment button (the top of the card) rather than
    // its "Add stock" button below — ensureVisible top-aligns its target,
    // which would otherwise scroll the increment button itself off-screen.
    final increment = find.byIcon(Icons.add, skipOffstage: false).first;
    await tester.ensureVisible(increment);
    await tester.pumpAndSettle();

    expect(find.text('Add stock'), findsOneWidget);
    expect(find.text('Consume'), findsOneWidget);

    await tester.tap(increment);
    await tester.pump();
    await tester.tap(find.text('Add stock'));
    // pumpAndSettle hangs here: the sheet's quantity field ends up focused
    // and its cursor blink timer reschedules a frame forever.
    await tester.pump(const Duration(milliseconds: 500));

    final form = find.byType(PantryBatchFormSheet);
    expect(form, findsOneWidget);
    expect(find.text('Add food batch'), findsOneWidget);
    final quantityField = find
        .descendant(of: form, matching: find.byType(TextField))
        .first;
    expect(tester.widget<TextField>(quantityField).controller?.text, '2');
  });

  // The food API stores quantities as integers and rejects `0.4` with a
  // 400, so the stepper works in whole units and rejects fractions.
  testWidgets('consume stepper accepts fractional quantities (F3)', (
    tester,
  ) async {
    final controller = await pumpScreen(tester, size: const Size(390, 844));

    final field = find.byType(TextField, skipOffstage: false).last;
    await tester.ensureVisible(field);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(field).controller?.text, '1');

    await tester.enterText(field, '1.5');
    await tester.tap(find.text('Consume'));
    await tester.pump();

    expect(tester.widget<TextField>(field).decoration?.errorText, isNull);
    expect(controller.consumed?.quantity, 1.5);
  });

  testWidgets('consume stepper updates maximum after manual input', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(390, 844));

    final field = find.byType(TextField, skipOffstage: false).last;
    await tester.ensureVisible(field);
    await tester.pumpAndSettle();
    await tester.enterText(field, '4');
    await tester.pump();

    final increaseButtons = find.widgetWithIcon(
      IconButton,
      Icons.add,
      skipOffstage: false,
    );
    expect(tester.widget<IconButton>(increaseButtons.last).onPressed, isNull);
  });

  testWidgets('food batch form accepts a German decimal quantity (F3)', (
    tester,
  ) async {
    final controller = await pumpScreen(
      tester,
      size: const Size(390, 844),
      locale: const Locale('de'),
    );

    final addButton = find.text('Bestand hinzufügen', skipOffstage: false);
    await tester.ensureVisible(addButton);
    await tester.pumpAndSettle();
    await tester.tap(addButton);
    // pumpAndSettle hangs: the sheet's quantity field ends up focused and
    // its cursor blink timer reschedules a frame forever.
    await tester.pump(const Duration(milliseconds: 500));
    final quantityField = find
        .descendant(
          of: find.byType(PantryBatchFormSheet),
          matching: find.byType(TextField),
        )
        .first;
    await tester.enterText(quantityField, '2,5');
    final saveButton = find.widgetWithText(
      FilledButton,
      'Speichern',
      skipOffstage: false,
    );
    // The sheet has its own scrollable and the save button starts below its
    // fold. ensureVisible's scroll is animated, so give it bounded frames
    // rather than pumpAndSettle (the focused quantity field's cursor blink
    // would otherwise reschedule frames forever).
    await tester.ensureVisible(saveButton);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(saveButton);
    await tester.pump(const Duration(milliseconds: 500));

    expect(controller.addedBatch?.quantity, 2.5);
  });

  testWidgets('food batch form attaches quantity errors to field', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(390, 844));

    final addButton = find.text('Add stock', skipOffstage: false);
    await tester.ensureVisible(addButton);
    await tester.pumpAndSettle();
    await tester.tap(addButton);
    // pumpAndSettle hangs: the sheet's quantity field ends up focused and
    // its cursor blink timer reschedules a frame forever.
    await tester.pump(const Duration(milliseconds: 500));
    final quantityField = find
        .descendant(
          of: find.byType(PantryBatchFormSheet),
          matching: find.byType(TextField),
        )
        .first;
    await tester.enterText(quantityField, '');
    final saveButton = find.widgetWithText(
      FilledButton,
      'Save',
      skipOffstage: false,
    );
    // The sheet has its own scrollable and the save button starts below its
    // fold; ensureVisible's scroll is animated, so give it bounded frames.
    await tester.ensureVisible(saveButton);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(saveButton);
    await tester.pump();

    expect(
      tester.widget<TextField>(quantityField).decoration?.errorText,
      'Quantity is required',
    );
  });

  testWidgets('semantic colors meet light-theme contrast requirements', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(390, 844));

    final consumeButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Consume', skipOffstage: false),
    );
    final buttonBackground = consumeButton.style?.backgroundColor?.resolve({});
    final buttonForeground = consumeButton.style?.foregroundColor?.resolve({});
    expect(
      _contrastRatio(buttonForeground!, buttonBackground!),
      greaterThanOrEqualTo(4.5),
    );

    final lowStock = tester.widget<Text>(find.text('Low stock'));
    final lowStockBackground = Color.alphaBlend(
      HoomiColors.light.warning.withValues(alpha: 0.12),
      HoomiColors.light.surface,
    );
    expect(
      _contrastRatio(lowStock.style!.color!, lowStockBackground),
      greaterThanOrEqualTo(4.5),
    );

    final warning = tester.widget<Text>(find.text('Safety Warning'));
    final warningBackground = Color.alphaBlend(
      HoomiColors.light.danger.withValues(alpha: 0.08),
      HoomiColors.light.surface,
    );
    expect(
      _contrastRatio(warning.style!.color!, warningBackground),
      greaterThanOrEqualTo(4.5),
    );
  });

  testWidgets('batch cards expose edit and delete instead of batch consume', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(390, 844));

    await tester.scrollUntilVisible(
      find.text('Edit'),
      300,
      scrollable: find
          .descendant(
            of: find.byType(CustomScrollView),
            matching: find.byType(Scrollable),
          )
          .first,
    );

    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    expect(find.text('Consume'), findsOneWidget);
  });

  testWidgets('warning banner exposes every warning title', (tester) async {
    await pumpScreen(tester, size: const Size(390, 844));

    expect(find.text('First safety warning'), findsOneWidget);
    expect(find.text('Second safety warning'), findsOneWidget);
  });

  group('product facts (FB3)', () {
    final withFacts = _item.copyWith(
      brand: 'Ferrero',
      packageSize: '400 g',
      allergens: const ['milk', 'nuts'],
      nutriScore: 'e',
      nutrimentsPer100g: const FoodNutriments(
        energyKcal: 539,
        fat: 30.9,
        sugars: 56.3,
      ),
    );

    testWidgets('shows brand, package size, allergens, Nutri-Score and the '
        'per-100 g table', (tester) async {
      await pumpScreen(tester, size: const Size(390, 844), item: withFacts);
      await tester.scrollUntilVisible(
        find.text('Nutrition per 100 g/ml'),
        300,
        scrollable: find.byType(Scrollable).first,
      );

      expect(find.text('Product facts'), findsOneWidget);
      expect(find.text('Ferrero'), findsOneWidget);
      expect(find.text('400 g'), findsOneWidget);
      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Nuts'), findsOneWidget);
      expect(find.bySemanticsLabel('Nutri-Score E'), findsOneWidget);
      expect(find.text('539 kcal'), findsOneWidget);
      expect(find.text('30.9 g'), findsOneWidget);
      expect(find.text('56.3 g'), findsOneWidget);
      // Unknown nutrients get no row.
      expect(find.text('Salt'), findsNothing);
    });

    testWidgets('no card without facts', (tester) async {
      await pumpScreen(tester, size: const Size(390, 844));
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -2000));
      await tester.pumpAndSettle();

      expect(find.text('Product facts'), findsNothing);
    });

    testWidgets('compact Arabic layout with facts has no overflow', (
      tester,
    ) async {
      await pumpScreen(
        tester,
        size: const Size(320, 700),
        locale: const Locale('ar'),
        textScale: 2,
        item: withFacts,
      );
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -4000));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('compact Arabic dark layout has no overflow', (tester) async {
    await pumpScreen(
      tester,
      size: const Size(320, 700),
      brightness: Brightness.dark,
      locale: const Locale('ar'),
    );

    expect(find.textContaining('liter'), findsNothing);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1200));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  Future<void> pumpPriceHistory(
    WidgetTester tester, {
    List<FoodPriceHistoryOut> history = const [],
    List<FoodItemBatchOut> batches = const [],
  }) => tester.pumpWidget(
    ProviderScope(
      overrides: [
        foodPriceHistoryProvider.overrideWith((ref, id) async => history),
      ],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: FoodPriceHistorySection(itemId: 'item-1', batches: batches),
        ),
      ),
    ),
  );

  testWidgets('price history prefers the server price history (F6)', (
    tester,
  ) async {
    await pumpPriceHistory(
      tester,
      history: [
        FoodPriceHistoryOut.fromJson({
          'id': 'h1',
          'createdAt': '2026-03-05T10:00:00Z',
          'price': 349,
          'previousPrice': 299,
        }),
      ],
      batches: [
        FoodItemBatchOut(
          id: 'b',
          quantity: 1,
          price: 9,
          batchNumber: '',
          lotNumber: '',
          manufacturer: '',
          notes: '',
          createdAt: DateTime(2026, 1, 1),
        ),
      ],
    );
    await tester.pump();

    expect(find.text('Mar 5, 2026'), findsOneWidget);
    expect(find.textContaining('3.49'), findsOneWidget);
    expect(find.text('Jan 1, 2026'), findsNothing);
  });

  testWidgets('price history shows newest dated batch first', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          foodPriceHistoryProvider.overrideWith((ref, id) async => const []),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: FoodPriceHistorySection(
              itemId: 'item-1',
              batches: [
                FoodItemBatchOut(
                  id: 'old',
                  quantity: 1,
                  price: 1,
                  batchNumber: '',
                  lotNumber: '',
                  manufacturer: '',
                  notes: '',
                  createdAt: DateTime(2026, 1, 1),
                ),
                FoodItemBatchOut(
                  id: 'new',
                  quantity: 1,
                  price: 2,
                  batchNumber: '',
                  lotNumber: '',
                  manufacturer: '',
                  notes: '',
                  createdAt: DateTime(2026, 1, 2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(
      tester.getTopLeft(find.text('Jan 2, 2026')).dy,
      lessThan(tester.getTopLeft(find.text('Jan 1, 2026')).dy),
    );
  });

  testWidgets('large text uses overflow-safe batch layout', (tester) async {
    await pumpScreen(tester, size: const Size(800, 1000), textScale: 2);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1200));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('medium and expanded layouts have no overflow', (tester) async {
    for (final size in [const Size(800, 1000), const Size(1440, 1000)]) {
      await pumpScreen(tester, size: size);
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -1200));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });

  group('Wave 4: pantry → shopping link', () {
    testWidgets(
      'shows "Add to list" for a low-stock item when shopping is usable',
      (tester) async {
        // Fixture item is quantity 4 <= lowStockThreshold 5 — already low stock.
        await pumpScreen(
          tester,
          size: const Size(390, 844),
          usableModules: const {'shopping'},
        );
        await tester.scrollUntilVisible(
          find.text('Add to list'),
          300,
          scrollable: find
              .descendant(
                of: find.byType(CustomScrollView),
                matching: find.byType(Scrollable),
              )
              .first,
        );

        expect(find.text('Add to list'), findsOneWidget);
      },
    );

    testWidgets(
      'hides "Add to list" when shopping is not usable, even if low stock',
      (tester) async {
        await pumpScreen(tester, size: const Size(390, 844));

        expect(find.text('Add to list'), findsNothing);
      },
    );

    testWidgets(
      'hides "Add to list" when shopping is usable but stock is healthy',
      (tester) async {
        await pumpScreen(
          tester,
          size: const Size(390, 844),
          item: _item.copyWith(quantity: 10, expiryDate: null),
          usableModules: const {'shopping'},
        );

        expect(find.text('Add to list'), findsNothing);
      },
    );
  });
}
