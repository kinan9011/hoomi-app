import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/utils/calendar_days.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/food/data/food_overview_data.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/dashboard/pantry/pantry_food_warnings_widget.dart';
import 'package:hoomi_app/features/dashboard/pantry/pantry_recent_food_section.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

FoodItemOut _food(
  String id, {
  String? name,
  DateTime? expiry,
  DateTime? createdAt,
  DateTime? consumedAt,
  List<FoodWarningOut> warnings = const [],
}) {
  return FoodItemOut(
    id: id,
    name: name ?? 'Food $id',
    description: '',
    unit: PantryUnit.piece,
    expiryDate: expiry,
    lowStockThreshold: 0,
    barcode: '',
    notes: '',
    icon: '',
    imageURL: '',
    createdAt: createdAt,
    consumedAt: consumedAt,
    warnings: warnings,
  );
}

FoodWarningOut _warning(String id, String warningId, String title) =>
    FoodWarningOut(id: id, warningId: warningId, title: title, detailUrl: '');

Widget _app(
  Widget child, {
  required List<Override> overrides,
  Locale locale = const Locale('en'),
  double textScale = 1,
}) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ),
      GoRoute(
        path: '/pantry/food',
        builder: (context, state) => const Text('route:/pantry/food'),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const Text('route:/pantry/food/new'),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                Text('route:/pantry/food/${state.pathParameters['id']}'),
          ),
        ],
      ),
      GoRoute(
        path: '/recipes',
        builder: (context, state) => const Text('route:/recipes'),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const Text('route:/recipes/new'),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                Text('route:/recipes/${state.pathParameters['id']}'),
          ),
        ],
      ),
    ],
  );
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp.router(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
    ),
  );
}

/// Server stand-in for `GET /food/items` (D8 filters) and `/food/warnings`.
class _FakeFoodRepository extends Fake implements FoodRepository {
  _FakeFoodRepository(this.items);

  final List<FoodItemOut> items;
  final queries = <FoodItemQuery>[];

  @override
  Future<FoodItemPaginatedResult> fetchFoodItems(
    FoodItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    queries.add(query);
    final now = DateTime.now();
    var rows = items.where((i) => i.consumedAt == null).where((i) {
      final days = i.expiryDate == null
          ? null
          : daysUntilExpiry(i.expiryDate!, now);
      if (query.expired == true) return days != null && days <= 0;
      final within = query.expiresWithinDays;
      if (within != null) return days != null && days > 0 && days <= within;
      return true;
    }).toList();
    if (query.sort == FoodItemQuery.sortByCreatedAt) {
      rows = recentFoodItems(rows, limit: rows.length);
    }
    return FoodItemPaginatedResult(
      items: rows.take(query.limit ?? rows.length).toList(),
      total: rows.length,
    );
  }

  @override
  Future<List<FoodWarningOut>> fetchSafetyAlerts({
    CancelToken? cancelToken,
  }) async => foodWarnings(items);
}

List<Override> _food$(List<FoodItemOut> items, [_FakeFoodRepository? repo]) => [
  foodRepositoryProvider.overrideWithValue(repo ?? _FakeFoodRepository(items)),
  wsEventStreamProvider.overrideWith((ref) => const Stream.empty()),
];

void main() {
  group('daysUntilExpiry (local calendar days)', () {
    test('ignores the time of day', () {
      final lateEvening = DateTime(2026, 10, 12, 23, 59);
      final earlyMorning = DateTime(2026, 10, 12, 0, 1);
      final expiry = DateTime.parse('2026-10-19'); // date-only wire value
      expect(daysUntilExpiry(expiry, lateEvening), 7);
      expect(daysUntilExpiry(expiry, earlyMorning), 7);
    });

    test('reads a UTC-midnight timestamp as its calendar date', () {
      final now = DateTime(2026, 10, 12, 23, 30);
      expect(daysUntilExpiry(DateTime.utc(2026, 10, 12), now), 0);
      expect(daysUntilExpiry(DateTime.utc(2026, 10, 13), now), 1);
      expect(daysUntilExpiry(DateTime.utc(2026, 10, 11), now), -1);
    });

    test('counts across a month and DST boundary', () {
      final now = DateTime(2026, 3, 25, 12);
      expect(daysUntilExpiry(DateTime.parse('2026-04-01'), now), 7);
    });
  });

  group('food selectors', () {
    test('expiringFoodItems keeps expired..7 days, soonest first, max 3', () {
      final now = DateTime(2026, 10, 12, 18);
      final items = [
        _food('in8', expiry: DateTime(2026, 10, 20)),
        _food('in7', expiry: DateTime(2026, 10, 19)),
        _food('none'),
        _food('today', expiry: DateTime(2026, 10, 12)),
        _food(
          'eaten',
          expiry: DateTime(2026, 10, 10),
          consumedAt: DateTime(2026, 10, 11),
        ),
        _food('expired', expiry: DateTime(2026, 10, 1)),
      ];
      expect(expiringFoodItems(items, now).map((i) => i.id), [
        'expired',
        'today',
        'in7',
      ]);
      expect(expiringFoodItems(items, now, limit: 10).length, 3);
    });

    test('recentFoodItems sorts newest first', () {
      final items = [
        _food('old', createdAt: DateTime.utc(2026, 1, 1)),
        _food('new', createdAt: DateTime.utc(2026, 10, 1)),
        _food('mid', createdAt: DateTime.utc(2026, 5, 1)),
      ];
      expect(recentFoodItems(items).map((i) => i.id), ['new', 'mid', 'old']);
    });

    test('foodWarnings lists a recall shared by two items once', () {
      final items = [
        _food('a', warnings: [_warning('w1', 'recall-1', 'Recall A')]),
        _food('b', warnings: [_warning('w2', 'recall-1', 'Recall A')]),
        _food('c', warnings: [_warning('w3', 'recall-2', 'Recall B')]),
      ];
      expect(foodWarnings(items).map((w) => w.title), ['Recall A', 'Recall B']);
    });
  });

  group('PantryFoodWarningsWidget', () {
    testWidgets('caps the banner at three and links to the rest', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          const PantryFoodWarningsWidget(),
          overrides: [
            ..._food$([
              for (var i = 0; i < 4; i++)
                _food(
                  '$i',
                  warnings: [_warning('w$i', 'recall-$i', 'Recall $i')],
                ),
            ]),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Recall 2'), findsOneWidget);
      expect(find.text('Recall 3'), findsNothing);
      expect(find.text('View all (4)'), findsOneWidget);
    });

    testWidgets('renders nothing without warnings', (tester) async {
      await tester.pumpWidget(
        _app(
          const PantryFoodWarningsWidget(),
          overrides: [
            ..._food$([_food('a')]),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Safety Warning'), findsNothing);
    });
  });

  group('PantryRecentFoodSection', () {
    testWidgets('shows newest items first, not the alphabetical first page', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          const PantryRecentFoodSection(),
          overrides: [
            ..._food$([
              _food('a', name: 'Apples', createdAt: DateTime.utc(2025)),
              _food('z', name: 'Zucchini', createdAt: DateTime.utc(2026, 10)),
            ]),
          ],
        ),
      );
      await tester.pumpAndSettle();
      final zucchini = tester.getTopLeft(find.text('Zucchini')).dy;
      final apples = tester.getTopLeft(find.text('Apples')).dy;
      expect(zucchini, lessThan(apples));
    });
  });
}
