import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/ui/widgets/stat_card.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../models/food_models.dart';

class FoodStatsGrid extends ConsumerWidget {
  const FoodStatsGrid({super.key, required this.statsAsync});

  final AsyncValue<FoodStats> statsAsync;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final density = ref.watch(appearanceNotifierProvider).density;
    final stats = statsAsync.valueOrNull;
    final isLoading = statsAsync.isLoading;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.inventory_2_outlined,
                label: l10n.foodStatsTotalItems,
                value: isLoading ? null : '${stats?.totalItems ?? 0}',
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.schedule_outlined,
                label: l10n.foodStatsExpiringSoon,
                value: isLoading ? null : '${stats?.expiringSoon ?? 0}',
              ),
            ),
          ],
        ),
        SizedBox(height: density.gap),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.attach_money_outlined,
                label: l10n.foodStatsStockValue,
                value: isLoading
                    ? null
                    : NumberFormat.compactSimpleCurrency().format(
                        stats?.stockValue ?? 0,
                      ),
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.favorite_outline,
                label: l10n.foodStatsHealthScore,
                value: isLoading ? null : '${stats?.healthScore ?? 0}%',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
