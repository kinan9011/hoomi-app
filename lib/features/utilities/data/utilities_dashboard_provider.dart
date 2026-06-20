import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/utilities_models.dart';
import 'utilities_repository.dart';

class PrimaryMeterData {
  const PrimaryMeterData({required this.meter, required this.costEngine});
  final MeterOut meter;
  final CostEngineOut costEngine;
}

final utilitiesPrimaryMeterProvider =
    FutureProvider.autoDispose<PrimaryMeterData?>((ref) async {
  final repo = ref.watch(utilitiesRepositoryProvider);
  final meters = await repo.fetchMeters();
  if (meters.isEmpty) return null;
  final primary = meters.firstWhere(
    (m) => m.type == MeterType.electricity,
    orElse: () => meters.first,
  );
  final costEngine = await repo.fetchCostEngine(primary.id);
  return PrimaryMeterData(meter: primary, costEngine: costEngine);
});
