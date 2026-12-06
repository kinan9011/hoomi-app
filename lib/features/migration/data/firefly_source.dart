import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../core/api/migration_api_paths.dart';
import '../models/migration_models.dart';
import 'live_source.dart';
import 'migration_errors.dart';
import 'migration_repository.dart';
import 'source_error.dart';

/// A Firefly III asset account and its transactions as expenses-importer
/// rows (`date, amount, description, currency_code, type, category_name`).
class FireflyAccount {
  FireflyAccount(this.name, this.currency);

  final String name;
  final String currency;
  final List<List<String>> rows = [];
}

class FireflyData {
  const FireflyData({required this.accounts, this.skipped = 0});

  /// Asset accounts that have at least one transaction.
  final List<FireflyAccount> accounts;

  /// Splits between no asset account at all (liabilities, expense to revenue).
  final int skipped;

  int get transactions => accounts.fold(0, (n, a) => n + a.rows.length);
}

/// Firefly III: asset accounts and transactions over the JSON:API, written
/// through Hoomi's `firefly` expenses importer, one upload per account.
class FireflySource implements LiveSource {
  const FireflySource();

  static const int _pageSize = 50;

  @override
  Future<Object> read(SourceCtx ctx) async {
    final accounts = await _all(
      ctx,
      MigrationApiPaths.fireflyAccounts,
      query: {'type': 'asset'},
    );
    final groups = await _all(
      ctx,
      MigrationApiPaths.fireflyTransactions,
      progress: true,
    );
    return fireflyRows(accounts, groups);
  }

  @override
  Map<LiveKind, int> counts(Object data) => {
    LiveKind.accounts: (data as FireflyData).accounts.length,
    LiveKind.transactions: data.transactions,
  };

  @override
  Future<ImportSummary> write(
    Object data,
    MigrationRepository repo,
    SourceCtx ctx,
  ) async {
    final d = data as FireflyData;
    final existing = await repo.expenseAccounts(cancelToken: ctx.cancel);
    var imported = 0;
    var skipped = d.skipped;
    final errors = <String>[];
    ctx.progress?.call(0, d.accounts.length);
    for (var i = 0; i < d.accounts.length; i++) {
      final a = d.accounts[i];
      try {
        final id =
            existing[a.name.trim().toLowerCase()] ??
            await repo.createExpenseAccount(
              a.name,
              a.currency,
              cancelToken: ctx.cancel,
            );
        final res = await repo.importExpensesCsv(
          fireflyCsv(a.rows),
          format: 'firefly',
          accountId: id,
          filename: 'firefly.csv',
          cancelToken: ctx.cancel,
        );
        imported += res.imported;
        skipped += res.skipped;
        errors.addAll([for (final e in res.errors) '${a.name}: $e']);
      } catch (e) {
        if (e is SourceException ||
            (e is DioException && e.type == DioExceptionType.cancel)) {
          rethrow;
        }
        // One account failing must not stop the others.
        final c = classifyMigrationError(e);
        errors.add('${a.name}: ${c.detail ?? e}');
      }
      ctx.progress?.call(i + 1, d.accounts.length);
    }
    return ImportSummary(imported: imported, skipped: skipped, errors: errors);
  }

  /// All `data[]` of a paginated JSON:API list.
  Future<List<Object?>> _all(
    SourceCtx ctx,
    String path, {
    Map<String, Object?> query = const {},
    bool progress = false,
  }) async {
    final out = <Object?>[];
    var pages = 1;
    for (var page = 1; page <= pages && page <= 2000; page++) {
      final reply = await sourceGet(
        ctx,
        path,
        query: {...query, 'page': page, 'limit': _pageSize},
        headers: {
          'Authorization': bearerHeader(ctx.key),
          'Accept': 'application/vnd.api+json',
        },
      );
      if (reply is! Map || reply['data'] is! List) {
        throw const SourceException(SourceErrorKind.notRecognised);
      }
      out.addAll(reply['data'] as List);
      final meta = reply['meta'];
      final p = meta is Map ? meta['pagination'] : null;
      final total = p is Map ? p['total_pages'] : null;
      if (total is num && total > pages) pages = total.toInt();
      if (progress) ctx.progress?.call(page, pages);
    }
    return out;
  }
}

/// Groups Firefly transactions by the asset account they touch.
///
/// A split from an asset account is a withdrawal, one into an asset account a
/// deposit, so a transfer between two assets becomes one of each. Reconciliations
/// are skipped.
FireflyData fireflyRows(List<Object?> accounts, List<Object?> groups) {
  final byName = <String, FireflyAccount>{};
  for (final a in accounts) {
    final attrs = a is Map ? a['attributes'] : null;
    if (attrs is! Map) continue;
    final name = '${attrs['name'] ?? ''}'.trim();
    if (name.isEmpty) continue;
    final cur = '${attrs['currency_code'] ?? ''}'.trim();
    byName[name] = FireflyAccount(name, cur.isEmpty ? 'EUR' : cur);
  }
  var skipped = 0;
  for (final g in groups) {
    final attrs = g is Map ? g['attributes'] : null;
    final splits = attrs is Map ? attrs['transactions'] : null;
    if (splits is! List) continue;
    for (final s in splits) {
      if (s is! Map) continue;
      final type = '${s['type']}'.toLowerCase();
      final date = '${s['date'] ?? ''}';
      final amount = '${s['amount'] ?? ''}'.trim();
      if (type == 'reconciliation' ||
          date.length < 10 ||
          double.tryParse(amount) == null) {
        continue;
      }
      final desc = '${s['description'] ?? ''}'.trim().isNotEmpty
          ? '${s['description']}'
          : '${attrs is Map ? attrs['group_title'] ?? '' : ''}';
      final cur = '${s['currency_code'] ?? ''}';
      final cat = '${s['category_name'] ?? ''}';
      List<String> row(String kind) => [
        date.substring(0, 10),
        amount,
        desc,
        cur,
        kind,
        cat,
      ];
      final from = byName['${s['source_name']}'.trim()];
      final to = byName['${s['destination_name']}'.trim()];
      if (from == null && to == null) {
        skipped++;
        continue;
      }
      from?.rows.add(row('withdrawal'));
      to?.rows.add(row('deposit'));
    }
  }
  return FireflyData(
    accounts: [
      for (final a in byName.values)
        if (a.rows.isNotEmpty) a,
    ],
    skipped: skipped,
  );
}

const _csvHeader = 'date,amount,description,currency_code,type,category_name';

/// The CSV the `firefly` expenses importer reads.
Uint8List fireflyCsv(List<List<String>> rows) => Uint8List.fromList(
  utf8.encode(
    [_csvHeader, for (final r in rows) r.map(_cell).join(',')].join('\n'),
  ),
);

String _cell(String s) =>
    s.contains(RegExp(r'[",\r\n]')) ? '"${s.replaceAll('"', '""')}"' : s;
