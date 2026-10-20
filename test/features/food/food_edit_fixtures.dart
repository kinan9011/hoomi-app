// Shared fakes + fixtures for the food detail/create/batches/categories/audit
// widget tests (food_edit_*_test.dart). Not a test file itself.
import 'package:dio/dio.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/food/data/food_audit_controller.dart';
import 'package:hoomi_app/features/food/data/food_batches_controller.dart';
import 'package:hoomi_app/features/food/data/food_categories_controller.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/data/food_detail_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';

import '../../helpers/screen_matrix.dart';

/// EN/DE/AR at 1x and 2x text — DE for long compound words, AR for RTL.
const kFoodEditLocales = [
  MatrixLocale(Locale('en'), 1),
  MatrixLocale(Locale('de'), 1),
  MatrixLocale(Locale('ar'), 1),
  MatrixLocale(Locale('en'), 2),
  MatrixLocale(Locale('de'), 2),
  MatrixLocale(Locale('ar'), 2),
];

const kFoodEditWidths = <double>[320, 390, 600, 1024];

class FakeFoodRepository extends FoodRepository {
  FakeFoodRepository() : super(Dio());

  FoodItemUpdate? lastUpdate;
  final createdBatches = <FoodItemBatchCreate>[];
  String? lookedUpBarcode;
  FoodBarcodeResult? barcodeResult;

  @override
  Future<FoodItemOut> updateFoodItem(
    String id,
    FoodItemUpdate request, {
    CancelToken? cancelToken,
  }) async {
    lastUpdate = request;
    return foodFixtureItem;
  }

