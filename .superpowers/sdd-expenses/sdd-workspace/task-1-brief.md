## Task 1: Add TransactionQuery model and enums

**Files:**
- Create: `lib/features/expenses/models/transaction_query.dart`
- Test: `test/features/expenses/models/transaction_query_test.dart`

**Interfaces:**
- Produces: `TransactionQuery`, `TransactionSort`, `TransactionSortDir`, `TagFilterMode`, `TransactionView`, `kTransactionPageSizeOptions`, `kTransactionDefaultPageSize`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/models/transaction_query_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';

void main() {
  group('TransactionQuery.toApiJson', () {
    test('omits nulls and defaults; encodes dates as ms epoch strings', () {
      final start = DateTime.utc(2026, 1, 1);
      final end = DateTime.utc(2026, 1, 31);
      final q = TransactionQuery(
        page: 1,
        pageSize: 25,
        accountId: 'a1',
        startTime: start,
        endTime: end,
        keyword: 'lunch',
        sort: TransactionSort.amount,
        sortDir: TransactionSortDir.desc,
      );
      expect(q.toApiJson(), {
        'accountId': 'a1',
        'startTime': start.millisecondsSinceEpoch.toString(),
        'endTime': end.millisecondsSinceEpoch.toString(),
        'keyword': 'lunch',
        'sort': 'amount',
        'sortDir': 'desc',
        'page': 1,
        'pageSize': 25,
      });
    });

    test('omits tagFilterMode when tagIds empty', () {
      final q = TransactionQuery.empty();
      expect(q.toApiJson()['tagIds'], isNull);
      expect(q.toApiJson()['tagFilterMode'], isNull);
    });

    test('emits tagFilterMode only with non-empty tags', () {
      final q = TransactionQuery.empty().copyWith(
        tagIds: const ['t1'],
        tagFilterMode: TagFilterMode.allOf,
      );
      final json = q.toApiJson();
      expect(json['tagIds'], ['t1']);
      expect(json['tagFilterMode'], 'allOf');
    });

    test('default sort and sortDir emit only sortDir', () {
      final q = TransactionQuery.empty();
      expect(q.toApiJson()['sort'], isNull);
      expect(q.toApiJson()['sortDir'], 'asc');
    });

    test('keyword is trimmed; empty keyword omitted', () {
      final q = TransactionQuery.empty().copyWith(keyword: '   ');
      expect(q.toApiJson()['keyword'], isNull);
    });
  });

  group('TransactionQuery.copyWith', () {
    test('preserves fields not explicitly overridden', () {
      final q = TransactionQuery.empty().copyWith(accountId: 'a1');
      expect(q.accountId, 'a1');
      expect(q.page, 1);
      expect(q.pageSize, kTransactionDefaultPageSize);
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/models/transaction_query_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement the model**

```dart
// lib/features/expenses/models/transaction_query.dart
import '../models/expenses_models.dart';

const kTransactionPageSizeOptions = [10, 25, 50, 100];
const kTransactionDefaultPageSize = 25;

enum TransactionSort { date, amount, type }

enum TransactionSortDir { asc, desc }

enum TagFilterMode { anyOf, allOf, excludeAny, excludeAll }

enum TransactionView { list, calendar }

class TransactionQuery {
  const TransactionQuery({
    required this.page,
    required this.pageSize,
    this.accountId,
    this.categoryId,
    this.type,
    this.startTime,
    this.endTime,
    this.keyword,
    this.tagIds = const <String>[],
    this.tagFilterMode = TagFilterMode.anyOf,
    this.sort = TransactionSort.date,
    this.sortDir = TransactionSortDir.asc,
  });

  factory TransactionQuery.empty() => TransactionQuery(
        page: 1,
        pageSize: kTransactionDefaultPageSize,
      );

  final int page;
  final int pageSize;
  final String? accountId;
  final String? categoryId;
  final TransactionType? type;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? keyword;
  final List<String> tagIds;
  final TagFilterMode tagFilterMode;
  final TransactionSort sort;
  final TransactionSortDir sortDir;

  bool get hasActiveFilters =>
      accountId != null ||
      categoryId != null ||
      type != null ||
      startTime != null ||
      endTime != null ||
      (keyword != null && keyword!.isNotEmpty) ||
      tagIds.isNotEmpty;

  TransactionQuery copyWith({
    int? page,
    int? pageSize,
    String? accountId,
    String? categoryId,
    TransactionType? type,
    DateTime? startTime,
    DateTime? endTime,
    String? keyword,
    List<String>? tagIds,
    TagFilterMode? tagFilterMode,
    TransactionSort? sort,
    TransactionSortDir? sortDir,
    bool clearAccountId = false,
    bool clearCategoryId = false,
    bool clearType = false,
    bool clearStartTime = false,
    bool clearEndTime = false,
    bool clearKeyword = false,
  }) {
    return TransactionQuery(
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      accountId: clearAccountId ? null : (accountId ?? this.accountId),
      categoryId: clearCategoryId ? null : (categoryId ?? this.categoryId),
      type: clearType ? null : (type ?? this.type),
      startTime: clearStartTime ? null : (startTime ?? this.startTime),
      endTime: clearEndTime ? null : (endTime ?? this.endTime),
      keyword: clearKeyword ? null : (keyword ?? this.keyword),
      tagIds: tagIds ?? this.tagIds,
      tagFilterMode: tagFilterMode ?? this.tagFilterMode,
      sort: sort ?? this.sort,
      sortDir: sortDir ?? this.sortDir,
    );
  }

  Map<String, dynamic> toApiJson() => <String, dynamic>{
        if (accountId != null) 'accountId': accountId,
        if (categoryId != null) 'categoryId': categoryId,
        if (type != null) 'type': type!.name,
        if (startTime != null)
          'startTime': startTime!.millisecondsSinceEpoch.toString(),
        if (endTime != null)
          'endTime': endTime!.millisecondsSinceEpoch.toString(),
        if (keyword != null && keyword!.trim().isNotEmpty)
          'keyword': keyword!.trim(),
        if (tagIds.isNotEmpty) 'tagIds': tagIds,
        if (tagIds.isNotEmpty) 'tagFilterMode': tagFilterMode.name,
        if (sort != TransactionSort.date) 'sort': sort.name,
        'sortDir': sortDir.name,
        'page': page,
        'pageSize': pageSize,
      };
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/models/transaction_query_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/models/transaction_query.dart test/features/expenses/models/transaction_query_test.dart
git commit -m "feat(expenses): add TransactionQuery model + enums"
```

---

