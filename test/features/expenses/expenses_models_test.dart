import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('AccountOut JSON parsing (v7.4 — backend OpenAPI alignment)', () {
    test('parses required fields correctly', () {
      final json = {
        'id': 'a1',
        'name': 'Main',
        'category': 'Cash',
        'accountType': 'cash',
        'currency': 'USD',
        'balance': '1000',
        'icon': '12',
        'color': '#F44336',
        'comment': 'Daily spending',
        'displayOrder': 1,
        'hidden': false,
        'deleted': false,
        'status': 'active',
      };
      final account = AccountOut.fromJson(json);
      expect(account.id, 'a1');
      expect(account.name, 'Main');
      expect(account.category, 'Cash');
      expect(account.accountType, 'cash');
      expect(account.currency, 'USD');
      expect(account.balance, '1000');
      expect(account.color, '#F44336');
      expect(account.comment, 'Daily spending');
      expect(account.status, AccountStatus.active);
    });

    test('status=archived maps to AccountStatus.archived', () {
      final json = {
        'id': 'a2',
        'name': 'Old',
        'category': '',
        'accountType': 'bank',
        'currency': 'EUR',
        'balance': '0',
        'icon': '0',
        'color': '#9E9E9E',
        'comment': '',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'archived',
      };
      final account = AccountOut.fromJson(json);
      expect(account.status, AccountStatus.archived);
    });

    test('status=closed maps to AccountStatus.closed', () {
      final json = {
        'id': 'a3',
        'name': 'Closed',
        'category': '',
        'accountType': 'bank',
        'currency': 'EUR',
        'balance': '0',
        'icon': '0',
        'color': '#9E9E9E',
        'comment': '',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'closed',
      };
      final account = AccountOut.fromJson(json);
      expect(account.status, AccountStatus.closed);
    });

    test('missing balance defaults to "0"', () {
      final json = {
        'id': 'a4',
        'name': 'Empty',
        'category': '',
        'accountType': 'cash',
        'currency': 'SYP',
        'icon': '0',
        'color': '#9E9E9E',
        'comment': '',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'active',
      };
      final account = AccountOut.fromJson(json);
      expect(account.balance, '0');
    });

    test('AccountCreate serializes to backend expected shape', () {
      final req = AccountCreate(
        name: 'Test',
        category: 'Cash',
        accountType: 'cash',
        currency: 'eur',
        initialBalance: '500',
      );
      final json = req.toJson();
      expect(json['name'], 'Test');
      expect(json['category'], 'Cash');
      expect(json['accountType'], 'cash');
      expect(json['currency'], 'eur');
      expect(json['initialBalance'], '500');
    });
  });

  group('AccountBalanceOut JSON parsing', () {
    test('parses accountId and balance', () {
      final json = {'accountId': 'a1', 'balance': '12345'};
      final out = AccountBalanceOut.fromJson(json);
      expect(out.accountId, 'a1');
      expect(out.balance, '12345');
    });
  });

  group('MoveTransactionsRequest JSON', () {
    test('serializes targetAccountId', () {
      final req = MoveTransactionsRequest(targetAccountId: 'target-id');
      expect(req.toJson()['targetAccountId'], 'target-id');
    });
  });

  group('ReconciliationStatement JSON parsing', () {
    test('parses accountId and rows', () {
      final json = {
        'accountId': 'a1',
        'rows': [
          {
            'id': 'tx1',
            'transactionTime': '1700000000000',
            'amount': '100',
            'runningBalance': '1100',
            'comment': 'Salary',
          },
        ],
      };
      final stmt = ReconciliationStatement.fromJson(json);
      expect(stmt.accountId, 'a1');
      expect(stmt.rows.length, 1);
      expect(stmt.rows.first.id, 'tx1');
      expect(stmt.rows.first.amount, '100');
      expect(stmt.rows.first.runningBalance, '1100');
      expect(stmt.rows.first.comment, 'Salary');
    });
  });

  group('TransactionOut JSON parsing (v7.4 — accountId snake_case)', () {
    test('parses backend snake_case keys (accountId, sourceAccountId)', () {
      final json = {
        'id': 'tx1',
        'accountId': 'a1',
        'amount': '1500',
        'type': 'expense',
        'categoryId': 'c1',
        'payee': 'Acme',
        'comment': 'Lunch',
        'sourceAccountId': 'a1',
        'destinationAccountId': 'a2',
        'destinationAmount': '1450',
        'rate': '0.9667',
      };
      final tx = TransactionOut.fromJson(json);
      expect(tx.accountId, 'a1');
      expect(tx.amount, '1500');
      expect(tx.type, TransactionType.expense);
      expect(tx.payee, 'Acme');
      expect(tx.comment, 'Lunch');
      expect(tx.destinationAccountId, 'a2');
      expect(tx.destinationAmount, '1450');
      expect(tx.rate, '0.9667');
    });
  });

  group('CategoryOut JSON parsing (kept shape)', () {
    test('parses required fields correctly', () {
      final json = {
        'id': 'c1',
        'name': 'Food',
        'color': '#F44336',
        'icon': 'restaurant_outlined',
      };
      final category = CategoryOut.fromJson(json);
      expect(category.id, 'c1');
      expect(category.name, 'Food');
      expect(category.color, '#F44336');
      expect(category.icon, 'restaurant_outlined');
      expect(category.parentId, isNull);
    });

    test('parent_id set parses as non-null parentId', () {
      final json = {
        'id': 'c2',
        'name': 'Fast Food',
        'parent_id': 'c1',
        'color': '#F44336',
        'icon': 'fastfood_outlined',
      };
      final category = CategoryOut.fromJson(json);
      expect(category.parentId, 'c1');
    });

    test('missing transaction_count defaults to 0', () {
      final json = {
        'id': 'c3',
        'name': 'Transport',
        'color': '#2196F3',
        'icon': 'directions_car_outlined',
      };
      final category = CategoryOut.fromJson(json);
      expect(category.transactionCount, 0);
    });
  });
}