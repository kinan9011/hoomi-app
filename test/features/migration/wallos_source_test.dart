import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/migration/data/live_source.dart';
import 'package:hoomi_app/features/migration/data/migration_repository.dart';
import 'package:hoomi_app/features/migration/data/source_error.dart';
import 'package:hoomi_app/features/migration/data/wallos_source.dart';
import 'package:hoomi_app/features/migration/models/migration_models.dart';

const _currencies = [
  {'id': 1, 'code': 'EUR'},
  {'id': 2, 'code': 'USD'},
];

Map<String, Object?> _sub(Map<String, Object?> over) => {
  'name': 'Netflix',
  'price': 12.99,
  'currency_id': 2,
  'start_date': '2024-01-15',
  'next_payment': '2026-11-15',
  'cycle': 3,
  'frequency': 1,
  'auto_renew': 1,
  'notes': 'family plan',
  'payment_method_name': 'Visa',
  'category_name': 'Entertainment',
  'url': 'https://netflix.com',
  'inactive': 0,
  ...over,
};

class _FakeRepo extends MigrationRepository {
  _FakeRepo(this.have) : super(Dio());

  final Set<String> have;
  final committed = <List<Map<String, Object?>>>[];

  @override
  Future<Set<String>> subscriptionKeys({CancelToken? cancelToken}) async => {
    ...have,
  };

  @override
  Future<ImportSummary> commitSubscriptions(
    List<Map<String, Object?>> rows, {
    CancelToken? cancelToken,
  }) async {
    committed.add(rows);
    return ImportSummary(imported: rows.length);
  }
}

void main() {
  group('wallosCycle', () {
    test('maps Wallos cycles and frequencies to Hoomi cycles', () {
      expect(wallosCycle(3, 1), ('monthly', null));
      expect(wallosCycle(3, 3), ('quarterly', null));
      expect(wallosCycle(3, 12), ('yearly', null));
      expect(wallosCycle(3, 2), ('custom', 60));
      expect(wallosCycle(4, 1), ('yearly', null));
      expect(wallosCycle(2, 1), ('weekly', null));
      expect(wallosCycle(1, 7), ('weekly', null));
      expect(wallosCycle(1, 10), ('custom', 10));
      expect(wallosCycle('Monthly', '1'), ('monthly', null));
    });
  });

  group('wallosRows', () {
    test('maps one subscription to the create shape', () {
      final d = wallosRows([_sub({})], _currencies);
      expect(d.errors, isEmpty);
      final r = d.rows.single;
      expect(r['name'], 'Netflix');
      expect(r['amount'], 12.99);
      expect(r['currency'], 'USD');
      expect(r['billingCycle'], 'monthly');
      expect(r.containsKey('customDays'), isFalse);
      expect(r['nextBilling'], '2026-11-15T00:00:00Z');
      expect(r['startedAt'], '2024-01-15T00:00:00Z');
      expect(r['category'], 'entertainment');
      expect(r['paymentMethod'], 'Visa');
      expect(r['autoRenew'], isTrue);
    });

    test('skips inactive, reports rows without currency or date', () {
      final d = wallosRows([
        _sub({'inactive': 1}),
        _sub({'name': 'NoCur', 'currency_id': 99}),
        _sub({'name': 'NoDate', 'next_payment': '', 'start_date': ''}),
        _sub({'name': 'Gym', 'category_name': 'No category'}),
      ], _currencies);
      expect(d.skipped, 1);
      expect(d.errors, hasLength(2));
      expect(d.rows.map((r) => r['name']), ['Gym']);
      expect(d.rows.single['category'], 'other');
    });

    test('falls back to the other date and string prices', () {
      final d = wallosRows([
        _sub({'next_payment': '0000-00-00', 'price': '4,50'}),
      ], _currencies);
      expect(d.rows.single['nextBilling'], '2024-01-15T00:00:00Z');
      expect(d.rows.single['amount'], 4.5);
    });
  });

  group('wallosList', () {
    test('rejects a refused key and unknown replies', () {
      expect(
        () => wallosList({'success': false, 'title': 'bad'}, 'subscriptions'),
        throwsA(
          isA<SourceException>().having(
            (e) => e.kind,
            'kind',
            SourceErrorKind.unauthorized,
          ),
        ),
      );
      expect(
        () => wallosList('<html>', 'subscriptions'),
        throwsA(isA<SourceException>()),
      );
      expect(wallosList({'subscriptions': []}, 'subscriptions'), isEmpty);
    });
  });

  group('WallosSource.write', () {
    SourceCtx ctx() => SourceCtx(
      dio: Dio(),
      base: 'http://wallos.lan',
      key: 'k',
      cancel: CancelToken(),
    );

    test('skips what Hoomi already has and what repeats in the file', () async {
      final data = wallosRows([
        _sub({}),
        _sub({'name': 'Spotify'}),
        _sub({'name': 'spotify '}),
      ], _currencies);
      final repo = _FakeRepo({wallosKey('Netflix', 'USD')});
      final summary = await const WallosSource().write(data, repo, ctx());
      expect(repo.committed, hasLength(1));
      expect(repo.committed.single.map((r) => r['name']), ['Spotify']);
      expect(summary.imported, 1);
      expect(summary.skipped, 2);
    });

    test('sends at most 500 rows per commit', () async {
      final data = wallosRows([
        for (var i = 0; i < 1001; i++) _sub({'name': 'S$i'}),
      ], _currencies);
      final repo = _FakeRepo({});
      final summary = await const WallosSource().write(data, repo, ctx());
      expect(repo.committed.map((c) => c.length), [500, 500, 1]);
      expect(summary.imported, 1001);
    });
  });
}
