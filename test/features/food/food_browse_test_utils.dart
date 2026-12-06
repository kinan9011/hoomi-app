import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';

import '../../helpers/screen_matrix.dart';

/// Locale/text-scale points for the food browse layout matrix: EN@1x, DE@2x
/// (longest words), AR@1x and AR@2x (RTL).
const kFoodBrowseLocales = <MatrixLocale>[
  kMatrixLocaleEn,
  MatrixLocale(Locale('de'), 2.0),
  MatrixLocale(Locale('ar'), 1.0),
  kMatrixLocaleArScaled,
];

/// Phone, large phone, small tablet, desktop.
const kFoodBrowseWidths = <double>[320, 390, 600, 1024];

DateTime _day(int offset) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day + offset);
}

FoodItemOut foodFixture({
  required String id,
  String name = 'Milk',
  int? expiresInDays,
  num quantity = 2,
  String? category = 'Dairy',
  String? location = 'Fridge',
  String icon = '',
  num? price = 3.5,
  List<FoodWarningOut> warnings = const <FoodWarningOut>[],
  DateTime? createdAt,
}) {
  return FoodItemOut(
    id: id,
    name: name,
    description: '',
    quantity: quantity,
    unit: PantryUnit.liter,
    expiryDate: expiresInDays == null ? null : _day(expiresInDays),
    lowStockThreshold: 1,
    price: price,
    barcode: '',
    notes: '',
    icon: icon,
    imageURL: '',
    createdAt: createdAt ?? DateTime(2026, 5, 1),
    category: category == null
        ? null
        : FoodCategoryOut(
            id: 'cat-$category',
            name: category,
            description: '',
            itemCount: 1,
          ),
    location: location == null
        ? null
        : FoodLocationSummary(
            id: 'loc-$location',
            name: location,
            description: '',
          ),
    warnings: warnings,
  );
}

/// Items with long German-style words to provoke narrow wrapping.
final kFoodBrowseFixtures = <FoodItemOut>[
  foodFixture(
    id: 'food-1',
    name: 'Vollmilch',
    expiresInDays: 2,
    icon: '🥛',
    category: 'Milchprodukte',
    location: 'Kühlschrank',
  ),
  foodFixture(
    id: 'food-2',
    name: 'Rindfleischetikettierungsüberwachungsaufgaben Spezialpackung',
    expiresInDays: -3,
    quantity: 12.5,
    category: 'Fleischwarenabteilung und Wurstwaren',
    location: 'Gefrierschrankschublade unten links',
    price: 1234.56,
    warnings: const [
      FoodWarningOut(
        id: 'w-1',
        warningId: 'w-1',
        title: 'Rückruf: Listerien in Rindfleischprodukten nachgewiesen',
        detailUrl: '',
      ),
    ],
  ),
  foodFixture(
    id: 'food-3',
    name: 'Canned Beans',
    expiresInDays: 180,
    quantity: 6,
    category: null,
    location: null,
    price: null,
  ),
  foodFixture(id: 'food-4', name: 'Bread', category: 'Bakery'),
];

final _stubRepo = FoodRepository(Dio());

/// Seeds [FoodController] state directly; never touches the network.
class FakeFoodController extends FoodController {
  FakeFoodController({
    List<FoodItemOut>? items,
    FoodStatus status = FoodStatus.loaded,
    FoodItemQuery query = const FoodItemQuery(),
    this.failMutations = false,
  }) : super(repository: _stubRepo, cancelToken: CancelToken()) {
    final seeded = items ?? kFoodBrowseFixtures;
    state = const FoodState.initial().copyWith(
      items: seeded,
      total: seeded.length,
      status: status,
      query: query,
    );
  }

