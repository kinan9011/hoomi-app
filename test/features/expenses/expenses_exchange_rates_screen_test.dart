import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/exchange_rate_history_controller.dart';
import 'package:hoomi_app/features/expenses/data/exchange_rates_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_exchange_rates_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  ExchangeRateOut rate({
    required String from,
    required String to,
    String rate = '10800000000',
    bool isCustom = false,
    String source = 'ECB',
  }) {
    return ExchangeRateOut(
      fromCurrency: from,
      toCurrency: to,
      rate: rate,
      sourceName: source,
      fetchedAtMs: 1700000000000,
      isCustom: isCustom,
    );
  }

  Widget wrap(Widget child, List<Override> overrides) {
    return ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: child,
      ),
    );
  }

  group('rateTitle', () {
    for (final (dir, expected) in [
      (TextDirection.ltr, 'EUR → USD'),
      (TextDirection.rtl, 'EUR\u200F ← \u200FUSD'),
    ]) {
      testWidgets('arrow follows the reading direction (${dir.name})', (
        tester,
      ) async {
        late String title;
        await tester.pumpWidget(
          Directionality(
            textDirection: dir,
            child: Builder(
              builder: (context) {
                title = rateTitle(context, 'EUR', 'USD');
                return const SizedBox();
              },
            ),
          ),
        );
        expect(title, expected);
      });
    }
  });

  group('ExpensesExchangeRatesScreen', () {
    testWidgets('renders rows from state', (tester) async {
      final state = ExchangeRatesListState(
        status: ExchangeRatesListStatus.loaded,
        rates: [
          rate(from: 'EUR', to: 'USD'),
          rate(from: 'GBP', to: 'USD', isCustom: true, source: 'manual'),
        ],
        refreshResults: const [],
      );
      await tester.pumpWidget(
        wrap(const ExpensesExchangeRatesScreen(), [
          exchangeRatesListControllerProvider.overrideWith(
            (ref) => _FakeRatesController(state),
          ),
          exchangeRateHistoryControllerProvider(
            _defaultQuery,
          ).overrideWith((ref) => _FakeHistoryController()),
        ]),
      );
      await tester.pump();
      expect(find.text('EUR → USD'), findsOneWidget);
      expect(find.text('GBP → USD'), findsOneWidget);
    });

    testWidgets('renders empty state when no rates', (tester) async {
      const state = ExchangeRatesListState(
        status: ExchangeRatesListStatus.loaded,
        rates: [],
        refreshResults: [],
      );
      await tester.pumpWidget(
        wrap(const ExpensesExchangeRatesScreen(), [
          exchangeRatesListControllerProvider.overrideWith(
            (ref) => _FakeRatesController(state),
          ),
          exchangeRateHistoryControllerProvider(
            _defaultQuery,
          ).overrideWith((ref) => _FakeHistoryController()),
        ]),
      );
      await tester.pump();
      expect(find.text('No exchange rates yet'), findsOneWidget);
      expect(find.byIcon(Icons.swap_horiz), findsOneWidget);
    });
  });
}

const _defaultQuery = ExchangeRateHistoryQuery(
  fromCurrency: 'EUR',
  toCurrency: 'USD',
  range: ExchangeRateHistoryRange.d7,
);

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());
}

class _FakeRatesController extends ExchangeRatesListController {
  _FakeRatesController(this._initial)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = _initial;
  }

  final ExchangeRatesListState _initial;

  @override
  Future<void> load() async {}
}

class _FakeHistoryController extends ExchangeRateHistoryController {
  _FakeHistoryController()
    : super(
        repository: _FakeRepo(),
        query: _defaultQuery,
        cancelToken: CancelToken(),
      );

  @override
  Future<void> load() async {}
}
