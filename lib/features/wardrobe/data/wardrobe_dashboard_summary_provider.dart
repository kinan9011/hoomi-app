// Home-dashboard summary for the Wardrobe module (Wave 3). Deliberately a
// plain FutureProvider rather than a StateNotifier: nothing here mutates
// state, `ref.invalidate` on the retry button is enough to re-fetch.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/wardrobe_core_models.dart';
import '../models/wardrobe_lifecycle_models.dart';
import 'wardrobe_items_repository.dart';
import 'wardrobe_lifecycle_repository.dart';

class WardrobeDashboardSummary {
  const WardrobeDashboardSummary({
    required this.todayWornCount,
    required this.dueLendings,
    required this.topCostPerWear,
  });

  final int todayWornCount;

  /// Open lendings, soonest reminder first, capped at 3. A lending with no
  /// reminder set sorts last.
  final List<WardrobeLendingDetail> dueLendings;

  /// Best (lowest) cost-per-wear items, capped at 3.
  final List<WardrobeCostPerWearRow> topCostPerWear;
}

/// Each source is fetched independently — one failing (e.g. lending's
/// backend stub, see wave plan backend-ask #4) must not blank the other two.
final wardrobeDashboardSummaryProvider =
    FutureProvider.autoDispose<WardrobeDashboardSummary>((ref) async {
      final itemsRepo = ref.watch(wardrobeItemsRepositoryProvider);
      final lifecycleRepo = ref.watch(wardrobeLifecycleRepositoryProvider);

      Future<T?> safe<T>(Future<T> Function() request) async {
        try {
          return await request();
        } catch (_) {
          return null;
        }
      }

      final results = await Future.wait([
        safe(() => itemsRepo.fetchToday()),
        safe(() => lifecycleRepo.fetchActiveLendings()),
        safe(
          () => itemsRepo.fetchCostPerWearDashboard(
            sort: 'cost_per_wear',
            order: 'asc',
          ),
        ),
      ]);

      final today = results[0] as WardrobeTodayResponse?;
      final lendings = results[1] as WardrobeActiveLendingsResponse?;
      final costPerWear = results[2] as WardrobeCostPerWearDashboard?;

      final dueLendings = [...?lendings?.lendings]
        ..sort((a, b) {
          final ra = a.nextReminderAt;
          final rb = b.nextReminderAt;
          if (ra == null && rb == null) return 0;
          if (ra == null) return 1;
          if (rb == null) return -1;
          return ra.compareTo(rb);
        });

      return WardrobeDashboardSummary(
        todayWornCount: today?.items.length ?? 0,
        dueLendings: dueLendings.take(3).toList(growable: false),
        topCostPerWear: (costPerWear?.rows ?? const [])
            .take(3)
            .toList(growable: false),
      );
    });
