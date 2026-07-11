import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/exchange_rate_history_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('ExchangeRateHistoryController', () {
    test('initial has empty history + initial status', () {
      final controller = ExchangeRateHistoryController(
        repository: _FakeRepo(),
        query: const ExchangeRateHistoryQuery(
          fromCurrency: 'EUR',
          toCurrency: 'USD',
        ),
        cancelToken: CancelToken(),
      );
      expect(controller.state.status, ExchangeRateHistoryStatus.initial);
      expect(controller.state.history, isEmpty);
    });

    test('load() delegates to repository.fetchExchangeRateHistory', () async {
      final repo = _FakeRepo(
        seeded: [
          RateHistoryOut(
            id: 'h1',
            rate: '10800000000',
            sourceName: 'ECB',
            fetchedAtMs: '1700000000000',
            deltaPct: 0,
          ),
        ],
      );
      final controller = ExchangeRateHistoryController(
        repository: repo,
        query: const ExchangeRateHistoryQuery(
          fromCurrency: 'EUR',
          toCurrency: 'USD',
          range: ExchangeRateHistoryRange.d7,
        ),
        cancelToken: CancelToken(),
      );
      await controller.load();
      expect(controller.state.status, ExchangeRateHistoryStatus.loaded);
      expect(controller.state.history, hasLength(1));
      expect(controller.state.history.first.id, 'h1');
      expect(repo.lastQuery?.fromCurrency, 'EUR');
      expect(repo.lastQuery?.range, ExchangeRateHistoryRange.d7);
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo({List<RateHistoryOut> seeded = const []}) : super(Dio()) {
    _seed.addAll(seeded);
  }

  final List<RateHistoryOut> _seed = <RateHistoryOut>[];
  ExchangeRateHistoryQuery? lastQuery;

  @override
  Future<List<RateHistoryOut>> fetchExchangeRateHistory(
    ExchangeRateHistoryQuery query, {
    CancelToken? cancelToken,
  }) async {
    lastQuery = query;
    return List<RateHistoryOut>.unmodifiable(_seed);
  }
}
