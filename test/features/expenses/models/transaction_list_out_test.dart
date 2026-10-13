import 'package:flutter_test/flutter_test.dart';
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

    test('D5: parses per-currency totals[]', () {
      final out = TransactionListOut.fromJson(<String, dynamic>{
        'transactions': <Map<String, dynamic>>[],
        'totalCount': 4,
        'totals': [
          {'currency': 'EUR', 'income': '1000', 'expense': '400', 'net': '600'},
          {'currency': 'USD', 'income': '0', 'expense': '250', 'net': '-250'},
        ],
        'multiCurrency': true,
        'totalIncome': '0',
        'totalExpense': '0',
        'totalNet': '0',
      });
      expect(out.totals.map((t) => t.currency), ['EUR', 'USD']);
      expect(out.totals.last.net, '-250');
      expect(out.totals.first.income, '1000');
    });
  });
}
