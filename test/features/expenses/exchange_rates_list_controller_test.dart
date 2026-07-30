import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/exchange_rates_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  ExchangeRateOut _rate({
    required String from,
    required String to,
    String rate = '10800000000',
    bool isCustom = false,
  }) {
    return ExchangeRateOut(
      fromCurrency: from,
      toCurrency: to,
      rate: rate,
      sourceName: 'ECB',
      fetchedAtMs: 1700000000000,
      isCustom: isCustom,
    );
  }

  group('ExchangeRatesListState', () {
    test('initial has empty list + initial status', () {
      const s = ExchangeRatesListState.initial();
      expect(s.status, ExchangeRatesListStatus.initial);
      expect(s.rates, isEmpty);
      expect(s.error, isNull);
      expect(s.lastRefreshed, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = ExchangeRatesListState.initial();
      final next = s.copyWith(status: ExchangeRatesListStatus.loading);
      expect(next.status, ExchangeRatesListStatus.loading);
      expect(next.rates, s.rates);
    });

    test('copyWith clearError wipes error', () {
      final s = const ExchangeRatesListState.initial().copyWith(
        status: ExchangeRatesListStatus.error,
        error: 'boom',
      );
      expect(s.error, 'boom');
      final cleared = s.copyWith(clearError: true);
      expect(cleared.error, isNull);
    });
  });

  group('ExchangeRatesListController.setCustom delegates to repository', () {
    test('returns + replaces matching pair in state', () async {
      final seed = <ExchangeRateOut>[
        _rate(from: 'EUR', to: 'USD'),
        _rate(from: 'GBP', to: 'USD'),
      ];
      final repo = _FakeRepo(seedRates: seed);
      final controller = ExchangeRatesListController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      expect(controller.state.rates, hasLength(2));
      final updated = await controller.setCustom(
        'EUR',
        'USD',
        const SetExchangeRateRequest(rate: '10900000000'),
      );
      expect(updated.isCustom, true);
      final eurUsd = controller.state.rates.firstWhere(
        (r) => r.fromCurrency == 'EUR' && r.toCurrency == 'USD',
      );
      expect(eurUsd.rate, '10900000000');
      expect(eurUsd.isCustom, true);
    });

    test('appends new pair when not previously present', () async {
      final repo = _FakeRepo(seedRates: const <ExchangeRateOut>[]);
      final controller = ExchangeRatesListController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      await controller.setCustom(
        'USD',
        'JPY',
        const SetExchangeRateRequest(rate: '150000000000'),
      );
      expect(controller.state.rates, hasLength(1));
      expect(controller.state.rates.first.fromCurrency, 'USD');
      expect(controller.state.rates.first.toCurrency, 'JPY');
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo({List<ExchangeRateOut> seedRates = const []}) : super(Dio()) {
    _seed.addAll(seedRates);
  }

  final List<ExchangeRateOut> _seed = <ExchangeRateOut>[];

  @override
  Future<List<ExchangeRateOut>> fetchExchangeRates({
    CancelToken? cancelToken,
  }) async {
    return List<ExchangeRateOut>.unmodifiable(_seed);
  }

  @override
  Future<ExchangeRateOut> setCustomExchangeRate(
    String from,
    String to,
    SetExchangeRateRequest request, {
    CancelToken? cancelToken,
  }) async {
    return ExchangeRateOut(
      fromCurrency: from,
      toCurrency: to,
      rate: request.rate,
      sourceName: 'manual',
      fetchedAtMs: 1700000000000,
      isCustom: true,
    );
  }
}
