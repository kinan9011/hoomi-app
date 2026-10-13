import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_detail_controller.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_list_controller.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_stats_provider.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_sync.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';

TrackedSubscriptionOut _sub(
  String id, {
  String name = 'Sub',
  String provider = '',
  List<String> tags = const [],
  bool paused = false,
}) => TrackedSubscriptionOut(
  id: id,
  name: name,
  provider: provider,
  category: 'streaming',
  amount: 10,
  nextBilling: DateTime(2026, 8, 1),
  startedAt: DateTime(2026, 1, 1),
  tags: tags,
  isPaused: paused,
);

/// Hand-rolled fake: counts calls and lets tests script responses.
class _FakeRepo extends Fake implements SubscriptionTrackerRepository {
  List<TrackedSubscriptionOut> items = [_sub('a', name: 'Netflix')];
  int listCalls = 0;
  int statsCalls = 0;
  int detailCalls = 0;
  final List<SubscriptionListQuery> queries = [];
  Completer<PaginatedSubscriptions>? nextListCompleter;
  Object? mutationError;

  @override
  Future<PaginatedSubscriptions> fetchSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async {
    listCalls++;
    queries.add(query);
    final pending = nextListCompleter;
    if (pending != null) {
      nextListCompleter = null;
      return pending.future;
    }
    final offset = query.offset ?? 0;
    final limit = query.limit ?? 100;
    final page = items.skip(offset).take(limit).toList();
    return PaginatedSubscriptions(data: page, total: items.length);
  }

