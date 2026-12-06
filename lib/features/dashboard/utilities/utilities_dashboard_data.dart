import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/controllers/active_group_notifier.dart';
import '../../shopping/ui/widgets/shopping_ui_helpers.dart';
import '../../utilities/data/utilities_repository.dart';
import '../../utilities/models/utilities_models.dart';

/// A meter and its current-month stats (null when the stats call failed, so
/// one broken meter does not blank the whole widget).
@immutable
class DashboardMeterRow {
  const DashboardMeterRow({required this.meter, required this.stats});

  final MeterOut meter;
  final MeterStatsOut? stats;

  /// The stats' own currency (the contract's, D9), else [household].
  String? currencyOr(String? household) {
    final own = stats?.currency?.trim() ?? '';
    return own.isNotEmpty ? own : household;
  }
}

/// Meters with their monthly stats, shared by every utilities dashboard
/// widget. Each widget used to declare an identical provider, so the
/// dashboard fetched the meter list four times and every meter's stats three
/// times on each load.
final dashboardMeterRowsProvider =
    FutureProvider.autoDispose<List<DashboardMeterRow>>((ref) async {
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final repo = ref.watch(utilitiesRepositoryProvider);
      final meters = await repo.fetchMeters(cancelToken: cancelToken);
      return Future.wait(
        meters.map((meter) async {
          MeterStatsOut? stats;
          try {
            stats = await repo.fetchMeterStats(
              meter.id,
              query: const StatsQuery(granularity: StatsGranularity.month),
              cancelToken: cancelToken,
            );
          } catch (_) {
            // Shown as "—" / "No data" for this meter only.
          }
          return DashboardMeterRow(meter: meter, stats: stats);
        }),
      );
    });

/// Formats a utility cost (major units) in [currency] and the app locale.
/// Without a currency the plain locale number is shown
/// rather than guessing a symbol.
String formatUtilityCost(
  BuildContext context,
  String? currency,
  double value, {
  bool signed = false,
}) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final formatted = shoppingAmountFormat(
    locale,
    currency,
  ).format(signed ? value.abs() : value).trim();
  if (!signed || value == 0) return formatted;
  return value > 0 ? '+$formatted' : '-$formatted';
}
