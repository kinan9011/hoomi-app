import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/expenses/data/cached_expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockExpensesRepository extends Mock implements ExpensesRepository {}

/// The wallet list is the module home: pull-to-refresh must reach the server
/// (wallets added by other household members), and the offline cache is only
/// a fallback.
void main() {
  late _MockExpensesRepository inner;
  late AppDatabase db;
  late CachedExpensesRepository cache;

  setUpAll(() {
    registerFallbackValue(
      const MoveTransactionsRequest(targetAccountId: 'fallback'),
    );
  });

  setUp(() {
    inner = _MockExpensesRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    cache = CachedExpensesRepository(
      inner: inner,
      db: db,
      activeGroupId: () => 1,
    );
  });

  tearDown(() async => db.close());

  test(
    'fetchAccounts hits the network even when a cached copy exists',
    () async {
      var calls = 0;
      when(
        () => inner.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {
        calls += 1;
        return calls == 1
            ? const [AccountOut(id: 'a1', name: 'Cash')]
            : const [
                AccountOut(id: 'a1', name: 'Cash'),
                AccountOut(id: 'a2', name: 'Added elsewhere'),
              ];
      });

      expect(await cache.fetchAccounts(), hasLength(1));
      final second = await cache.fetchAccounts();
      expect(second.map((a) => a.id), ['a1', 'a2']);
      expect(calls, 2);
    },
  );

  test('fetchAccounts serves the cached list when offline', () async {
    when(
      () => inner.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const [AccountOut(id: 'a1', name: 'Cash')]);
    await cache.fetchAccounts();

    when(
      () => inner.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NetworkException(message: 'offline'));
    final offline = await cache.fetchAccounts();
    expect(offline.single.name, 'Cash');
  });

  test('fetchAccounts rethrows when offline with nothing cached', () async {
    when(
      () => inner.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NetworkException(message: 'offline'));
    expect(cache.fetchAccounts(), throwsA(isA<NetworkException>()));
  });

  test('moveAccountTransactions invalidates cached wallet reads', () async {
    when(
      () => inner.fetchAccount('a1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const AccountOut(id: 'a1', name: 'Cash'));
    when(
      () => inner.moveAccountTransactions(
        'a1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    await cache.fetchAccount('a1');
    expect(await db.select(db.cachedEntities).get(), isNotEmpty);

    await cache.moveAccountTransactions(
      'a1',
      const MoveTransactionsRequest(targetAccountId: 'a2'),
    );
    expect(await db.select(db.cachedEntities).get(), isEmpty);
  });
}
