import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_import_screen.dart';

void main() {
  test('Money Lover is an importer format', () {
    expect(kExpensesImportFormats, contains('moneylover'));
  });

  test('Money Lover CSV exports are told apart by file name', () {
    for (final n in [
      'MoneyLover_2024.csv',
      'money lover export.CSV',
      'money-lover.csv',
      'Money_Lover-all.csv',
    ]) {
      expect(expensesImportFormatForFilename(n), 'moneylover', reason: n);
    }
    expect(expensesImportFormatForFilename('statement.csv'), 'csv-default');
    // Only CSV: other Money Lover-named files keep their usual importer.
    expect(expensesImportFormatForFilename('moneylover.xlsx'), 'excel');
  });
}
