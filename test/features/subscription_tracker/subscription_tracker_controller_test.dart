import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_list_controller.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/core/utils/subscription_http_url.dart';
import 'package:mocktail/mocktail.dart';

class _MockSubscriptionTrackerRepository extends Mock
    implements SubscriptionTrackerRepository {}

class _FakeSubscriptionListQuery extends Fake
    implements SubscriptionListQuery {}

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeSubscriptionListQuery());
  });

  // ─── State initial ──────────────────────────────────────────────────────────

  group('SubscriptionTrackerListState', () {
    test('initial status is initial', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.status, SubscriptionTrackerListStatus.initial);
    });

    test('isRefreshing starts false', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.isRefreshing, isFalse);
    });

    test('allSubscriptions is empty', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.allSubscriptions, isEmpty);
    });

    test('filteredSubscriptions is empty', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.filteredSubscriptions, isEmpty);
    });

    test('searchQuery is empty', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.searchQuery, '');
    });

    test('createStatus is idle', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.createStatus, SubscriptionTrackerMutationStatus.idle);
    });
  });

  // ─── Controller ────────────────────────────────────────────────────────────

  group('SubscriptionTrackerListController', () {
    late _MockSubscriptionTrackerRepository repository;
    late SubscriptionTrackerListController controller;

    setUp(() {
      repository = _MockSubscriptionTrackerRepository();
      controller = SubscriptionTrackerListController(
        repository: repository,
        cancelToken: CancelToken(),
      );
    });

    tearDown(() => controller.dispose());

    test('initial state', () {
      expect(controller.state.status, SubscriptionTrackerListStatus.initial);
      expect(controller.state.isRefreshing, isFalse);
    });

    test('load → empty', () async {
      when(
        () => repository.fetchSubscriptions(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const PaginatedSubscriptions());
      await controller.load();
      expect(controller.state.status, SubscriptionTrackerListStatus.empty);
    });

    test('load → failure on error', () async {
      when(
        () => repository.fetchSubscriptions(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('network'));
      await controller.load();
      expect(controller.state.status, SubscriptionTrackerListStatus.failure);
    });

    test('load → 404 not-found handled', () async {
      when(
        () => repository.fetchSubscriptions(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const NotFoundException(message: 'missing', code: 'not_found'),
      );
      await controller.load();
      expect(controller.state.status, SubscriptionTrackerListStatus.failure);
    });
  });

  // ─── SubscriptionListQuery ──────────────────────────────────────────────────

  group('SubscriptionListQuery', () {
    test('default toQueryParameters is empty', () {
      const q = SubscriptionListQuery();
      expect(q.toQueryParameters(), isEmpty);
    });

    test('limit + offset produced', () {
      const q = SubscriptionListQuery(limit: 100, offset: 200);
      final p = q.toQueryParameters();
      expect(p['limit'], 100);
      expect(p['offset'], 200);
      expect(p.containsKey('unbounded'), isFalse);
    });

    test('unbounded emits true', () {
      const q = SubscriptionListQuery(unbounded: true);
      expect(q.toQueryParameters()['unbounded'], 'true');
    });

    test('empty string search is omitted', () {
      const q = SubscriptionListQuery(search: '');
      expect(q.toQueryParameters().containsKey('search'), isFalse);
    });

    test('visibility maps to name', () {
      const q = SubscriptionListQuery(
        visibility: SubscriptionVisibility.hidden,
      );
      expect(q.toQueryParameters()['visibility'], 'hidden');
    });

    test('server filters and sort are sent', () {
      const q = SubscriptionListQuery(
        search: ' netflix ',
        category: 'media',
        tag: 'streaming',
        status: 'active',
        due: 7,
        pausedOnly: false,
        risk: true,
        sortKey: 'amount',
        sortAsc: false,
        visibility: SubscriptionVisibility.hidden,
        limit: 50,
        offset: 0,
      );
      final p = q.toQueryParameters();
      expect(p, {
        'search': 'netflix',
        'category': 'media',
        'tag': 'streaming',
        'status': 'active',
        'due': 7,
        'risk': true,
        'sortKey': 'amount',
        'sortAsc': false,
        'visibility': 'hidden',
        'limit': 50,
        'offset': 0,
      });
    });

    test('status: pausedOnly wins, all is omitted, inactive is cancelled', () {
      expect(
        const SubscriptionListQuery(
          status: 'cancelled',
        ).toQueryParameters()['status'],
        'cancelled',
      );
      expect(
        const SubscriptionListQuery(status: 'all').toQueryParameters(),
        isEmpty,
      );
      expect(
        const SubscriptionListQuery(
          status: 'active',
          pausedOnly: true,
        ).toQueryParameters()['status'],
        'paused',
      );
      expect(
        const SubscriptionListQuery(
          status: 'inactive',
        ).toQueryParameters()['status'],
        'cancelled',
      );
      expect(const SubscriptionListQuery(due: 0).toQueryParameters(), isEmpty);
    });
  });

  // ─── JSON Round-trip ────────────────────────────────────────────────────────

  group('TrackedSubscriptionOut fromJson', () {
    test('parses tags + activity metadata', () {
      final json = {
        'id': 'sub-1',
        'name': 'Netflix',
        'category': 'media',
        'amount': 12.99,
        'currency': 'USD',
        'billingCycle': 'monthly',
        'nextBilling': '2026-08-01T00:00:00Z',
        'startedAt': '2026-01-01T00:00:00Z',
        'tags': ['streaming', 'media'],
        'visibility': 'shared', // not in the backend allow-list
        'autoRenew': true,
        'isPaused': false,
        'monthlyAmount': 12.99,
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-07-01T00:00:00Z',
      };
      final out = TrackedSubscriptionOut.fromJson(json);
      expect(out.tags, ['streaming', 'media']);
      expect(out.visibility, SubscriptionVisibility.home);
    });

    test('metadata JSON string decoded', () {
      final activityJson = {
        'id': 'a1',
        'eventType': 'paused',
        'message': 'paused until',
        'metadata': '{"pausedUntil":"2026-08-01T00:00:00Z"}',
        'createdAt': '2026-07-10T00:00:00Z',
      };
      final ev = SubscriptionActivityEventOut.fromJson(activityJson);
      expect(ev.metadata['pausedUntil'], '2026-08-01T00:00:00Z');
    });

    test('metadata already a map passes through', () {
      final activityJson = {
        'id': 'a1',
        'eventType': 'created',
        'metadata': {'reason': 'first_run'},
      };
      final ev = SubscriptionActivityEventOut.fromJson(activityJson);
      expect(ev.metadata['reason'], 'first_run');
    });

    test('metadata null yields empty map', () {
      final activityJson = {'id': 'a1', 'eventType': 'created'};
      final ev = SubscriptionActivityEventOut.fromJson(activityJson);
      expect(ev.metadata, isEmpty);
    });

    test('metadata malformed JSON falls back to empty', () {
      final activityJson = {
        'id': 'a1',
        'eventType': 'created',
        'metadata': '{not-json',
      };
      final ev = SubscriptionActivityEventOut.fromJson(activityJson);
      expect(ev.metadata, isEmpty);
    });
  });

  // ─── TrackedSubscriptionUpdate clear* flags ────────────────────────────────

  group('TrackedSubscriptionUpdate', () {
    test('clearUrl flag survives toJson', () {
      final u = TrackedSubscriptionUpdate(url: 'https://x', clearUrl: true);
      final j = u.toJson();
      expect(j['clearUrl'], true);
      expect(j['url'], 'https://x');
    });

    test('clearCustomDays round-trip', () {
      final u = TrackedSubscriptionUpdate(
        customDays: 30,
        clearCustomDays: true,
        billingCycle: 'monthly',
      );
      final j = u.toJson();
      expect(j['clearCustomDays'], true);
      expect(j['billingCycle'], 'monthly');
    });
  });

  // ─── URL validator ─────────────────────────────────────────────────────────

  group('SubscriptionHttpUrl', () {
    test('null is valid (treat as empty)', () {
      expect(SubscriptionHttpUrl.isValid(null), isTrue);
    });

    test('empty is valid', () {
      expect(SubscriptionHttpUrl.isValid(''), isTrue);
    });

    test('http accepted', () {
      expect(SubscriptionHttpUrl.isValid('http://x.com'), isTrue);
    });

    test('https accepted', () {
      expect(SubscriptionHttpUrl.isValid('https://x.com'), isTrue);
    });

    test('javascript: rejected', () {
      expect(SubscriptionHttpUrl.isValid('javascript:alert(1)'), isFalse);
    });

    test('data: rejected', () {
      expect(SubscriptionHttpUrl.isValid('data:text/plain,a'), isFalse);
    });

    test('file: rejected', () {
      expect(SubscriptionHttpUrl.isValid('file:///etc/passwd'), isFalse);
    });

    test('mailto: rejected', () {
      expect(SubscriptionHttpUrl.isValid('mailto:x@y.com'), isFalse);
    });

    test('garbage rejected', () {
      expect(SubscriptionHttpUrl.isValid('https://'), isFalse);
    });
  });

  // ─── TrackedSubscriptionCreate ↔ Out symmetry ───────────────────────────────

  group('TrackedSubscriptionCreate', () {
    test('Create + visibility default home', () {
      final c = TrackedSubscriptionCreate(
        name: 'X',
        category: 'media',
        amount: 10,
        currency: 'usd',
        billingCycle: 'monthly',
        nextBilling: DateTime.utc(2026, 8, 1),
        startedAt: DateTime.utc(2026, 1, 1),
      );
      expect(c.visibility, SubscriptionVisibility.home);
      expect(c.tags, isEmpty);
    });
  });

  // ─── DateTime serialization (regression: Go RFC3339 parse failure) ─────────

  group('TrackedSubscriptionCreate toJson', () {
    test('required DateTime fields serialize with UTC timezone', () {
      final c = TrackedSubscriptionCreate(
        name: 'X',
        category: 'media',
        amount: 10,
        currency: 'usd',
        billingCycle: 'monthly',
        nextBilling: DateTime(2026, 8, 10, 14, 17, 9, 810, 246),
        startedAt: DateTime(2026, 1, 1, 12, 0, 0),
      );
      final j = c.toJson();
      final next = j['nextBilling'] as String;
      final started = j['startedAt'] as String;
      expect(next, contains(RegExp(r'(Z|[+-]\d{2}:\d{2})$')));
      expect(started, contains(RegExp(r'(Z|[+-]\d{2}:\d{2})$')));
    });

    test('nullable DateTime fields serialize with UTC timezone', () {
      final c = TrackedSubscriptionUpdate(
        cancelBy: DateTime(2026, 8, 10, 14, 17, 9, 810, 246),
      );
      final j = c.toJson();
      final cancel = j['cancelBy'] as String?;
      expect(cancel, isNotNull);
      expect(cancel, contains(RegExp(r'(Z|[+-]\d{2}:\d{2})$')));
    });
  });

  group('TrackedSubscriptionOut toJson', () {
    test('required DateTime fields serialize with UTC timezone', () {
      final out = TrackedSubscriptionOut(
        id: 's1',
        name: 'X',
        category: 'media',
        amount: 10,
        currency: 'USD',
        billingCycle: 'monthly',
        nextBilling: DateTime(2026, 8, 10, 14, 17, 9, 810, 246),
        startedAt: DateTime(2026, 1, 1, 12, 0, 0),
      );
      final j = out.toJson();
      final next = j['nextBilling'] as String;
      final started = j['startedAt'] as String;
      expect(next, contains(RegExp(r'(Z|[+-]\d{2}:\d{2})$')));
      expect(started, contains(RegExp(r'(Z|[+-]\d{2}:\d{2})$')));
    });
  });
}
