import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

import 'package:hoomi_app/features/expenses/ui/expenses_transaction_form_screen.dart';

CategoryOut _cat(String id, {String? type}) =>
    CategoryOut(id: id, name: id, categoryType: type);

void main() {
  group('filterCategoriesForType', () {
    final all = [
      _cat('c1', type: 'income'),
      _cat('c2', type: 'expense'),
      _cat('c3', type: 'both'),
      _cat('c4'), // null type — backwards-compat
    ];

    test('income returns income + both + null', () {
      final r = filterCategoriesForType(all, TransactionType.income);
      expect(r.map((c) => c.id).toList()..sort(), ['c1', 'c3', 'c4']);
    });

    test('expense returns expense + both + null', () {
      final r = filterCategoriesForType(all, TransactionType.expense);
      expect(r.map((c) => c.id).toList()..sort(), ['c2', 'c3', 'c4']);
    });

    test('transfer returns none', () {
      expect(filterCategoriesForType(all, TransactionType.transfer), isEmpty);
    });

    test('modifyBalance returns none', () {
      expect(
        filterCategoriesForType(all, TransactionType.modifyBalance),
        isEmpty,
      );
    });
  });
}
