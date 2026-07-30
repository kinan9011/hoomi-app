## Task 3: Switch repository.fetchTransactions to typed TransactionQuery

**Files:**
- Modify: `lib/features/expenses/data/expenses_repository.dart:192-209`
- Modify: `test/features/expenses/expenses_repository_test.dart:194-234`

**Interfaces:**
- Produces: `Future<TransactionListOut> fetchTransactions(TransactionQuery query, {CancelToken? cancelToken})`.
- Consumes: `TransactionQuery` from Task 1, `TransactionListOut` from Task 2.

- [ ] **Step 1: Update the failing test to the new signature**

Replace the existing `fetchTransactions GETs /transactions and unpacks TransactionListOut` test with:

```dart
// inside test/features/expenses/expenses_repository_test.dart
test(
  'fetchTransactions GETs /transactions with TransactionQuery and parses TransactionListOut',
  () async {
    adapter.onGet = (path, _) => {
      'transactions': [
        {
          'id': 'tx1',
          'type': 'expense',
          'accountId': 'a1',
          'amount': '100',
          'destAmount': '100',
          'transactionTime': '1700000000000',
          'timezoneUtcOffset': 0,
          'comment': 'Lunch',
          'hideAmount': false,
          'scheduledCreated': false,
          'merchant': 'Acme',
          'status': 'cleared',
          'exchangeRate': '1',
          'referenceId': null,
          'tags': <Map<String, dynamic>>[],
          'splitLines': <Map<String, dynamic>>[],
          'createdAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-01-01T00:00:00Z',
        },
      ],
      'totalCount': 1,
      'page': 1,
      'pageSize': 25,
      'totalIncome': '0',
      'totalExpense': '100',
      'totalNet': '-100',
    };
    final out = await repo.fetchTransactions(
      TransactionQuery.empty().copyWith(accountId: 'a1'),
    );
    expect(out.transactions, hasLength(1));
    expect(out.transactions.first.id, 'tx1');
    expect(out.totalExpense, '100');
    expect(adapter.lastGet, '/api/v1/expenses/transactions');
    expect(adapter.lastGetQuery, {
      'accountId': 'a1',
      'sortDir': 'asc',
      'page': 1,
      'pageSize': 25,
    });
  },
);
```

Add the import at the top of the file:

```dart
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/expenses_repository_test.dart -n "fetchTransactions GETs /transactions with TransactionQuery and parses TransactionListOut"`
Expected: FAIL — signature mismatch.

- [ ] **Step 3: Update repository signature**

Replace `lib/features/expenses/data/expenses_repository.dart:192-209` with:

```dart
Future<TransactionListOut> fetchTransactions(
  TransactionQuery query, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      ExpensesApiPaths.transactions,
      queryParameters: query.toApiJson(),
      cancelToken: cancelToken,
    ),
  );
  return TransactionListOut.fromJson(
    response.data ?? const <String, dynamic>{},
  );
}
```

Add the import:

```dart
import '../models/transaction_list_out.dart';
import '../models/transaction_query.dart';
```

- [ ] **Step 4: Update every call site**

Search:

```bash
cd /home/kinan/Other/Develope/hoomi_app && rg "fetchTransactions\(" lib/ test/
```

Replace each non-test call site with `query: TransactionQuery.empty().copyWith(...)` style. Test stubs use `any(named: 'query')` — adapt mock signatures in Task 4.

Known non-test call sites (verify the grep result before changing):
- `lib/features/expenses/data/transaction_list_controller.dart:83` (replaced by Task 4)
- `lib/features/expenses/data/cached_expenses_repository.dart:240` (replaced by Task 5)
- `lib/features/expenses/data/transactions_map_controller.dart` (already used `fetchTransactionsMap`, not affected)

- [ ] **Step 5: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/expenses_repository_test.dart`
Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/features/expenses/data/expenses_repository.dart test/features/expenses/expenses_repository_test.dart
git commit -m "refactor(expenses): type fetchTransactions(TransactionQuery)"
```

---

