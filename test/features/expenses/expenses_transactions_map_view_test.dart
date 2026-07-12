// Phase 111 — UI-16 transactions map view smoke test.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_map_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('renders empty state when no points', (tester) async {
    final repo = _StubRepo(points: const <TransactionMapPoint>[]);
    await tester.pumpWidget(
      _wrap(
        const ExpensesTransactionsMapView(),
        [
          expensesRepositoryProvider.overrideWithValue(repo),
        ],
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.textContaining('No geolocated'), findsWidgets);
  });

  testWidgets('renders points list when loaded', (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const pts = <TransactionMapPoint>[
      TransactionMapPoint(
        id: 't1',
        geoLatitude: 52.5,
        geoLongitude: 13.4,
        amount: '12.50',
        categoryName: 'Food',
      ),
    ];
    final repo = _StubRepo(points: pts);
    await tester.pumpWidget(
      _wrap(
        const ExpensesTransactionsMapView(),
        [
          expensesRepositoryProvider.overrideWithValue(repo),
        ],
      ),
    );
    // First pump: initial frame. Then loop until the points list text
    // appears (or we hit a sane timeout).
    var found = false;
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      if (find.textContaining('52.50000').evaluate().isNotEmpty) {
        found = true;
        break;
      }
    }
    expect(found, isTrue, reason: 'lat/lng text never appeared');
    expect(find.textContaining('52.50000'), findsOneWidget);
    expect(find.textContaining('13.40000'), findsOneWidget);
  });
}

class _StubRepo extends ExpensesRepository {
  _StubRepo({this.points = const <TransactionMapPoint>[]}) : super(Dio());
  final List<TransactionMapPoint> points;
  @override
  Future<List<TransactionMapPoint>> fetchTransactionsMap({
    Map<String, dynamic>? query,
    CancelToken? cancelToken,
  }) async =>
      points;
  @override
  Future<List<int>> fetchMapTile(
    String provider,
    int z,
    int x,
    int y, {
    CancelToken? cancelToken,
  }) async =>
      <int>[];
}