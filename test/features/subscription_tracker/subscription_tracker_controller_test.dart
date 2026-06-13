import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_list_controller.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockSubscriptionTrackerRepository extends Mock
    implements SubscriptionTrackerRepository {}

void main() {
  group('SubscriptionTrackerListState', () {
    test('initial status is initial', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.status, SubscriptionTrackerListStatus.initial);
    });

    test('initial isRefreshing is false', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.isRefreshing, isFalse);
    });

    test('initial allSubscriptions is empty', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.allSubscriptions, isEmpty);
    });

    test('initial filteredSubscriptions is empty', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.filteredSubscriptions, isEmpty);
    });

    test('initial searchQuery is empty string', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.searchQuery, '');
    });

    test('initial createStatus is idle', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.createStatus, SubscriptionTrackerMutationStatus.idle);
    });

    test('initial pausedOnly is false', () {
      const state = SubscriptionTrackerListState.initial();
      expect(state.pausedOnly, isFalse);
    });
  });

  group('SubscriptionTrackerListController', () {
    late _MockSubscriptionTrackerRepository repository;
    late SubscriptionTrackerListController controller;

    setUp(() {
      repository = _MockSubscriptionTrackerRepository();
      controller =
          SubscriptionTrackerListController(repository: repository);
    });

    tearDown(() => controller.dispose());

    test('initial state is initial', () {
      expect(controller.state.status, SubscriptionTrackerListStatus.initial);
    });

    test('isRefreshing starts false', () {
      expect(controller.state.isRefreshing, isFalse);
    });

    test('load sets empty state when no subscriptions', () async {
      when(
        () => repository.fetchSubscriptions(
          category: any(named: 'category'),
          active: any(named: 'active'),
        ),
      ).thenAnswer((_) async => const []);
      await controller.load();
      expect(controller.state.status, SubscriptionTrackerListStatus.empty);
    });

    test('load sets failure state on error', () async {
      when(
        () => repository.fetchSubscriptions(
          category: any(named: 'category'),
          active: any(named: 'active'),
        ),
      ).thenThrow(Exception('network error'));
      await controller.load();
      expect(controller.state.status, SubscriptionTrackerListStatus.failure);
    });
  });
}
