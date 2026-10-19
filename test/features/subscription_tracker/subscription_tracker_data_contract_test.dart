// Contract tests against the real Go backend shapes
// (modules/subscriptions/backend/repo/repo_subscription.go).
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_stats_provider.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';

/// Records requests and answers with a canned JSON body.
class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this.respond);

  final Object? Function(RequestOptions options) respond;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final body = respond(options);
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      body == null ? 204 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> _subJson({
  String id = 'sub-1',
  String nextBilling = '2026-08-01T00:00:00Z',
}) => {
  'id': id,
  'name': 'Netflix',
  'provider': 'Netflix Inc',
  'url': null,
  'icon': null,
  'category': 'streaming',
  'amount': 12.99,
  'currency': 'EUR',
  'billingCycle': 'monthly',
  'customDays': null,
  'nextBilling': nextBilling,
  'startedAt': '2026-01-01T00:00:00Z',
  'cancelledAt': null,
  'pausedAt': null,
  'pausedUntil': null,
  'isPaused': false,
  'autoRenew': true,
  'paymentMethod': null,
  'contractDuration': '',
  'cancelBy': null,
  'notes': '',
  'tags': null, // Go nil slice
  'visibility': 'home',
  'monthlyAmount': 12.99,
  'createdAt': '2026-01-01T10:00:00Z',
  'updatedAt': '2026-07-01T10:00:00Z',
};

final _rfc3339Midnight = RegExp(r'^\d{4}-\d{2}-\d{2}T00:00:00Z$');

