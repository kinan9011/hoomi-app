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

/// Last 12 months spend history.
final subscriptionTrackerMonthlyHistoryProvider =
    FutureProvider.autoDispose<List<MonthlySpend>>((ref) {
      return ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchMonthlyHistory();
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
