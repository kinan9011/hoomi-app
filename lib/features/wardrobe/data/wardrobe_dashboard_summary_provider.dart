// Home-dashboard summary for the Wardrobe module (Wave 3). Deliberately a
// plain FutureProvider rather than a StateNotifier: nothing here mutates
// state, `ref.invalidate` on the retry button is enough to re-fetch.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/websocket/websocket_event.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../controllers/wardrobe_ws_reload.dart';
import '../models/wardrobe_core_models.dart';
import '../models/wardrobe_lifecycle_models.dart';
import 'wardrobe_items_repository.dart';
import 'wardrobe_lifecycle_repository.dart';

class WardrobeDashboardSummary {
  const WardrobeDashboardSummary({
    required this.todayWornCount,
    required this.dueLendings,
    required this.topCostPerWear,
    this.itemNames = const <String, String>{},
  });

  /// Items worn at least once on the viewer's calendar day.
  final int todayWornCount;

  /// Item id -> name, from the `/wear/today` list (which carries every
  /// active item). Lending rows only carry an item id.
  final Map<String, String> itemNames;

  /// Open lendings, soonest reminder first, capped at 3. A lending with no
  /// reminder set sorts last.
  final List<WardrobeLendingDetail> dueLendings;

  /// Best (lowest) cost-per-wear items, capped at 3.
  final List<WardrobeCostPerWearRow> topCostPerWear;
}

/// Each source is fetched independently — one failing (e.g. lending's
/// backend stub, see wave plan backend-ask #4) must not blank the other two.
/// Only when all three fail does the card show its error/retry state.
final wardrobeDashboardSummaryProvider =
    FutureProvider.autoDispose<WardrobeDashboardSummary>((ref) async {
      ref.watch(activeGroupIdProvider.select((id) => id));
      wardrobeReloadOnEvents(
        ref,
        (e) => e is WsEventItemUpdated,
        ref.invalidateSelf,
      );
      final itemsRepo = ref.watch(wardrobeItemsRepositoryProvider);
      final lifecycleRepo = ref.watch(wardrobeLifecycleRepositoryProvider);

      Object? firstError;
      Future<T?> safe<T>(Future<T> Function() request) async {
        try {
          return await request();
        } catch (error) {
          firstError ??= error;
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
      if (today == null && lendings == null && costPerWear == null) {
        throw firstError ?? StateError('wardrobe dashboard unavailable');
      }

      final dueLendings = [...?lendings?.lendings]
        ..sort((a, b) {
          final ra = a.dueBack;
          final rb = b.dueBack;
          if (ra == null && rb == null) return 0;
          if (ra == null) return 1;
          if (rb == null) return -1;
          return ra.compareTo(rb);
        });

      return WardrobeDashboardSummary(
        todayWornCount: today?.wornTodayTotal ?? 0,
        itemNames: {
          for (final item in today?.items ?? const <WardrobeTodayItem>[])
            item.itemId: item.name,
        },
        dueLendings: dueLendings.take(3).toList(growable: false),
        topCostPerWear: (costPerWear?.rows ?? const [])
            .take(3)
            .toList(growable: false),
      );
    });