void main() {
  group('calendar dates', () {
    test('UTC midnight keeps its calendar day as a local date', () {
      final d = nullableCalendarDateFromJson('2026-08-01T00:00:00Z')!;
      expect(d.isUtc, isFalse);
      expect([d.year, d.month, d.day, d.hour], [2026, 8, 1, 0]);
    });

    test('legacy local-midnight-as-UTC values use the local day', () {
      const raw = '2026-07-31T22:00:00Z';
      final local = DateTime.parse(raw).toLocal();
      final d = nullableCalendarDateFromJson(raw)!;
      expect([d.year, d.month, d.day], [local.year, local.month, local.day]);
    });

    test('Go zero time, empty and garbage are null', () {
      expect(nullableCalendarDateFromJson('0001-01-01T00:00:00Z'), isNull);
      expect(nullableCalendarDateFromJson(''), isNull);
      expect(nullableCalendarDateFromJson('not a date'), isNull);
      expect(nullableCalendarDateFromJson(null), isNull);
    });

    test('writes UTC midnight of the own Y/M/D (no timezone shift)', () {
      expect(calendarDateToJson(DateTime(2026, 11, 1)), '2026-11-01T00:00:00Z');
      expect(
        calendarDateToJson(DateTime(2026, 11, 1, 23, 59)),
        '2026-11-01T00:00:00Z',
      );
      expect(
        calendarDateToJson(DateTime.utc(2026, 11, 1)),
        '2026-11-01T00:00:00Z',
      );
    });

    test('round-trip is stable', () {
      final out = TrackedSubscriptionOut.fromJson(_subJson());
      final again = TrackedSubscriptionOut.fromJson(out.toJson());
      expect(again.nextBilling, out.nextBilling);
      expect(out.toJson()['nextBilling'], '2026-08-01T00:00:00Z');
    });
  });

  group('TrackedSubscriptionOut', () {
    test('parses the backend shape incl. nil slices and null pointers', () {
      final out = TrackedSubscriptionOut.fromJson(_subJson());
      expect(out.tags, isEmpty);
      expect(out.url, isNull);
      expect(out.nextBilling, DateTime(2026, 8, 1));
      expect(out.startedAt, DateTime(2026, 1, 1));
      expect(out.monthlyAmount, 12.99);
      expect(out.createdAt!.isUtc, isFalse, reason: 'timestamps are local');
    });

    test('unknown visibility falls back to home instead of throwing', () {
      final out = TrackedSubscriptionOut.fromJson({
        ..._subJson(),
        'visibility': 'shared',
      });
      expect(out.visibility, SubscriptionVisibility.home);
    });
  });

  group('request bodies', () {
    test('create sends RFC3339 calendar dates (Go time.Time)', () {
      final json = TrackedSubscriptionCreate(
        name: 'X',
        category: 'other',
        amount: 9.5,
        currency: 'EUR',
        billingCycle: 'monthly',
        nextBilling: DateTime(2026, 11, 1),
        startedAt: DateTime(2026, 10, 12, 15, 30),
        cancelBy: DateTime(2026, 10, 25),
      ).toJson();
      expect(json['nextBilling'], '2026-11-01T00:00:00Z');
      expect(json['startedAt'], '2026-10-12T00:00:00Z');
      expect(json['cancelBy'], '2026-10-25T00:00:00Z');
      expect(json['visibility'], 'home');
      expect(json['amount'], 9.5);
    });

    test('update omits nulls (PATCH semantics) and sends RFC3339 dates', () {
      final json = TrackedSubscriptionUpdate(
        name: 'New',
        nextBilling: DateTime(2026, 12, 3),
      ).toJson();
      expect(json, {'name': 'New', 'nextBilling': '2026-12-03T00:00:00Z'});
    });

    test('update clear flags are sent', () {
      final json = const TrackedSubscriptionUpdate(
        clearCancelBy: true,
        clearPaymentMethod: true,
      ).toJson();
      expect(json, {'clearCancelBy': true, 'clearPaymentMethod': true});
    });

    test('pause body is {} without a date and RFC3339 with one', () {
      expect(const TrackedSubscriptionPauseInput().toJson(), isEmpty);
      final json = TrackedSubscriptionPauseInput(
        pauseUntil: DateTime(2026, 11, 15),
      ).toJson();
      expect(json['pauseUntil'], matches(_rfc3339Midnight));
    });

    test('document date is RFC3339', () {
      final json = SubscriptionDocumentCreate(
        title: 'Invoice',
        documentDate: DateTime(2026, 10, 1),
      ).toJson();
      expect(json['documentDate'], '2026-10-01T00:00:00Z');
    });
  });

  group('SubscriptionTrackerStats', () {
    // Exact GET /subscriptions/stats shape (ST4): no overall totals; lists
    // come sorted by monthlyTotal desc; byCategory is per (category,
    // currency); the top-level lastMonthTotal adds currencies together.
    Map<String, dynamic> statsJson() => {
      'lastMonthTotal': 40.0,
      'nextPayment': _subJson(),
      'byCategory': [
        {
          'category': 'streaming',
          'currency': 'EUR',
          'monthlyTotal': 25.5,
          'count': 2,
        },
        {
          'category': 'streaming',
          'currency': 'USD',
          'monthlyTotal': 10.0,
          'count': 1,
        },
      ],
      'byCurrency': [
        {
          'currency': 'EUR',
          'monthlyTotal': 25.5,
          'yearlyTotal': 306.0,
          'lastMonthTotal': 30.0,
          'count': 2,
        },
        {
          'currency': 'USD',
          'monthlyTotal': 10.0,
          'yearlyTotal': 120.0,
          'lastMonthTotal': 10.0,
          'count': 1,
        },
      ],
      'activeCount': 3,
      'cancelledCount': 1,
    };

    test('takes totals from the largest currency, never mixing', () {
      final s = SubscriptionTrackerStats.fromJson(statsJson());
      expect(s.primaryCurrency, 'EUR');
      expect(s.monthlyTotal, 25.5);
      expect(s.yearlyTotal, 306.0);
      // EUR's last month, not the cross-currency 40.
      expect(s.lastMonthTotal, 30.0);
      expect(s.hasMultipleCurrencies, isTrue);
      expect(s.byCurrency.map((c) => c.currency), ['EUR', 'USD']);
      expect(s.byCategory.map((c) => (c.category, c.currency)), [
        ('streaming', 'EUR'),
        ('streaming', 'USD'),
      ]);
      expect(s.nextPayment!.id, 'sub-1');
    });

    test('empty group (Go nil slices) yields zero totals', () {
      final s = SubscriptionTrackerStats.fromJson({
        'lastMonthTotal': 0,
        'nextPayment': null,
        'byCategory': null,
        'byCurrency': null,
        'activeCount': 0,
        'cancelledCount': 0,
      });
      expect(s.monthlyTotal, 0);
      expect(s.yearlyTotal, 0);
      expect(s.primaryCurrency, isNull);
      expect(s.byCurrency, isEmpty);
    });

    test('server-provided totals win if the backend ever sends them', () {
      final s = SubscriptionTrackerStats.fromJson({
        ...statsJson(),
        'monthlyTotal': 99.0,
        'yearlyTotal': 1000.0,
      });
      expect(s.monthlyTotal, 99.0);
      expect(s.yearlyTotal, 1000.0);
    });
  });

  group('subscriptionMonthlyAmount mirrors backend normalizeToMonthly', () {
    test('cycles', () {
      expect(subscriptionMonthlyAmount(10, 'monthly'), 10);
      expect(subscriptionMonthlyAmount(10, 'weekly'), 43.48);
      expect(subscriptionMonthlyAmount(30, 'quarterly'), 10);
      expect(subscriptionMonthlyAmount(100, 'yearly'), 8.33);
      expect(subscriptionMonthlyAmount(10, 'custom', customDays: 15), 20);
      expect(subscriptionMonthlyAmount(10, 'custom'), 10);
      expect(subscriptionMonthlyAmount(10, 'unknown'), 10);
    });
  });

  group('other response shapes', () {
    test('import result with nil errors', () {
      final r = SubscriptionsImportResult.fromJson({
        'created': 2,
        'failed': 0,
        'errors': null,
      });
      expect(r.errors, isEmpty);
    });

    test('calendar days map', () {
      final c = SubscriptionCalendarOut.fromJson({
        'days': {
          '2026-08-01': [_subJson()],
        },
      });
      expect(c.days['2026-08-01']!.single.name, 'Netflix');
    });

    test('contract-ending row flattens the embedded SubscriptionOut', () {
      final c = SubscriptionContractEndingOut.fromJson({
        ..._subJson(),
        'contractEndDate': '2026-12-31T00:00:00Z',
      });
      expect(c.contractEndDate, DateTime(2026, 12, 31));
    });
  });

  group('export request normalization', () {
    Map<String, dynamic> norm(SubscriptionExportRequest r) =>
        SubscriptionTrackerRepository.normalizeExportRequest(r);

    test('inactive → cancelled, all → omitted', () {
      expect(
        norm(const SubscriptionExportRequest(status: 'inactive'))['status'],
        'cancelled',
      );
      expect(
        norm(const SubscriptionExportRequest(status: 'all')),
        isNot(contains('status')),
      );
    });

    test('due 7d → 7; unknown due dropped (backend would 400)', () {
      expect(norm(const SubscriptionExportRequest(due: '7d'))['due'], '7');
      expect(
        norm(const SubscriptionExportRequest(due: 'none')),
        isNot(contains('due')),
      );
    });

    test('nulls and blanks are omitted', () {
      expect(norm(const SubscriptionExportRequest(category: '  ')), {
        'format': 'csv',
        'subscriptionIds': <String>[],
      });
    });
  });

  group('repository wire format', () {
    late _RecordingAdapter adapter;
    late SubscriptionTrackerRepository repo;

    setUp(() {
      adapter = _RecordingAdapter((options) {
        final path = options.path;
        if (options.method == 'DELETE') return null;
        if (path.endsWith('/monthly-history')) return <Object>[];
        if (path.endsWith('/subscriptions') && options.method == 'GET') {
          final offset = options.queryParameters['offset'] as int? ?? 0;
          final count = offset == 0 ? 100 : 20;
          return {
            'data': [
              for (var i = 0; i < count; i++) _subJson(id: 's${offset + i}'),
            ],
            'total': 120,
          };
        }
        return _subJson();
      });
      final dio = Dio(BaseOptions(baseUrl: 'http://test'))
        ..httpClientAdapter = adapter;
      repo = SubscriptionTrackerRepository(dio);
    });

    test('cancel / reactivate / resume send a {} JSON body', () async {
      await repo.cancelSubscription('a');
      await repo.reactivateSubscription('a');
      await repo.resumeSubscription('a');
      for (final r in adapter.requests) {
        expect(r.method, 'POST');
        expect(r.data, isA<Map<String, dynamic>>());
        expect(r.data, isEmpty);
      }
      expect(adapter.requests.map((r) => r.path), [
        '/api/v1/subscriptions/a/cancel',
        '/api/v1/subscriptions/a/reactivate',
        '/api/v1/subscriptions/a/resume',
      ]);
    });

    test('pause without date sends {}; with date sends RFC3339', () async {
      await repo.pauseSubscription('a');
      await repo.pauseSubscription('a', pauseUntil: DateTime(2026, 11, 2));
      expect(adapter.requests[0].data, isEmpty);
      expect(adapter.requests[1].data, {'pauseUntil': '2026-11-02T00:00:00Z'});
    });

    test('update is PUT with only the changed fields', () async {
      await repo.updateSubscription(
        'a',
        const TrackedSubscriptionUpdate(amount: 5),
      );
      final r = adapter.requests.single;
      expect(r.method, 'PUT');
      expect(r.data, {'amount': 5.0});
    });

    test('monthly history sends months + list filters, no paging', () async {
      await repo.fetchMonthlyHistory(
        months: 40,
        filter: const SubscriptionListQuery(
          category: 'x',
          active: true,
          pausedOnly: true,
          sortKey: 'name',
          limit: 10,
        ),
      );
      expect(adapter.requests.single.queryParameters, {
        'category': 'x',
        'active': true,
        'status': 'paused',
        'months': 24,
      });
    });

    test('monthly history provider passes the filters', () async {
      final container = ProviderContainer(
        overrides: [
          subscriptionTrackerRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);
      await container.read(
        subscriptionTrackerMonthlyHistoryProvider(
          const SubscriptionHistoryQuery(months: 6, category: 'video'),
        ).future,
      );
      expect(adapter.requests.single.queryParameters, {
        'category': 'video',
        'months': 6,
      });
    });

    test('fetchAllSubscriptions pages through the 100-row cap', () async {
      final all = await repo.fetchAllSubscriptions(
        query: const SubscriptionListQuery(category: 'streaming'),
      );
      expect(all, hasLength(120));
      expect(adapter.requests.map((r) => r.queryParameters['offset']), [
        0,
        100,
      ]);
      expect(adapter.requests.first.queryParameters['category'], 'streaming');
    });
  });
}
