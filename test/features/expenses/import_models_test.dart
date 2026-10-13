import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('Import (Phase 106, MOD-09) — model JSON parsing', () {
    test('ParsedRowOut parses all required fields verbatim', () {
      final row = ParsedRowOut.fromJson(<String, dynamic>{
        'date': 1700000000000,
        'amount': -12.5,
        'currency': 'USD',
        'description': 'Coffee shop',
        'type': 'expense',
        'hash': 'abc123',
        'comment': 'morning latte',
        'categoryName': 'Food',
      });
      expect(row.date, 1700000000000);
      expect(row.amount, -12.5);
      expect(row.currency, 'USD');
      expect(row.description, 'Coffee shop');
      expect(row.type, 'expense');
      expect(row.hash, 'abc123');
      expect(row.comment, 'morning latte');
      expect(row.categoryName, 'Food');
    });

    test('ImportPreviewResponse parses total_rows + rows array', () {
      final resp = ImportPreviewResponse.fromJson(<String, dynamic>{
        'total_rows': 250,
        'rows': [
          {
            'date': 1700000000000,
            'amount': 100.0,
            'currency': 'EUR',
            'description': 'Salary',
            'type': 'income',
            'hash': 'h1',
            'comment': '',
            'categoryName': 'Income',
          },
          {
            'date': 1700000001000,
            'amount': -9.99,
            'currency': 'EUR',
            'description': 'Netflix',
            'type': 'expense',
            'hash': 'h2',
            'comment': '',
            'categoryName': 'Subscriptions',
          },
        ],
      });
      expect(resp.totalRows, 250);
      expect(resp.rows, hasLength(2));
      expect(resp.rows.first.description, 'Salary');
      expect(resp.rows.last.type, 'expense');
    });

    test('ImportResult parses inserted/skipped/failed counts', () {
      final result = ImportResult.fromJson(<String, dynamic>{
        'inserted': 42,
        'skipped': 3,
        'failed': 1,
      });
      expect(result.inserted, 42);
      expect(result.skipped, 3);
      expect(result.failed, 1);
    });

    test('ImportBatchOut parses backend camelCase JSON', () {
      final batch = ImportBatchOut.fromJson(<String, dynamic>{
        'id': 'b1',
        'filename': 'march.csv',
        'format': 'csv-default',
        'rowCount': 123,
        'importedAtMs': '1700000000000',
        'notes': 'march payroll',
      });
      expect(batch.id, 'b1');
      expect(batch.filename, 'march.csv');
      expect(batch.format, 'csv-default');
      expect(batch.rowCount, 123);
      expect(batch.importedAtMs, '1700000000000');
      expect(batch.notes, 'march payroll');
      // Display extension
      expect(batch.importedAt.millisecondsSinceEpoch, 1700000000000);
    });

    test('DeletedCount parses deleted integer', () {
      final out = DeletedCount.fromJson(<String, dynamic>{'deleted': 99});
      expect(out.deleted, 99);
    });

    test('ImportRuleOut parses backend camelCase JSON', () {
      final rule = ImportRuleOut.fromJson(<String, dynamic>{
        'id': 'r1',
        'payeePattern': '*amazon*',
        'categoryId': 'c1',
        'priority': 10,
      });
      expect(rule.id, 'r1');
      expect(rule.payeePattern, '*amazon*');
      expect(rule.categoryId, 'c1');
      expect(rule.priority, 10);

      // nullable categoryId
      final noCat = ImportRuleOut.fromJson(<String, dynamic>{
        'id': 'r2',
        'payeePattern': '*',
        'categoryId': null,
        'priority': 0,
      });
      expect(noCat.categoryId, isNull);
    });

    test('ImportRuleCreate serializes with snake_case keys', () {
      const req = ImportRuleCreate(
        payeePattern: '*spotify*',
        categoryId: 'c2',
        priority: 5,
      );
      // Freezed default snake_case derivation → `payee_pattern`, `category_id`,
      // `priority`. Backend uses camelCase (`payeePattern`, `categoryId`,
      // `priority`) so the model is annotated explicitly.
      expect(req.toJson(), <String, dynamic>{
        'payeePattern': '*spotify*',
        'categoryId': 'c2',
        'priority': 5,
      });
    });

    test('ImportRuleCreated parses id-only response', () {
      final out = ImportRuleCreated.fromJson(<String, dynamic>{'id': 'r99'});
      expect(out.id, 'r99');
    });
  });

  group('Import — backend wire-shape tolerance (audit 2026-10-11)', () {
    test('ParsedRowOut accepts the PascalCase keys the Go struct emits', () {
      // importers.ParsedRow has no json tags → encoding/json uses field names.
      final row = ParsedRowOut.fromJson(<String, dynamic>{
        'Date': 1700000000000,
        'Amount': -1250,
        'Currency': 'EUR',
        'Description': 'Groceries',
        'Type': 'expense',
        'Hash': 'h',
        'Comment': '',
        'CategoryName': '',
      });
      expect(row.date, 1700000000000);
      expect(row.amount, -1250); // minor units
      expect(row.currency, 'EUR');
      expect(row.description, 'Groceries');
    });

    test('ImportBatchOut accepts a numeric importedAtMs', () {
      final batch = ImportBatchOut.fromJson(<String, dynamic>{
        'id': 'b1',
        'filename': 'bank.ofx',
        'format': 'ofx',
        'rowCount': 3,
        'importedAtMs': 1700000000000,
        'notes': '',
      });
      expect(batch.importedAtMs, '1700000000000');
      expect(batch.importedAt.millisecondsSinceEpoch, 1700000000000);
    });

    test('ImportBatchOut still accepts the Int64String form', () {
      final batch = ImportBatchOut.fromJson(<String, dynamic>{
        'id': 'b1',
        'importedAtMs': '42',
      });
      expect(batch.importedAtMs, '42');
    });
  });
}
