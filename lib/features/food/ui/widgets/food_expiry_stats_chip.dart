import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/food_expiry_stats_provider.dart';

class FoodExpiryStatsChip extends ConsumerWidget {
  const FoodExpiryStatsChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stats = ref.watch(foodExpiryStatsProvider).valueOrNull;
    // Hidden until loaded: "0 expired" while fetching would be misleading.
    if (stats == null) return const SizedBox.shrink();

    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      children: [
        HPill(
          icon: Icons.event_busy_rounded,
          label: l10n.foodExpiryStatsExpired(stats.expiredCount),
          tone: HTone.danger,
        ),
        HPill(
          icon: Icons.event_rounded,
          label: l10n.foodExpiryStatsSoon(stats.expiringSoonCount),
          tone: HTone.warn,
        ),
      ],
    );
  }
}
