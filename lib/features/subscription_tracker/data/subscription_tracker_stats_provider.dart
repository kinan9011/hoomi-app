import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/subscription_tracker_models.dart';
import 'subscription_tracker_repository.dart';
import 'subscription_tracker_sync.dart';

/// Aggregated stats for the subscription tracker dashboard.
/// Reloads on group/user switch and after any local subscription write.
final subscriptionTrackerStatsProvider =
    FutureProvider.autoDispose<SubscriptionTrackerStats>((ref) {
      watchSubscriptionTrackerChanges(ref);
      return ref.watch(subscriptionTrackerRepositoryProvider).fetchStats();
    });

/// Upcoming renewals (next 7 days).
final subscriptionTrackerUpcomingProvider =
    FutureProvider.autoDispose<List<TrackedSubscriptionOut>>((ref) {
      watchSubscriptionTrackerChanges(ref);
      return ref.watch(subscriptionTrackerRepositoryProvider).fetchUpcoming();
    });

/// Query object for monthly history: [months] plus the same filters the
/// expenses breakdown applies (sent to the server, see
/// `SubscriptionTrackerRepository.fetchMonthlyHistory`).
class SubscriptionHistoryQuery {
  const SubscriptionHistoryQuery({
    this.months = 12,
    this.category,
    this.active,
    this.pausedOnly = false,
  });

  final int months;
  final String? category;
  final bool? active;
  final bool pausedOnly;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubscriptionHistoryQuery &&
          months == other.months &&
          category == other.category &&
          active == other.active &&
          pausedOnly == other.pausedOnly;

  @override
  int get hashCode => Object.hash(months, category, active, pausedOnly);
}

/// Variable months spend history.
final subscriptionTrackerMonthlyHistoryProvider = FutureProvider.autoDispose
    .family<List<MonthlySpend>, SubscriptionHistoryQuery>((ref, query) {
      watchSubscriptionTrackerChanges(ref);
      return ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchMonthlyHistory(
            months: query.months,
            filter: SubscriptionListQuery(
              category: query.category,
              active: query.active,
              pausedOnly: query.pausedOnly,
            ),
          );
    });

/// Distinct subscription categories for filter UI.
final subscriptionTrackerCategoriesProvider =
    FutureProvider.autoDispose<List<String>>((ref) {
      watchSubscriptionTrackerChanges(ref);
      return ref.watch(subscriptionTrackerRepositoryProvider).fetchCategories();
    });

/// All managed categories (defaults + custom).
final subscriptionTrackerManagedCategoriesProvider =
    FutureProvider.autoDispose<List<ManagedCategory>>((ref) {
      watchSubscriptionTrackerChanges(ref);
      return ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchManagedCategories();
    });
