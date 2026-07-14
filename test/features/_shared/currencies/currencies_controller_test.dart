import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements SettingsRepository {}

void main() {
  late SharedPreferences prefs;
  late _MockRepo repo;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = _MockRepo();
  });

  CurrencyDto usd() =>
      const CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$');
  CurrencyDto eur() =>
      const CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€');

  test('hydrateFromCache seeds state from cached JSON', () async {
    await prefs.setString(
      'currencies_cache_v1',
      '[{"code":"USD","name":"US Dollar","symbol":"\$"},'
      '{"code":"EUR","name":"Euro","symbol":"€"}]',
    );

    final ctl = CurrenciesController(repository: repo, prefs: prefs)
      ..hydrateFromCache();

    expect(ctl.state, hasLength(2));
    expect(ctl.state.first.code, 'USD');
    expect(ctl.state.last.symbol, '€');
  });

  test('refresh success updates state and writes to cache', () async {
    when(() => repo.fetchCurrencies()).thenAnswer((_) async => [usd(), eur()]);

    final ctl = CurrenciesController(repository: repo, prefs: prefs);
    final ok = await ctl.refresh();

    expect(ok, isTrue);
    expect(ctl.state, hasLength(2));
    final cached = prefs.getString('currencies_cache_v1');
    expect(cached, isNotNull);
    expect(cached, contains('"USD"'));
  });

  test('refresh failure leaves state untouched and returns false', () async {
    when(() => repo.fetchCurrencies()).thenThrow(Exception('boom'));
    final ctl = CurrenciesController(repository: repo, prefs: prefs);
    final ok = await ctl.refresh();
    expect(ok, isFalse);
    expect(ctl.state, isEmpty);
  });
}
