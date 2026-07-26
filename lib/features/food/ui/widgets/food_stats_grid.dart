import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/ui/widgets/stat_card.dart';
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
    final locale = Localizations.localeOf(context).toString();
    final cards = [
      StatCard(
        icon: Icons.inventory_2_outlined,
        label: l10n.foodStatsTotalItems,
        value: isLoading ? null : '${stats?.totalItems ?? 0}',
      ),
      StatCard(
        icon: Icons.schedule_outlined,
        label: l10n.foodStatsExpiringSoon,
        value: isLoading ? null : '${stats?.expiringSoon ?? 0}',
      ),
      StatCard(
        icon: Icons.attach_money_outlined,
        label: l10n.foodStatsStockValue,
        value: isLoading
            ? null
            : NumberFormat.compactSimpleCurrency(
          locale: locale,
        ).format(stats?.stockValue ?? 0),
      ),
      StatCard(
        icon: Icons.favorite_outline,
        label: l10n.foodStatsHealthScore,
        value: isLoading ? null : '${stats?.healthScore ?? 0}%',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final columnCount = constraints.maxWidth < 340
            ? 1
            : constraints.maxWidth >= 900
            ? 4
            : 2;
        final totalSpacing = density.gap * (columnCount - 1);
        final itemWidth = (constraints.maxWidth - totalSpacing) / columnCount;

        return Wrap(
          spacing: density.gap,
          runSpacing: density.gap,
          children: [
            for (final card in cards)
              SizedBox(
                width: itemWidth,
                child: card,
              ),
          ],
        );
      },
    );
  }
}