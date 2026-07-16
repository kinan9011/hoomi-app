import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/shopping_models.dart';
import 'shopping_analytics_repository.dart';

final spendingProvider = FutureProvider.autoDispose
    .family<SpendingOverview, ({String? period, int? months})>((ref, args) async {
  return ref.read(shoppingAnalyticsRepositoryProvider).fetchSpending(
        period: args.period,
        months: args.months,
      );
});

final frequencyProvider = FutureProvider.autoDispose
    .family<FrequencyResult, int?>((ref, limit) async {
  return ref
      .read(shoppingAnalyticsRepositoryProvider)
      .fetchFrequency(limit: limit);
});

final seasonalProvider = FutureProvider.autoDispose
    .family<SeasonalResult, int?>((ref, month) async {
  return ref
      .read(shoppingAnalyticsRepositoryProvider)
      .fetchSeasonal(month: month);
});