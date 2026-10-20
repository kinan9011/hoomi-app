import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_repository.dart';
import '../../models/utilities_models.dart';

/// Monthly stats with the prior-period comparison for one meter; shared by
/// the dashboard cards (change + bars) and meter detail. Null on failure.
final meterStatsProvider = FutureProvider.autoDispose
    .family<MeterStatsOut?, String>((ref, id) async {
      try {
        return await ref
            .read(utilitiesRepositoryProvider)
            .fetchMeterStats(
              id,
              query: const StatsQuery(
                granularity: StatsGranularity.month,
                // Fills `comparison` for the prior-period strip.
                compare: 'prior_period',
              ),
            );
      } catch (_) {
        return null;
      }
    });

// ─── Reading-type / source labels ─────────────────────────────────────────────

String utilitiesReadingSourceLabel(AppLocalizations l10n, ReadingSource src) {
  return switch (src) {
    ReadingSource.manual => l10n.utilitiesReadingSourceManual,
    ReadingSource.api => l10n.utilitiesReadingSourceApi,
    ReadingSource.homeassistant => l10n.utilitiesReadingSourceHomeAssistant,
    ReadingSource.import => l10n.utilitiesReadingSourceImport,
  };
}

String utilitiesReadingTypeLabel(AppLocalizations l10n, ReadingType type) {
  return switch (type) {
    ReadingType.cumulative => l10n.utilitiesReadingModeCumulative,
    ReadingType.delta => l10n.utilitiesReadingModeDelta,
  };
}
