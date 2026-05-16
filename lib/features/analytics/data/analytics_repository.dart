import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../items/models/item_models.dart' show ItemSummary;
import '../models/analytics_models.dart';

final analyticsRepositoryProvider = Provider<AnalyticsRepository>(
  (ref) => AnalyticsRepository(ref.read(dioProvider)),
);

class AnalyticsRepository {
  const AnalyticsRepository(this._dio);

  final Dio _dio;

  Future<List<TagStat>> fetchTagStats() async {
    throw UnimplementedError('stub');
  }

  Future<List<LocationStat>> fetchLocationStats() async {
    throw UnimplementedError('stub');
  }

  Future<List<ItemSummary>> fetchMostExpensive() async {
    throw UnimplementedError('stub');
  }

  Future<List<ItemSummary>> fetchWarrantyExpiring() async {
    throw UnimplementedError('stub');
  }

  Future<ActiveLendingResponse> fetchActiveLending() async {
    throw UnimplementedError('stub');
  }

  Future<List<MaintenanceCostByPeriod>> fetchMaintenanceCosts() async {
    throw UnimplementedError('stub');
  }

  Future<ValueOverTime> fetchPurchasePrice({
    required String start,
    required String end,
  }) async {
    throw UnimplementedError('stub');
  }
}
