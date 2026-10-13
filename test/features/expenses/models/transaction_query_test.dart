import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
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
      expect(json['tagFilterMode'], 'all-of');
    });

    test('default sort is newest first and emits only sortDir', () {
      final q = TransactionQuery.empty();
      expect(q.toApiJson()['sort'], isNull);
      expect(q.toApiJson()['sortDir'], 'desc');
    });

    test('tag modes and types use backend wire values', () {
      expect(TagFilterMode.values.map((m) => m.wireValue), [
        'any-of',
        'all-of',
        'exclude-any',
        'exclude-all',
      ]);
      final q = TransactionQuery.empty().copyWith(
        type: TransactionType.modifyBalance,
      );
      expect(q.toApiJson()['type'], 'modify_balance');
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
