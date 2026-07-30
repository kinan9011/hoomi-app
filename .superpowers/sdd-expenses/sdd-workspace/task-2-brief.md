## Task 2: Add TransactionListOut model

**Files:**
- Create: `lib/features/expenses/models/transaction_list_out.dart`
- Test: `test/features/expenses/models/transaction_list_out_test.dart`

**Interfaces:**
- Produces: `TransactionListOut.fromJson(...)` returning a Freezed model with totals.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/models/transaction_list_out_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';

Map<String, dynamic> _txJson(String id) => <String, dynamic>{
      'id': id,
      'type': 'expense',
      'accountId': 'a1',
      'amount': '10',
      'destAmount': '10',
      'transactionTime': '1700000000000',
      'timezoneUtcOffset': 0,
      'comment': '',
      'hideAmount': false,
      'scheduledCreated': false,
      'merchant': '',
      'status': 'cleared',
      'exchangeRate': '1',
      'referenceId': null,
      'tags': <Map<String, dynamic>>[],
      'splitLines': <Map<String, dynamic>>[],
      'createdAt': '2026-01-01T00:00:00Z',
      'updatedAt': '2026-01-01T00:00:00Z',
    };

void main() {
  group('TransactionListOut.fromJson', () {
    test('parses transactions + totals + page metadata', () {
      final json = <String, dynamic>{
        'transactions': [_txJson('tx1'), _txJson('tx2')],
        'totalCount': 2,
        'totalIncome': '0',
        'totalExpense': '20',
        'totalNet': '-20',
        'page': 1,
        'pageSize': 25,
      };
      final out = TransactionListOut.fromJson(json);
      expect(out.transactions, hasLength(2));
      expect(out.transactions.first.id, 'tx1');
      expect(out.totalCount, 2);
      expect(out.totalExpense, '20');
      expect(out.totalNet, '-20');
      expect(out.page, 1);
      expect(out.pageSize, 25);
    });

    test('defaults missing fields', () {
      final out = TransactionListOut.fromJson(<String, dynamic>{});
      expect(out.transactions, isEmpty);
      expect(out.totalCount, 0);
      expect(out.totalIncome, '0');
      expect(out.totalExpense, '0');
      expect(out.totalNet, '0');
      expect(out.page, 1);
      expect(out.pageSize, 25);
    });

    test('parses string-typed totals', () {
      final out = TransactionListOut.fromJson(<String, dynamic>{
        'transactions': <Map<String, dynamic>>[],
        'totalCount': 0,
        'totalIncome': '0',
        'totalExpense': '0',
        'totalNet': '0',
        'page': 2,
        'pageSize': 50,
      });
      expect(out.page, 2);
      expect(out.pageSize, 50);
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/models/transaction_list_out_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement model**

```dart
// lib/features/expenses/models/transaction_list_out.dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'expenses_models.dart';

part 'transaction_list_out.freezed.dart';
part 'transaction_list_out.g.dart';

@freezed
class TransactionListOut with _$TransactionListOut {
  const factory TransactionListOut({
    @Default(<TransactionOut>[]) List<TransactionOut> transactions,
    @Default(0) int totalCount,
    @Default('0') String totalIncome,
    @Default('0') String totalExpense,
    @Default('0') String totalNet,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _TransactionListOut;

  factory TransactionListOut.fromJson(Map<String, dynamic> json) =>
      _$TransactionListOutFromJson(json);
}
```

- [ ] **Step 4: Run code generation**

Run: `cd /home/kinan/Other/Develope/hoomi_app && dart run build_runner build --delete-conflicting-outputs`
Expected: Generated `transaction_list_out.freezed.dart` and `transaction_list_out.g.dart` files appear.

- [ ] **Step 5: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/models/transaction_list_out_test.dart`
Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/features/expenses/models/transaction_list_out.dart lib/features/expenses/models/transaction_list_out.freezed.dart lib/features/expenses/models/transaction_list_out.g.dart test/features/expenses/models/transaction_list_out_test.dart
git commit -m "feat(expenses): add TransactionListOut model"
```

---

