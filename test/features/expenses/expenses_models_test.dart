import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('WalletOut JSON parsing', () {
    test('parses required fields correctly', () {
      final json = {
        'id': 'w1',
        'name': 'Main',
        'currency': 'USD',
        'balance': 100.0,
        'is_archived': false,
      };
      final wallet = WalletOut.fromJson(json);
      expect(wallet.id, 'w1');
      expect(wallet.name, 'Main');
      expect(wallet.currency, 'USD');
      expect(wallet.balance, 100.0);
      expect(wallet.isArchived, false);
    });

    test('is_archived=true sets isArchived=true', () {
      final json = {
        'id': 'w2',
        'name': 'Savings',
        'currency': 'EUR',
        'balance': 500.0,
        'is_archived': true,
      };
      final wallet = WalletOut.fromJson(json);
      expect(wallet.isArchived, true);
    });

    test('missing balance defaults to 0.0', () {
      final json = {
        'id': 'w3',
        'name': 'Empty',
        'currency': 'SYP',
        'is_archived': false,
      };
      final wallet = WalletOut.fromJson(json);
      expect(wallet.balance, 0.0);
    });
  });

  group('CategoryOut JSON parsing', () {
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
