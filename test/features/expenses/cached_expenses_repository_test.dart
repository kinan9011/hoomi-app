import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/expenses/data/cached_expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:mocktail/mocktail.dart';

class _MockExpensesRepository extends Mock implements ExpensesRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const AccountCreate(name: 'fb', accountType: 'cash'));
    registerFallbackValue(const AccountUpdate());
  });

  late _MockExpensesRepository inner;
  late AppDatabase db;
  late CachedExpensesRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockExpensesRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedExpensesRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  AccountOut sampleAccount({String id = 'acc-1'}) {
    return AccountOut(id: id, name: 'Checking', accountType: 'bank');
  }

  CategoryOut sampleCategory({String id = 'cat-1'}) {
    return CategoryOut(id: id, name: 'Food');
  }

  TransactionOut sampleTransaction({String id = 'tx-1'}) {
    return TransactionOut(
      id: id,
      type: TransactionType.expense,
      accountId: 'acc-1',
      amount: '10.00',
    );
  }

  group('fetchAccount', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchAccount(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleAccount());

      final result = await cache.fetchAccount('acc-1');
      expect(result.id, 'acc-1');
      verify(
        () => inner.fetchAccount(any(), cancelToken: any(named: 'cancelToken')),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(
        rows.where((r) => r.entityType == 'expenses_account'),
        hasLength(1),
      );
    });

    test('cache hit returns cached value without network round-trip', () async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:expenses_account:acc-1',
              groupId: 1,
              entityType: 'expenses_account',
              entityId: 'acc-1',
              payloadJson:
                  '{"id":"acc-1","name":"Cached","accountType":"bank"}',
              updatedAt: 1700000000000,
            ),
          );
      when(
        () => inner.fetchAccount(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleAccount());

      final result = await cache.fetchAccount('acc-1');
      expect(result.name, 'Cached');

      await Future<void>.delayed(const Duration(milliseconds: 10));
    });
  });

  group('fetchAccounts', () {
    test('cache miss falls through to network and writes list cache', () async {
      when(
        () => inner.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleAccount()]);

      final result = await cache.fetchAccounts();
      expect(result, hasLength(1));
      final rows = await db.select(db.cachedEntities).get();
      expect(
        rows.where((r) => r.entityType == 'expenses_accounts'),
        isNotEmpty,
      );
    });
  });

  group('fetchCategories', () {
    test('cache miss falls through to network and writes cache', () async {
      when(
        () => inner.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleCategory()]);

      final result = await cache.fetchCategories();
      expect(result, hasLength(1));
      final rows = await db.select(db.cachedEntities).get();
      expect(
        rows.where((r) => r.entityType == 'expenses_categories'),
        isNotEmpty,
      );
    });
  });

  group('fetchTransactions', () {
    setUp(() {
      registerFallbackValue(TransactionQuery.empty());
    });

    test('cache miss falls through to network and writes list cache', () async {
      when(
        () => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TransactionListOut(transactions: [sampleTransaction()]),
      );
      final result = await cache.fetchTransactions(TransactionQuery.empty());
      expect(result.transactions, hasLength(1));
      final rows = await db.select(db.cachedEntities).get();
      expect(
        rows.where((r) => r.entityType == 'expenses_transactions'),
        isNotEmpty,
      );
    });

    test(
      'each page is fetched from the network, never page 1 from cache',
      () async {
        when(
          () => inner.fetchTransactions(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          final q = inv.positionalArguments.first as TransactionQuery;
          return TransactionListOut(
            transactions: [sampleTransaction(id: 'tx-p${q.page}')],
            page: q.page,
          );
        });
        await cache.fetchTransactions(
          TransactionQuery.empty().copyWith(page: 1),
        );
        final p2 = await cache.fetchTransactions(
          TransactionQuery.empty().copyWith(page: 2),
        );
        expect(p2.transactions.single.id, 'tx-p2');
        verify(
          () => inner.fetchTransactions(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(2);
      },
    );

    test('offline falls back to the cached copy of the same page', () async {
      var offline = false;
      when(
        () => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        if (offline) throw const NetworkException(message: 'offline');
        return TransactionListOut(transactions: [sampleTransaction()]);
      });
      final a = CancelToken();
      final b = CancelToken();
      await cache.fetchTransactions(TransactionQuery.empty(), cancelToken: a);
      offline = true;
      final cached = await cache.fetchTransactions(
        TransactionQuery.empty(),
        cancelToken: b,
      );
      expect(cached.transactions, hasLength(1));
      await expectLater(
        cache.fetchTransactions(TransactionQuery.empty().copyWith(page: 3)),
        throwsA(isA<NetworkException>()),
      );
    });

    test('transaction mutations clear the cached lists', () async {
      registerFallbackValue(
        const TransactionCreate(
          type: TransactionType.expense,
          accountId: 'a',
          amount: '1',
        ),
      );
      when(
        () => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TransactionListOut(transactions: [sampleTransaction()]),
      );
      when(
        () => inner.createTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleTransaction(id: 'tx-new'));
      when(
        () => inner.deleteTransaction(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      Future<int> cachedLists() async =>
          (await db.select(db.cachedEntities).get())
              .where((r) => r.entityType == 'expenses_transactions')
              .length;

      await cache.fetchTransactions(TransactionQuery.empty());
      expect(await cachedLists(), 1);
      await cache.createTransaction(
        const TransactionCreate(
          type: TransactionType.expense,
          accountId: 'a',
          amount: '1',
        ),
      );
      expect(await cachedLists(), 0);

      await cache.fetchTransactions(TransactionQuery.empty());
      await cache.deleteTransaction('tx-1');
      expect(await cachedLists(), 0);
    });
  });

  group('mutations bypass cache', () {
    Future<void> primeAccountAndListCache() async {
      when(
        () => inner.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [sampleAccount()]);
      await cache.fetchAccounts();
      when(
        () => inner.fetchAccount(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleAccount());
      await cache.fetchAccount('acc-1');
    }

    test('createAccount delegates to inner and invalidates cache', () async {
      await primeAccountAndListCache();
      final before = await db.select(db.cachedEntities).get();
      expect(
        before.where(
          (r) =>
              r.entityType == 'expenses_accounts' ||
              r.entityType == 'expenses_account',
        ),
        isNotEmpty,
      );

      when(
        () =>
            inner.createAccount(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => sampleAccount(id: 'new'));

      final result = await cache.createAccount(
        const AccountCreate(name: 'New', accountType: 'cash'),
      );
      expect(result.id, 'new');

      final after = await db.select(db.cachedEntities).get();
      expect(
        after.where(
          (r) =>
              r.entityType == 'expenses_accounts' ||
              r.entityType == 'expenses_account',
        ),
        isEmpty,
      );
    });

    test('updateAccount delegates to inner and invalidates cache', () async {
      await primeAccountAndListCache();

      when(
        () => inner.updateAccount(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => sampleAccount());

      await cache.updateAccount('acc-1', const AccountUpdate(name: 'Renamed'));

      final after = await db.select(db.cachedEntities).get();
      expect(
        after.where(
          (r) =>
              r.entityType == 'expenses_accounts' ||
              r.entityType == 'expenses_account',
        ),
        isEmpty,
      );
    });

    test('setTemplateTags delegates to inner repository', () async {
      const request = AssignTagsRequest(tagIds: ['tag-1']);
      final cancelToken = CancelToken();
      when(
        () => inner.setTemplateTags(
          'template-1',
          request,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      await cache.setTemplateTags(
        'template-1',
        request,
        cancelToken: cancelToken,
      );

      verify(
        () => inner.setTemplateTags(
          'template-1',
          request,
          cancelToken: cancelToken,
        ),
      ).called(1);
    });

    test('deleteAccount delegates to inner and invalidates cache', () async {
      await primeAccountAndListCache();

      when(
        () =>
            inner.deleteAccount(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});

      await cache.deleteAccount('acc-1');

      final after = await db.select(db.cachedEntities).get();
      expect(
        after.where(
          (r) =>
              r.entityType == 'expenses_accounts' ||
              r.entityType == 'expenses_account',
        ),
        isEmpty,
      );
    });
  });
}
