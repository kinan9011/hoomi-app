import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/shopping_models.dart';
import 'shopping_analytics_repository.dart';

final spendingProvider = FutureProvider.autoDispose
    .family<SpendingOverview, ({String? period, int? months})>((
      ref,
      args,
    ) async {
      final ct = CancelToken();
      ref.onDispose(ct.cancel);
      return ref
          .watch(shoppingAnalyticsRepositoryProvider)
          .fetchSpending(
            period: args.period,
            months: args.months,
            cancelToken: ct,
          );
    });

final frequencyProvider = FutureProvider.autoDispose
    .family<FrequencyResult, int?>((ref, limit) async {
      final ct = CancelToken();
      ref.onDispose(ct.cancel);
      return ref
          .watch(shoppingAnalyticsRepositoryProvider)
          .fetchFrequency(limit: limit, cancelToken: ct);
    });

final seasonalProvider = FutureProvider.autoDispose
    .family<SeasonalResult, int?>((ref, month) async {
      final ct = CancelToken();
      ref.onDispose(ct.cancel);
      return ref
          .watch(shoppingAnalyticsRepositoryProvider)
          .fetchSeasonal(month: month, cancelToken: ct);
    });
