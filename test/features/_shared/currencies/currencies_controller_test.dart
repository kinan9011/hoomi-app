import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:logger/logger.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockRepo extends Mock implements SettingsRepository {}

class _MockPrefs extends Mock implements SharedPreferences {}

void main() {
  setUpAll(() {
    registerFallbackValue('');
  });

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

  void silenceLogger() {
    final original = Logger.level;
    Logger.level = Level.off;
    addTearDown(() => Logger.level = original);
  }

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

  test('hydrateFromCache swallows malformed JSON', () async {
    silenceLogger();
    await prefs.setString('currencies_cache_v1', '{not json');

    final ctl = CurrenciesController(repository: repo, prefs: prefs)
      ..hydrateFromCache();

    expect(ctl.state, isEmpty);
  });

  test('hydrateFromCache ignores valid JSON that is not a List', () async {
    await prefs.setString('currencies_cache_v1', '{"foo":"bar"}');

    final ctl = CurrenciesController(repository: repo, prefs: prefs)
      ..hydrateFromCache();

    expect(ctl.state, isEmpty);
  });

  test('hydrateFromCache filters non-Map entries from List', () async {
    await prefs.setString(
      'currencies_cache_v1',
      '[{"code":"USD","name":"US Dollar","symbol":"\$"},"bad",null,42]',
    );

    final ctl = CurrenciesController(repository: repo, prefs: prefs)
      ..hydrateFromCache();

    expect(ctl.state, hasLength(1));
    expect(ctl.state.first.code, 'USD');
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

  test('refresh called twice preserves state across calls', () async {
    when(() => repo.fetchCurrencies()).thenAnswer((_) async => [usd(), eur()]);

    final ctl = CurrenciesController(repository: repo, prefs: prefs);

    expect(await ctl.refresh(), isTrue);
    expect(ctl.state, hasLength(2));

    expect(await ctl.refresh(), isTrue);
    expect(ctl.state, hasLength(2));
    expect(ctl.state.first.code, 'USD');
    expect(ctl.state.last.code, 'EUR');
  });

  test('refresh failure leaves state untouched and returns false', () async {
    silenceLogger();
    when(() => repo.fetchCurrencies()).thenThrow(Exception('boom'));
    final ctl = CurrenciesController(repository: repo, prefs: prefs);
    final ok = await ctl.refresh();
    expect(ok, isFalse);
    expect(ctl.state, isEmpty);
  });

  // A failed cache write used to return false, which kept the bootstrap gate
  // closed forever even though the list was already fetched.
  test('refresh succeeds when setString returns false', () async {
    final mockPrefs = _MockPrefs();
    when(() => mockPrefs.getString(any())).thenReturn(null);
    when(
      () => mockPrefs.setString(any(), any()),
    ).thenAnswer((_) async => false);
    when(() => repo.fetchCurrencies()).thenAnswer((_) async => [usd()]);

    final ctl = CurrenciesController(repository: repo, prefs: mockPrefs);
    final ok = await ctl.refresh();

    expect(ok, isTrue);
    expect(ctl.state, [usd()]);
    verify(() => mockPrefs.setString('currencies_cache_v1', any())).called(1);
  });

  test('refresh succeeds when setString throws', () async {
    silenceLogger();
    final mockPrefs = _MockPrefs();
    when(() => mockPrefs.getString(any())).thenReturn(null);
    when(
      () => mockPrefs.setString(any(), any()),
    ).thenThrow(Exception('disk full'));
    when(() => repo.fetchCurrencies()).thenAnswer((_) async => [usd()]);

    final ctl = CurrenciesController(repository: repo, prefs: mockPrefs);
    final ok = await ctl.refresh();

    expect(ok, isTrue);
    expect(ctl.state, [usd()]);
  });

  test('refresh treats an empty list as failure (gate would loop)', () async {
    when(() => repo.fetchCurrencies()).thenAnswer((_) async => const []);
    final ctl = CurrenciesController(repository: repo, prefs: prefs);

    expect(await ctl.refresh(), isFalse);
    expect(prefs.getString('currencies_cache_v1'), isNull);
  });
}