  @override
  Future<TrackedSubscriptionOut> fetchSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    detailCalls++;
    return items.firstWhere(
      (s) => s.id == id,
      orElse: () => throw const NotFoundException(message: 'gone'),
    );
  }

  @override
  Future<SubscriptionDetailInsights> fetchInsights(
    String id, {
    CancelToken? cancelToken,
  }) async => const SubscriptionDetailInsights();

  @override
  Future<SubscriptionTrackerStats> fetchStats({
    CancelToken? cancelToken,
  }) async {
    statsCalls++;
    return const SubscriptionTrackerStats();
  }

  @override
  Future<TrackedSubscriptionOut> createSubscription(
    TrackedSubscriptionCreate request, {
    CancelToken? cancelToken,
  }) async {
    if (mutationError != null) throw mutationError!;
    final created = _sub('new', name: request.name);
    items = [...items, created];
    return created;
  }

  @override
  Future<TrackedSubscriptionOut> updateSubscription(
    String id,
    TrackedSubscriptionUpdate request, {
    CancelToken? cancelToken,
  }) async {
    if (mutationError != null) throw mutationError!;
    final updated = _sub(id, name: request.name ?? 'Sub');
    items = [for (final s in items) s.id == id ? updated : s];
    return updated;
  }

  @override
  Future<TrackedSubscriptionOut> cancelSubscription(
    String id, {
    CancelToken? cancelToken,
  }) async {
    if (mutationError != null) throw mutationError!;
    return items.firstWhere((s) => s.id == id);
  }

  @override
  Future<void> deleteSubscription(String id, {CancelToken? cancelToken}) async {
    if (mutationError != null) throw mutationError!;
    items = items.where((s) => s.id != id).toList();
  }
}

Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  group('list controller', () {
    late _FakeRepo repo;
    late SubscriptionTrackerListController controller;
    final changes = <Object>[];

    setUp(() {
      repo = _FakeRepo();
      changes.clear();
      controller = SubscriptionTrackerListController(
        repository: repo,
        cancelToken: CancelToken(),
        onDataChanged: changes.add,
      );
    });

    tearDown(() => controller.dispose());

    test('pages past the backend 100-row cap', () async {
      repo.items = [for (var i = 0; i < 230; i++) _sub('s$i')];
      await controller.load();
      expect(controller.state.allSubscriptions, hasLength(230));
      expect(repo.queries.map((q) => q.offset), [0, 100, 200]);
      expect(repo.queries.every((q) => q.limit == 100), isTrue);
    });

    test('a stale response cannot overwrite a newer load', () async {
      final slow = Completer<PaginatedSubscriptions>();
      repo.nextListCompleter = slow;
      final first = controller.load();
      repo.items = [_sub('fresh')];
      await controller.load();
      slow.complete(PaginatedSubscriptions(data: [_sub('stale')], total: 1));
      await first;
      expect(controller.state.allSubscriptions.single.id, 'fresh');
    });

    test('search is sent to the server; clearing is instant', () async {
      await controller.load();
      controller.setSearchQuery(' netflix ');
      await Future<void>.delayed(const Duration(milliseconds: 600));
      expect(repo.queries.last.toQueryParameters()['search'], 'netflix');
      controller.setSearchQuery('');
      await _settle();
      expect(
        repo.queries.last.toQueryParameters().containsKey('search'),
        isFalse,
      );
    });

    test('pausedOnly refetches with status=paused', () async {
      await controller.load();
      final calls = repo.listCalls;
      await controller.applyFilters(pausedOnly: true);
      expect(repo.listCalls, greaterThan(calls));
      expect(repo.queries.last.toQueryParameters()['status'], 'paused');
      await controller.applyFilters(active: true, pausedOnly: true);
      expect(repo.queries.last.active, isTrue);
      // Unchanged filters: no refetch.
      final after = repo.listCalls;
      await controller.applyFilters(active: true, pausedOnly: true);
      expect(repo.listCalls, after);
    });

    test('create returns the row, shows it at once and notifies', () async {
      await controller.load();
      final created = await controller.createSubscription(
        TrackedSubscriptionCreate(
          name: 'Spotify',
          category: 'music',
          amount: 9.99,
          currency: 'EUR',
          billingCycle: 'monthly',
          nextBilling: DateTime(2026, 9, 1),
          startedAt: DateTime(2026, 9, 1),
        ),
      );
      expect(created?.name, 'Spotify');
      expect(
        controller.state.allSubscriptions.map((s) => s.id),
        contains('new'),
      );
      expect(
        controller.state.createStatus,
        SubscriptionTrackerMutationStatus.success,
      );
      expect(changes, [controller]);
    });

    test('create failure returns null and keeps the error', () async {
      repo.mutationError = const ServerException(message: 'boom');
      final created = await controller.createSubscription(
        TrackedSubscriptionCreate(
          name: 'X',
          category: 'other',
          amount: 1,
          currency: 'EUR',
          billingCycle: 'monthly',
          nextBilling: DateTime(2026, 9, 1),
          startedAt: DateTime(2026, 9, 1),
        ),
      );
      expect(created, isNull);
      expect(
        controller.state.createStatus,
        SubscriptionTrackerMutationStatus.failure,
      );
      expect(controller.state.createError, isA<ServerException>());
      expect(changes, isEmpty);
    });
  });

  group('detail controller', () {
    late _FakeRepo repo;
    late SubscriptionTrackerDetailController controller;
    final changes = <Object>[];

    setUp(() async {
      repo = _FakeRepo();
      changes.clear();
      controller = SubscriptionTrackerDetailController(
        subscriptionId: 'a',
        repository: repo,
        cancelToken: CancelToken(),
        onDataChanged: changes.add,
      );
      await controller.load();
    });

    tearDown(() => controller.dispose());

    test('update returns true, stores the row and notifies', () async {
      final ok = await controller.update(
        const TrackedSubscriptionUpdate(name: 'Renamed'),
      );
      expect(ok, isTrue);
      expect(controller.state.detail!.name, 'Renamed');
      expect(changes, [controller]);
    });

    test('failure returns false, keeps the error, does not notify', () async {
      repo.mutationError = const ServerException(message: 'already cancelled');
      final ok = await controller.cancel();
      expect(ok, isFalse);
      expect(
        controller.state.mutationStatus,
        SubscriptionTrackerDetailMutationStatus.failure,
      );
      expect(controller.state.error, isA<ServerException>());
      expect(changes, isEmpty);
    });

    test('a second mutation while one runs is rejected', () async {
      final first = controller.update(const TrackedSubscriptionUpdate());
      final second = await controller.cancel();
      expect(second, isFalse);
      expect(await first, isTrue);
    });

    test('after delete, outside changes do not reload (no 404)', () async {
      expect(await controller.delete(), isTrue);
      final calls = repo.detailCalls;
      await controller.reloadIfPresent();
      expect(repo.detailCalls, calls);
      expect(controller.state.status, SubscriptionTrackerDetailStatus.loaded);
    });
  });

  group('provider sync', () {
    late _FakeRepo repo;
    late ProviderContainer container;

    setUp(() {
      repo = _FakeRepo();
      container = ProviderContainer(
        overrides: [
          subscriptionTrackerRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);
    });

    test('a detail edit refreshes the list and the stats', () async {
      container.listen(subscriptionTrackerListControllerProvider, (_, _) {});
      container.listen(subscriptionTrackerStatsProvider, (_, _) {});
      final detailProvider = subscriptionTrackerDetailControllerProvider('a');
      container.listen(detailProvider, (_, _) {});
      await _settle();
      await container.read(subscriptionTrackerStatsProvider.future);
      final listCalls = repo.listCalls;
      final statsCalls = repo.statsCalls;

      final ok = await container
          .read(detailProvider.notifier)
          .update(const TrackedSubscriptionUpdate(name: 'Edited'));
      expect(ok, isTrue);
      await container.read(subscriptionTrackerStatsProvider.future);
      await _settle();

      expect(repo.listCalls, greaterThan(listCalls));
      expect(repo.statsCalls, greaterThan(statsCalls));
      expect(
        container
            .read(subscriptionTrackerListControllerProvider)
            .allSubscriptions
            .single
            .name,
        'Edited',
      );
    });

    test('list create does not reload itself twice via the signal', () async {
      container.listen(subscriptionTrackerListControllerProvider, (_, _) {});
      await _settle();
      final before = repo.listCalls;
      await container
          .read(subscriptionTrackerListControllerProvider.notifier)
          .createSubscription(
            TrackedSubscriptionCreate(
              name: 'N',
              category: 'other',
              amount: 1,
              currency: 'EUR',
              billingCycle: 'monthly',
              nextBilling: DateTime(2026, 9, 1),
              startedAt: DateTime(2026, 9, 1),
            ),
          );
      await _settle();
      expect(repo.listCalls, before + 1);
    });

    test('a group switch rebuilds the list from scratch', () async {
      container.listen(subscriptionTrackerListControllerProvider, (_, _) {});
      await _settle();
      final before = container.read(
        subscriptionTrackerListControllerProvider.notifier,
      );
      container.read(activeGroupIdProvider.notifier).state = 'group-2';
      await _settle();
      final after = container.read(
        subscriptionTrackerListControllerProvider.notifier,
      );
      expect(identical(before, after), isFalse);
    });

    test('screens writing directly can bump the revision', () async {
      container.listen(subscriptionTrackerStatsProvider, (_, _) {});
      await container.read(subscriptionTrackerStatsProvider.future);
      final before = repo.statsCalls;
      container.read(subscriptionTrackerDataRevisionProvider.notifier).bump();
      await container.read(subscriptionTrackerStatsProvider.future);
      expect(repo.statsCalls, before + 1);
    });

    test('a subscriptions.mutation WS event refreshes the list', () async {
      final ws = StreamController<WsEvent>.broadcast();
      addTearDown(ws.close);
      final live = ProviderContainer(
        overrides: [
          subscriptionTrackerRepositoryProvider.overrideWithValue(repo),
          wsEventStreamProvider.overrideWith((ref) => ws.stream),
        ],
      );
      addTearDown(live.dispose);
      live.listen(subscriptionTrackerListControllerProvider, (_, _) {});
      await _settle();
      final before = repo.listCalls;

      ws.add(const WsEvent.subscriptionsMutation(id: 'a', action: 'update'));
      await _settle();
      await _settle();

      expect(repo.listCalls, greaterThan(before));
    });
  });
}