  final bool failMutations;
  final List<FoodItemQuery> appliedQueries = <FoodItemQuery>[];
  final List<String> searches = <String>[];

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}

  @override
  Future<void> loadMore() async {}

  @override
  void setSearch(String term) => searches.add(term);

  @override
  Future<void> applyFilters({
    String? categoryId,
    String? locationId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    int? limit,
  }) async {
    final query = state.query.copyWith(
      categoryId: categoryId,
      locationId: locationId,
      expired: expired,
      expiringSoon: expiringSoon,
      lowStock: lowStock,
    );
    appliedQueries.add(query);
    state = state.copyWith(query: query);
  }

  @override
  Future<void> setSort(String? sort, {String? order}) async {
    final query = state.query.copyWith(sort: sort, order: order);
    appliedQueries.add(query);
    state = state.copyWith(query: query);
  }

  @override
  Future<void> setExpiresWithinDays(int? days) async {
    final query = state.query.copyWith(expiresWithinDays: days);
    appliedQueries.add(query);
    state = state.copyWith(query: query);
  }

  @override
  Future<void> markConsumed(String id) async {
    // Like the real controller: rethrows on failure, drops the item on success.
    if (failMutations) throw StateError('mutation failed');
    state = state.copyWith(
      items: state.items.where((i) => i.id != id).toList(),
      total: state.total - 1,
    );
  }

  @override
  Future<void> deleteItem(String id) => markConsumed(id);
}

/// Fails when a [Text] got so narrow that it wraps (nearly) one letter per
/// line, or is squeezed to a couple of characters — the "every letter on its
/// own line" bug class. Overflow is caught separately via takeException.
void expectNoNarrowText(WidgetTester tester, {String reason = ''}) {
  final offenders = <String>[];
  for (final element in find.byType(RichText).evaluate()) {
    final render = element.renderObject;
    if (render is! RenderParagraph || !render.hasSize) continue;
    final plain = render.text.toPlainText().trim();
    final length = plain.runes.length;
    if (length < 4) continue;

    final painter = TextPainter(
      text: render.text,
      textDirection: render.textDirection,
      textScaler: render.textScaler,
      maxLines: 1,
    )..layout();
    final lineHeight = painter.height;
    final naturalWidth = painter.width;
    painter.dispose();

    final averageChar = naturalWidth / length;
    final width = render.size.width;
    final wrapped = render.size.height > lineHeight * 1.6;
    final squeezed = width < averageChar * 3 && naturalWidth > width + 1;
    if ((wrapped && width < averageChar * 6) || squeezed) {
      offenders.add(
        '"$plain" (${width.toStringAsFixed(1)}px wide, '
        '${(render.size.height / lineHeight).round()} lines, '
        '${averageChar.toStringAsFixed(1)}px/char)',
      );
    }
  }
  expect(offenders, isEmpty, reason: reason);
}

/// Pumps [screenBuilder] across [kFoodBrowseWidths] x [kFoodBrowseLocales]
/// and asserts no exception (overflow) and no letter-per-line text.
Future<void> pumpFoodBrowseMatrix(
  WidgetTester tester, {
  required Widget Function() screenBuilder,
  required List<Override> overrides,
  Future<void> Function()? afterPump,
  List<double> widths = kFoodBrowseWidths,
  List<MatrixLocale> locales = kFoodBrowseLocales,
}) async {
  for (final width in widths) {
    for (final locale in locales) {
      await pumpScreenAt(
        tester,
        screenBuilder: screenBuilder,
        overrides: overrides,
        width: width,
        locale: locale,
      );
      if (afterPump != null) await afterPump();
      final reason = 'width=$width locale=$locale';
      expect(tester.takeException(), isNull, reason: reason);
      expectNoNarrowText(tester, reason: reason);
    }
  }
}

/// Like `pumpScreenAt`, but with a custom [location] (query parameters) and
/// [brightness]; the screen is mounted at `/root`, anything else lands on a
/// blank catch-all page so navigation can be asserted via the router.
Future<GoRouter> pumpFoodScreen(
  WidgetTester tester, {
  required Widget Function() screenBuilder,
  required List<Override> overrides,
  String location = '/root',
  double width = 390,
  double height = 844,
  MatrixLocale locale = kMatrixLocaleEn,
  Brightness brightness = Brightness.light,
  ValueChanged<Uri>? onNavigated,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(path: '/root', builder: (context, state) => screenBuilder()),
      GoRoute(
        path: '/:rest(.*)',
        builder: (context, state) {
          onNavigated?.call(state.uri);
          return const Scaffold(body: SizedBox.shrink());
        },
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: brightness,
        ),
        locale: locale.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(locale.textScale)),
          child: child!,
        ),
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}
