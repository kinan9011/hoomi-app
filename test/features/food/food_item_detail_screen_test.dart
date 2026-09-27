import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/food/data/food_detail_controller.dart';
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

    expect(find.text('Add stock'), findsOneWidget);
    expect(find.text('Consume'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_circle_outline).first);
    await tester.pump();
    await tester.tap(find.text('Add stock'));
    await tester.pumpAndSettle();

    final form = find.byType(PantryBatchFormSheet);
    expect(form, findsOneWidget);
    expect(find.text('Add food batch'), findsOneWidget);
    final quantityField = find
        .descendant(of: form, matching: find.byType(TextField))
        .first;
    expect(tester.widget<TextField>(quantityField).controller?.text, '2');
  });

  testWidgets('consume stepper supports stock below one unit', (tester) async {
    final controller = await pumpScreen(
      tester,
      size: const Size(390, 844),
      item: _item.copyWith(quantity: 0.5),
    );

    final fields = find.byType(TextField);
    expect(tester.widget<TextField>(fields.last).controller?.text, '0.5');

    await tester.ensureVisible(find.byIcon(Icons.remove_circle_outline).last);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.remove_circle_outline).last);
    await tester.pump();
    expect(tester.widget<TextField>(fields.last).controller?.text, '0.4');

    await tester.ensureVisible(find.text('Consume'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Consume'));
    await tester.pump();

    expect(controller.consumed?.quantity, 0.4);
  });

  testWidgets('consume stepper updates maximum after manual input', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(390, 844));

    await tester.enterText(find.byType(TextField).last, '4');
    await tester.pump();

    final increaseButtons = find.widgetWithIcon(
      IconButton,
      Icons.add_circle_outline,
    );
    expect(tester.widget<IconButton>(increaseButtons.last).onPressed, isNull);
  });

  testWidgets('food batch form parses German decimal quantity', (tester) async {
    final controller = await pumpScreen(
      tester,
      size: const Size(390, 844),
      locale: const Locale('de'),
    );

    await tester.tap(find.text('Bestand hinzufügen'));
    await tester.pumpAndSettle();
    final quantityField = find
        .descendant(
          of: find.byType(PantryBatchFormSheet),
          matching: find.byType(TextField),
        )
        .first;
    await tester.enterText(quantityField, '2,5');
    await tester.tap(find.widgetWithText(FilledButton, 'Speichern'));
    await tester.pumpAndSettle();

    expect(controller.addedBatch?.quantity, 2.5);
  });

  testWidgets('food batch form attaches quantity errors to field', (
    tester,
  ) async {
    await pumpScreen(tester, size: const Size(390, 844));

    await tester.tap(find.text('Add stock'));
    await tester.pumpAndSettle();
    final quantityField = find
        .descendant(
          of: find.byType(PantryBatchFormSheet),
          matching: find.byType(TextField),
        )
        .first;
    await tester.enterText(quantityField, '');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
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
      find.widgetWithText(FilledButton, 'Consume'),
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

  testWidgets('price history shows newest dated batch first', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: FoodPriceHistorySection(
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
