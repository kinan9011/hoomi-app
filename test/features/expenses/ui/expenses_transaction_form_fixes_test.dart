import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transaction_form_screen.dart';

void main() {
  test('filterCategoriesForType hides income-only categories from expense', () {
    final cats = [
      CategoryOut(id: 'i1', name: 'Salary', categoryType: 'income'),
      CategoryOut(id: 'e1', name: 'Food', categoryType: 'expense'),
      CategoryOut(id: 'b1', name: 'Bonus', categoryType: 'both'),
      CategoryOut(id: 'n1', name: 'Misc'), // null type
    ];
    final filtered = filterCategoriesForType(cats, TransactionType.expense);
    expect(filtered.map((c) => c.id).toSet(), {'e1', 'b1', 'n1'});
  });

  test(
    'filterCategoriesForType shows income+both for income, hides expense-only',
    () {
      final cats = [
        CategoryOut(id: 'i1', name: 'Salary', categoryType: 'income'),
        CategoryOut(id: 'e1', name: 'Food', categoryType: 'expense'),
        CategoryOut(id: 'b1', name: 'Bonus', categoryType: 'both'),
        CategoryOut(id: 'n1', name: 'Misc'), // null type
      ];
      final filtered = filterCategoriesForType(cats, TransactionType.income);
      expect(filtered.map((c) => c.id).toSet(), {'i1', 'b1', 'n1'});
    },
  );
}
