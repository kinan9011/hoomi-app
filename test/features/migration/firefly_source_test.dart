import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/migration/data/firefly_source.dart';
import 'package:hoomi_app/features/migration/data/live_source.dart';
import 'package:hoomi_app/features/migration/data/migration_repository.dart';
import 'package:hoomi_app/features/migration/models/migration_models.dart';

Map<String, Object?> _acct(String name, [String cur = 'EUR']) => {
  'attributes': {'name': name, 'currency_code': cur},
};

Map<String, Object?> _group(
  List<Map<String, Object?>> splits, {
  String title = '',
}) => {
  'attributes': {'group_title': title, 'transactions': splits},
};

Map<String, Object?> _split(Map<String, Object?> over) => {
  'type': 'withdrawal',
  'date': '2026-03-04T10:00:00+01:00',
  'amount': '12.50',
  'currency_code': 'EUR',
  'description': 'Coffee, large',
  'source_name': 'Checking',
  'destination_name': 'Cafe',
  'category_name': 'Food',
  ...over,
};

class _FakeRepo extends MigrationRepository {
  _FakeRepo(this.accounts) : super(Dio());

  final Map<String, String> accounts;
  final created = <String>[];
  final uploads = <String, String>{};

  @override
  Future<Map<String, String>> expenseAccounts({
    CancelToken? cancelToken,
  }) async => accounts;

  @override
  Future<String> createExpenseAccount(
    String name,
    String currency, {
    CancelToken? cancelToken,
  }) async {
    created.add('$name/$currency');
    return 'new-$name';
  }

  @override
  Future<ImportSummary> importExpensesCsv(
    Uint8List csv, {
    required String format,
    required String accountId,
    String filename = 'import.csv',
    CancelToken? cancelToken,
  }) async {
    expect(format, 'firefly');
    uploads[accountId] = utf8.decode(csv);
    return const ImportSummary(imported: 2, skipped: 1);
  }
}

void main() {
  group('fireflyRows', () {
    test('groups splits by the asset account they touch', () {
      final d = fireflyRows(
        [_acct('Checking'), _acct('Savings')],
        [
          _group([
            _split({}),
            _split({
              'type': 'deposit',
              'source_name': 'Employer',
              'destination_name': 'Checking',
              'amount': '2000.00',
              'description': 'Salary',
            }),
            _split({
              'type': 'transfer',
              'source_name': 'Checking',
              'destination_name': 'Savings',
              'amount': '100',
              'description': 'Save',
            }),
          ]),
        ],
      );
      expect(d.accounts.map((a) => a.name), ['Checking', 'Savings']);
      final checking = d.accounts.first.rows;
      expect(checking.map((r) => r[4]), [
        'withdrawal',
        'deposit',
        'withdrawal',
      ]);
      expect(checking.first, [
        '2026-03-04',
        '12.50',
        'Coffee, large',
        'EUR',
        'withdrawal',
        'Food',
      ]);
      expect(d.accounts.last.rows.single[4], 'deposit');
      expect(d.transactions, 4);
    });

    test('skips reconciliations, bad rows and splits between non-assets', () {
      final d = fireflyRows(
        [_acct('Checking')],
        [
          _group([
            _split({'type': 'reconciliation'}),
            _split({'amount': 'abc'}),
            _split({'date': '2026'}),
            _split({'source_name': 'Loan', 'destination_name': 'Shop'}),
          ]),
        ],
      );
      expect(d.accounts, isEmpty);
      expect(d.skipped, 1);
    });

    test('uses the group title when a split has no description', () {
      final d = fireflyRows(
        [_acct('Checking')],
        [
          _group([
            _split({'description': ''}),
          ], title: 'Rent split'),
        ],
      );
      expect(d.accounts.single.rows.single[2], 'Rent split');
    });
  });

  test('fireflyCsv quotes cells with commas', () {
    final csv = utf8.decode(
      fireflyCsv([
        ['2026-03-04', '12.50', 'Coffee, "large"', 'EUR', 'withdrawal', ''],
      ]),
    );
    expect(csv.split('\n'), [
      'date,amount,description,currency_code,type,category_name',
      '2026-03-04,12.50,"Coffee, ""large""",EUR,withdrawal,',
    ]);
  });

  test('write reuses an account by name and creates the others', () async {
    final d = fireflyRows(
      [_acct('Checking'), _acct('Savings', 'USD')],
      [
        _group([
          _split({}),
          _split({
            'type': 'deposit',
            'source_name': 'X',
            'destination_name': 'Savings',
          }),
        ]),
      ],
    );
    final repo = _FakeRepo({'checking': 'acc-1'});
    final summary = await const FireflySource().write(
      d,
      repo,
      SourceCtx(
        dio: Dio(),
        base: 'http://ff.lan',
        key: 'k',
        cancel: CancelToken(),
      ),
    );
    expect(repo.created, ['Savings/USD']);
    expect(repo.uploads.keys, ['acc-1', 'new-Savings']);
    expect(summary.imported, 4);
    expect(summary.skipped, 2);
  });
}
