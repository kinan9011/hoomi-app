import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/subscription_tracker_models.dart';
import 'subscription_tracker_repository.dart';

/// Aggregated stats for the subscription tracker dashboard.
/// autoDispose prevents stale data when the screen is not visible.
final subscriptionTrackerStatsProvider =
    FutureProvider.autoDispose<SubscriptionTrackerStats>((ref) {
      return ref.watch(subscriptionTrackerRepositoryProvider).fetchStats();
    });

/// Upcoming renewals (next 7 days).
final subscriptionTrackerUpcomingProvider =
    FutureProvider.autoDispose<List<TrackedSubscriptionOut>>((ref) {
      return ref.watch(subscriptionTrackerRepositoryProvider).fetchUpcoming();
    });

/// Query object for monthly history
class SubscriptionHistoryQuery {
  const SubscriptionHistoryQuery({
    this.months = 12,
    this.from,
    this.to,
    this.category,
    this.active,
  });

  final int months;
  final DateTime? from;
  final DateTime? to;
  final String? category;
  final bool? active;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubscriptionHistoryQuery &&
          runtimeType == other.runtimeType &&
          months == other.months &&
          from == other.from &&
          to == other.to &&
          category == other.category &&
          active == other.active;

  @override
  int get hashCode =>
      months.hashCode ^
      from.hashCode ^
      to.hashCode ^
      category.hashCode ^
      active.hashCode;
}

/// Variable months spend history.
final subscriptionTrackerMonthlyHistoryProvider = FutureProvider.autoDispose
    .family<List<MonthlySpend>, SubscriptionHistoryQuery>((ref, query) {
      return ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchMonthlyHistory(
            months: query.months,
            from: query.from,
            to: query.to,
            category: query.category,
            active: query.active,
          );
    });

/// Distinct subscription categories for filter UI.
final subscriptionTrackerCategoriesProvider =
    FutureProvider.autoDispose<List<String>>((ref) {
      return ref.watch(subscriptionTrackerRepositoryProvider).fetchCategories();
    });

/// All managed categories (defaults + custom).
final subscriptionTrackerManagedCategoriesProvider =
    FutureProvider.autoDispose<List<ManagedCategory>>((ref) {
      return ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchManagedCategories();
    });