  @override
  Future<List<FoodPriceHistoryOut>> fetchPriceHistory(
    String itemId, {
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<FoodBarcodeResult> lookupBarcode(
    String barcode, {
    CancelToken? cancelToken,
  }) async {
    lookedUpBarcode = barcode;
    final result = barcodeResult;
    if (result == null) throw Exception('not found');
    return result;
  }
}

class FakeLocationsRepository extends LocationsRepository {
  FakeLocationsRepository() : super(Dio());

  @override
  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async => [
    LocationSummary(
      id: 'loc-1',
      name: 'Kühlschrank in der Hauptküche',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  ];
}

class StubFoodController extends FoodController {
  StubFoodController()
    : super(repository: FakeFoodRepository(), cancelToken: CancelToken());

  final created = <FoodItemCreate>[];

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> createItem(FoodItemCreate request) async {
    created.add(request);
    state = state.copyWith(
      createStatus: FoodMutationStatus.success,
      lastCreatedItem: foodFixtureItem,
    );
  }
}

class StubFoodDetailController extends FoodDetailController {
  StubFoodDetailController(FoodDetailState initialState)
    : super(
        itemId: initialState.itemId,
        repository: FakeFoodRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  ConsumeRequest? consumed;
  FoodItemUpdate? updated;
  bool deleted = false;

  @override
  Future<FoodItemOut> updateItem(FoodItemUpdate request) async {
    updated = request;
    return state.detail!;
  }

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
  Future<void> deleteItem() async {
    deleted = true;
    // Like the real network call, completes after the confirm sheet closed.
    await Future<void>.delayed(const Duration(milliseconds: 50));
    state = state.copyWith(
      deleteStatus: FoodMutationStatus.success,
      clearDetail: true,
    );
  }
}

class StubFoodCategoriesController extends FoodCategoriesController {
  StubFoodCategoriesController(List<FoodCategoryOut> categories)
    : super(repository: FakeFoodRepository(), cancelToken: CancelToken()) {
    state = state.copyWith(
      categories: categories,
      status: categories.isEmpty
          ? FoodCategoriesStatus.empty
          : FoodCategoriesStatus.loaded,
    );
  }

  String? deletedId;

  @override
  Future<void> load() async {}

  @override
  Future<void> deleteCategory(String id) async {
    deletedId = id;
    state = state.copyWith(mutationStatus: FoodCategoryMutationStatus.success);
  }
}

class StubFoodBatchesController extends FoodBatchesController {
  StubFoodBatchesController(String itemId, List<FoodItemBatchOut> batches)
    : super(
        repository: FakeFoodRepository(),
        cancelToken: CancelToken(),
        itemId: itemId,
      ) {
    state = FoodBatchesState(
      itemId: itemId,
      status: batches.isEmpty
          ? FoodBatchesStatus.empty
          : FoodBatchesStatus.loaded,
      batches: batches,
      isRefreshing: false,
    );
  }

  String? deletedId;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> deleteBatch(String batchId) async {
    deletedId = batchId;
    state = state.copyWith(mutationStatus: FoodBatchesMutationStatus.success);
  }
}

class StubFoodAuditController extends FoodAuditController {
  StubFoodAuditController(List<FoodAuditLogOut> entries, {int? total})
    : super(FakeFoodRepository()) {
    state = FoodAuditState(
      entries: entries,
      total: total ?? entries.length,
      isLoading: false,
      isLoadingMore: false,
      offset: entries.length,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> loadMore() async {}
}

final foodFixtureCategories = [
  const FoodCategoryOut(
    id: 'cat-1',
    name: 'Milchprodukte und Käsespezialitäten aus der Region',
    description: 'Joghurt, Quark, Hartkäse und alles aus dem Kühlregal',
    itemCount: 3,
  ),
  const FoodCategoryOut(
    id: 'cat-2',
    name: 'Grains',
    description: '',
    itemCount: 0,
  ),
];

final foodFixtureBatches = [
  FoodItemBatchOut(
    id: 'batch-1',
    quantity: 4,
    expiryDate: DateTime.now().add(const Duration(days: 3)),
    price: 12.5,
    batchNumber: 'CHARGE-2027-SEHR-LANGE-NUMMER',
    lotNumber: 'LOT-123456789',
    manufacturer: 'Molkereigenossenschaft Oberallgäu',
    purchaseDate: DateTime(2026, 7, 1),
    notes: 'Erste Pressung, im Keller lagern',
    createdAt: DateTime(2026, 7, 1),
  ),
  FoodItemBatchOut(
    id: 'batch-2',
    quantity: 1200,
    expiryDate: DateTime.now().subtract(const Duration(days: 2)),
    batchNumber: '',
    lotNumber: '',
    manufacturer: '',
    notes: '',
    createdAt: DateTime(2026, 6, 1),
  ),
];

final foodFixtureItem = FoodItemOut(
  id: 'item-1',
  name: 'Bio-Vollmilchjoghurt mit Erdbeerstückchen und Vanillegeschmack',
  description: 'Everyday breakfast yoghurt.',
  quantity: 4,
  unit: PantryUnit.liter,
  expiryDate: DateTime.now().add(const Duration(days: 3)),
  lowStockThreshold: 5,
  price: 12.5,
  barcode: '4006381333931',
  notes: 'Keep cold.',
  icon: '🥛',
  imageURL: '',
  category: const FoodCategoryOut(
    id: 'cat-1',
    name: 'Milchprodukte und Käsespezialitäten aus der Region',
    description: '',
    itemCount: 1,
  ),
  location: const FoodLocationSummary(
    id: 'loc-1',
    name: 'Kühlschrank in der Hauptküche',
    description: '',
  ),
  warnings: const [
    FoodWarningOut(
      id: 'w-1',
      warningId: 'recall-1',
      title: 'Rückruf: Listerien in Joghurtprodukten',
      detailUrl: '',
    ),
  ],
  batches: foodFixtureBatches,
);

final foodFixtureAudit = [
  for (var i = 0; i < 6; i++)
    FoodAuditLogOut(
      id: 'audit-$i',
      createdAt: DateTime(2026, 10, 1 + i, 14, 30),
      foodItemId: i.isEven ? 'item-1' : 'item-2',
      itemName: i.isEven
          ? 'Bio-Vollmilchjoghurt mit Erdbeerstückchen'
          : 'Weizenmehl Type 405',
      categoryName: 'Milchprodukte und Käsespezialitäten',
      locationName: 'Kühlschrank in der Hauptküche',
      action: ['created', 'consumed', 'deleted'][i % 3],
      quantity: 3,
      unit: PantryUnit.piece,
    ),
];

/// Overrides every provider the food detail/create/batches/categories/audit
/// screens read, so the matrix never touches the network.
List<Override> foodEditOverrides({
  FoodItemOut? item,
  FoodDetailState? detailState,
  List<FoodCategoryOut>? categories,
  List<FoodItemBatchOut>? batches,
  List<FoodAuditLogOut>? audit,
  FakeFoodRepository? repository,
  StubFoodController? foodController,
  StubFoodDetailController? detailController,
  Set<String> usableModules = const {'shopping'},
}) {
  final detail = item ?? foodFixtureItem;
  return [
    foodRepositoryProvider.overrideWithValue(
      repository ?? FakeFoodRepository(),
    ),
    locationsRepositoryProvider.overrideWithValue(FakeLocationsRepository()),
    foodControllerProvider.overrideWith(
      (ref) => foodController ?? StubFoodController(),
    ),
    foodCategoriesControllerProvider.overrideWith(
      (ref) =>
          StubFoodCategoriesController(categories ?? foodFixtureCategories),
    ),
    foodDetailControllerProvider(detail.id).overrideWith(
      (ref) =>
          detailController ??
          StubFoodDetailController(
            detailState ??
                FoodDetailState.initial(
                  detail.id,
                ).copyWith(status: FoodDetailStatus.loaded, detail: detail),
          ),
    ),
    foodBatchesControllerProvider(detail.id).overrideWith(
      (ref) =>
          StubFoodBatchesController(detail.id, batches ?? foodFixtureBatches),
    ),
    // Item history is filtered by the server (`foodItemId`, F12).
    foodAuditControllerProvider.overrideWith(
      (ref, itemId) => StubFoodAuditController([
        for (final entry in audit ?? foodFixtureAudit)
          if (itemId == null || entry.foodItemId == itemId) entry,
      ]),
    ),
    usableModulesProvider.overrideWithValue(usableModules),
  ];
}

/// Fails when on-screen text has been squeezed so narrow that it wraps a
/// letter or two per line, or is clipped to a sliver — the "every letter on
/// its own line" bug.
void expectNoSqueezedText(WidgetTester tester, {String reason = ''}) {
  for (final element in find.byType(RichText).evaluate()) {
    final paragraph = element.renderObject;
    if (paragraph is! RenderParagraph || !paragraph.hasSize) continue;
    final text = paragraph.text.toPlainText().trim();
    final length = text.runes.length;
    if (length < 4) continue;
    final size = paragraph.size;
    final plain = paragraph.text.toPlainText();
    final boxes = paragraph.getBoxesForSelection(
      TextSelection(baseOffset: 0, extentOffset: plain.length),
    );
    if (boxes.isEmpty) continue;
    final lines = boxes.map((box) => box.top.round()).toSet().length;
    final words = text.split(RegExp(r'\s+')).length;
    // A word broken across lines in a container only a letter or two
    // wide. (The test font draws every glyph 1em wide — about twice a real
    // font — so 3+ glyphs per line is still a readable word on device.)
    expect(
      lines >= 2 &&
          lines > words &&
          (length / lines < 3 ||
              (lines >= 4 && size.width < 3 * boxes.first.toRect().height)),
      isFalse,
      reason:
          '$reason "$text" wraps into $lines lines at '
          '${size.width.toStringAsFixed(1)}px',
    );
    if (length >= 6) {
      expect(
        size.width,
        greaterThanOrEqualTo(32),
        reason: '$reason "$text" is only ${size.width}px wide',
      );
    }
  }
}

/// Checks the current frame, then scrolls the main vertical scrollable a
/// few screens down and checks again, so lazily built slivers are covered.
Future<void> expectCleanWhileScrolling(
  WidgetTester tester, {
  required String reason,
  int pages = 3,
}) async {
  expect(tester.takeException(), isNull, reason: reason);
  expectNoSqueezedText(tester, reason: reason);
  for (var page = 0; page < pages; page++) {
    final scrollables = find.byWidgetPredicate(
      (widget) =>
          widget is Scrollable &&
          axisDirectionToAxis(widget.axisDirection) == Axis.vertical,
    );
    if (scrollables.evaluate().isEmpty) return;
    final state = tester.state<ScrollableState>(scrollables.first);
    final position = state.position;
    if (position.pixels >= position.maxScrollExtent) return;
    position.jumpTo(
      (position.pixels + position.viewportDimension * 0.8).clamp(
        0,
        position.maxScrollExtent,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull, reason: '$reason page $page');
    expectNoSqueezedText(tester, reason: '$reason page $page');
  }
}
