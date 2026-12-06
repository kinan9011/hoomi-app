// Wardrobe lists reload on the wardrobe WebSocket topics (WR2/WR47).

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_trip_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_looks_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_trips_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_ws_reload.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_trips_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockTripsRepository extends Mock implements WardrobeTripsRepository {}

class _MockPlanningRepository extends Mock
    implements WardrobePlanningRepository {}

final _trip = WardrobeTrip(
  id: 't-1',
  groupId: 'g-1',
  destination: 'Vienna',
  startDate: DateTime.utc(2026, 8, 1),
  endDate: DateTime.utc(2026, 8, 5),
  createdAt: DateTime.utc(2026, 7, 1),
  updatedAt: DateTime.utc(2026, 7, 1),
);

void main() {
  late _MockTripsRepository repo;
  late _MockPlanningRepository planning;
  late StreamController<WsEvent> events;
  late ProviderContainer container;

  setUp(() {
    repo = _MockTripsRepository();
    planning = _MockPlanningRepository();
    events = StreamController<WsEvent>.broadcast();
    container = ProviderContainer(
      overrides: [
        wardrobeTripsRepositoryProvider.overrideWithValue(repo),
        wardrobePlanningRepositoryProvider.overrideWithValue(planning),
        wsEventStreamProvider.overrideWith((ref) => events.stream),
      ],
    );
    when(
      () => repo.fetchTrips(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => WardrobeTripsListResponse(trips: [_trip]));
    when(
      () => repo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => WardrobeTripDetailResponse(trip: _trip));
    when(
      () => planning.fetchLooks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeLookListResponse());
  });

  tearDown(() async {
    container.dispose();
    await events.close();
  });

  Future<void> emit(List<WsEvent> burst) async {
    for (final e in burst) {
      events.add(e);
    }
    await Future<void>.delayed(const Duration(milliseconds: 650));
  }

  test('the trips list reloads once per burst of trip events, and ignores '
      'other topics', () async {
    container.listen(wardrobeTripsControllerProvider, (_, _) {});
    await Future<void>.delayed(Duration.zero);
    clearInteractions(repo);

    await emit(const [
      WsEvent.wardrobeTripMutation(entity: 'trip', action: 'update', id: 't-1'),
      WsEvent.wardrobeTripMutation(entity: 'trip', action: 'pack_item_add'),
      WsEvent.wardrobeWishlistMutation(entity: 'wishlist', action: 'create'),
    ]);

    verify(
      () => repo.fetchTrips(cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('a trip detail reloads only for its own trip (or an id-less '
      'resync)', () async {
    container.listen(wardrobeTripDetailControllerProvider('t-1'), (_, _) {});
    await Future<void>.delayed(Duration.zero);
    clearInteractions(repo);

    await emit(const [
      WsEvent.wardrobeTripMutation(entity: 'trip', action: 'update', id: 't-2'),
    ]);
    verifyNever(
      () => repo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
    );

    await emit(const [WsEvent.wardrobeTripMutation()]);
    verify(
      () => repo.fetchTrip('t-1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('wardrobeMutationOf matches the entity (and id), or a bare resync', () {
    const look = WsEvent.wardrobeMutation(
      entity: 'look',
      action: 'update',
      id: 'l-1',
    );
    expect(wardrobeMutationOf(look, const {'look'}), isTrue);
    expect(wardrobeMutationOf(look, const {'look'}, id: 'l-1'), isTrue);
    expect(wardrobeMutationOf(look, const {'look'}, id: 'l-2'), isFalse);
    expect(wardrobeMutationOf(look, const {'rule'}), isFalse);
    expect(
      wardrobeMutationOf(const WsEvent.wardrobeMutation(), const {'share'}),
      isTrue,
    );
    expect(
      wardrobeMutationOf(
        const WsEvent.wardrobeTripMutation(entity: 'look'),
        const {'look'},
      ),
      isFalse,
    );
  });

  test('the looks list reloads on look events only (WR2 follow-up)', () async {
    container.listen(wardrobeLooksControllerProvider, (_, _) {});
    await Future<void>.delayed(Duration.zero);
    clearInteractions(planning);

    await emit(const [
      WsEvent.wardrobeMutation(entity: 'rule', action: 'create'),
      WsEvent.wardrobeMutation(entity: 'share', action: 'revoke'),
    ]);
    verifyNever(
      () => planning.fetchLooks(cancelToken: any(named: 'cancelToken')),
    );

    await emit(const [
      WsEvent.wardrobeMutation(entity: 'look', action: 'clone', id: 'l-1'),
    ]);
    verify(
      () => planning.fetchLooks(cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });
}
