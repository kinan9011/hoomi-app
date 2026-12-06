import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transactions_map_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_map_view.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expenses_location_map_picker_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

class _TestMapController extends TransactionsMapController {
  _TestMapController({required super.repository, required super.cancelToken})
    : super(query: const <String, dynamic>{});

  void markLoaded() {
    state = const TransactionsMapState(
      status: TransactionsMapStatus.loaded,
      points: <TransactionMapPoint>[],
      error: null,
    );
  }
}

ThemeData _testTheme() {
  return ThemeData(
    extensions: <ThemeExtension<dynamic>>[
      HoomiColors(
        bg: Colors.white,
        bgRaised: Colors.white,
        surface: Colors.white,
        surfaceAlt: Colors.grey.shade100,
        ink: Colors.black,
        inkSoft: Colors.grey.shade700,
        inkMuted: Colors.grey.shade500,
        hairline: Colors.grey.shade300,
        hairlineSoft: Colors.grey.shade200,
        accent: Colors.blue,
        accentSoft: Colors.blue.shade50,
        accentInk: Colors.white,
        accentDeep: Colors.blue.shade700,
        success: Colors.green,
        warning: Colors.orange,
        danger: Colors.red,
        info: Colors.blue,
      ),
    ],
  );
}

void main() {
  late _MockRepo repo;

  setUpAll(() {
    registerFallbackValue(<String, dynamic>{});
    registerFallbackValue(CancelToken());
  });

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.fetchTransactionsMap(
        query: any(named: 'query'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => <TransactionMapPoint>[]);
    when(
      () => repo.fetchMapTile(
        any(),
        any(),
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => <int>[]);
  });

  testWidgets('tap map enables Confirm and pops with picked coords', (
    tester,
  ) async {
    final pickerResult = Completer<Object?>();

    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: Center(
              child: Builder(
                builder: (innerContext) => ElevatedButton(
                  onPressed: () {
                    GoRouter.of(innerContext).push<Object?>('/picker').then((
                      result,
                    ) {
                      if (!pickerResult.isCompleted) {
                        pickerResult.complete(result);
                      }
                    });
                  },
                  child: const Text('open picker'),
                ),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/picker',
          builder: (context, state) => const ExpensesLocationMapPickerScreen(
            initialLat: 52.52,
            initialLng: 13.405,
          ),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          expensesRepositoryProvider.overrideWithValue(repo),
          transactionsMapControllerProvider('').overrideWith((ref) {
            final controller = _TestMapController(
              repository: repo,
              cancelToken: CancelToken(),
            );
            controller.markLoaded();
            return controller;
          }),
        ],
        child: MaterialApp.router(
          theme: _testTheme(),
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );

    await tester.tap(find.text('open picker'));
    await tester.pumpAndSettle();

    final confirmFinder = find.widgetWithIcon(HButton, Icons.check);
    expect(confirmFinder, findsOneWidget);
    expect(tester.widget<HButton>(confirmFinder).onPressed, isNull);

    await tester.tapAt(const Offset(400, 200));
    await tester.pump();

    expect(tester.widget<HButton>(confirmFinder).onPressed, isNotNull);

    await tester.tap(confirmFinder);
    await tester.pumpAndSettle();

    expect(pickerResult.isCompleted, isTrue);
    final result = await pickerResult.future;
    expect(result, isNotNull);
    final rec = result as MapLatLng;
    expect(rec.lat.isFinite, isTrue);
    expect(rec.lng.isFinite, isTrue);
    expect(confirmFinder, findsNothing);
  });
}
