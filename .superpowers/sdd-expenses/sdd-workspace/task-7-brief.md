## Task 7: Fix CachedExpensesRepository list cache key

**Files:**
- Modify: `lib/features/expenses/data/cached_expenses_repository.dart:239-272`
- Modify: `test/features/expenses/cached_expenses_repository_test.dart`

**Interfaces:**
- Consumes: `TransactionQuery` from Task 1, `TransactionListOut` from Task 2.
- Produces: `Future<TransactionListOut> fetchTransactions(TransactionQuery query, {CancelToken? cancelToken})`.

- [ ] **Step 1: Update failing test**

Replace the `fetchTransactions` group in `test/features/expenses/cached_expenses_repository_test.dart` with:

```dart
group('fetchTransactions', () {
  setUp(() {
    registerFallbackValue(TransactionQuery.empty());
  });

  test('cache miss falls through to network and writes list cache', () async {
    when(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => TransactionListOut(transactions: [sampleTransaction()]));
    final result = await cache.fetchTransactions(TransactionQuery.empty());
    expect(result.transactions, hasLength(1));
    final rows = await db.select(db.cachedEntities).get();
    expect(rows.where((r) => r.entityType == 'expenses_transactions'),
        isNotEmpty);
  });

  test('same logical query reuses cache across page changes', () async {
    when(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => TransactionListOut(transactions: [sampleTransaction()]));
    await cache.fetchTransactions(TransactionQuery.empty().copyWith(page: 1));
    await cache.fetchTransactions(TransactionQuery.empty().copyWith(page: 2));
    verify(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });

  test('cache key does not include cancel token hash', () async {
    when(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => TransactionListOut(transactions: [sampleTransaction()]));
    final a = CancelToken();
    final b = CancelToken();
    await cache.fetchTransactions(TransactionQuery.empty(), cancelToken: a);
    await cache.fetchTransactions(TransactionQuery.empty(), cancelToken: b);
    verify(() => inner.fetchTransactions(
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });
});
```

Add `import 'package:dio/dio.dart';` and `import 'package:hoomi_app/features/expenses/models/transaction_query.dart';` and `import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';`.

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/cached_expenses_repository_test.dart`
Expected: FAIL — signature mismatch and old cache key still includes `cancel` hash.

- [ ] **Step 3: Replace cache method body**

Replace `lib/features/expenses/data/cached_expenses_repository.dart:239-272`:

```dart
@override
Future<TransactionListOut> fetchTransactions(
  TransactionQuery query, {
  CancelToken? cancelToken,
}) async {
  final g = _gid();
  if (g == null) {
    return _inner.fetchTransactions(query, cancelToken: cancelToken);
  }
  final cacheKey = _transactionsCacheKey(query);
  final hit = await _read(g, _transactionsType, cacheKey);
  if (hit != null) {
    return TransactionListOut.fromJson(hit);
  }
  final fresh = await _inner.fetchTransactions(
    query,
    cancelToken: cancelToken,
  );
  await _write(g, _transactionsType, cacheKey, fresh.toJson());
  return fresh;
}

String _transactionsCacheKey(TransactionQuery query) {
  final j = query.toApiJson()..remove('page');
  final sorted = j.entries.toList()..sort((a, b) => a.key.compareTo(b.key));
  return sorted.map((e) => '${e.key}=${e.value}').join('&');
}
```

Add imports for the new models.

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/cached_expenses_repository_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/data/cached_expenses_repository.dart test/features/expenses/cached_expenses_repository_test.dart
git commit -m "fix(expenses): cache tx list by query (drop cancel-token hash)"
```

---

