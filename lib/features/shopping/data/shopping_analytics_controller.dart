import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/shopping_models.dart';
import 'shopping_analytics_repository.dart';

/// Fetches shopping analytics dashboard data.
/// autoDispose prevents stale data when the analytics screen is not visible.
final shoppingAnalyticsControllerProvider =
    FutureProvider.autoDispose<ShoppingAnalyticsOut>((ref) {
  return ref.watch(shoppingAnalyticsRepositoryProvider).fetchAnalytics();
});
