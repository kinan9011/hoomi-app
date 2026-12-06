import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/food_price_history_provider.dart';
import '../../models/food_models.dart';

/// The item's recorded price changes (`GET …/price-history`); items without
/// any (prices set before the server recorded them) show their batch prices.
class FoodPriceHistorySection extends ConsumerWidget {
  const FoodPriceHistorySection({
    super.key,
    required this.itemId,
    required this.batches,
  });

  final String itemId;
  final List<FoodItemBatchOut> batches;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    final history = [
      for (final entry
          in ref.watch(foodPriceHistoryProvider(itemId)).valueOrNull ??
              const <FoodPriceHistoryOut>[])
        if (entry.price != null && entry.createdAt != null)
          (date: entry.createdAt!.toLocal(), price: entry.price!),
    ];
    final rows = history.isNotEmpty
        ? history
        : ([
            for (final batch in batches)
              if (batch.price != null &&
                  (batch.purchaseDate != null || batch.createdAt != null))
                (date: _dateOf(batch), price: batch.price!),
          ]..sort((a, b) => b.date.compareTo(a.date)));
    final visibleRows = rows.take(5).toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.foodDetailPriceHistory),
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (visibleRows.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    l10n.foodDetailNoPriceHistory,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
                )
              else
                for (var index = 0; index < visibleRows.length; index++) ...[
                  if (index > 0) Divider(height: 1, color: colors.hairlineSoft),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            DateFormat.yMMMd(
                              locale,
                            ).format(visibleRows[index].date),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.inkSoft,
                            ),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Flexible(
                          child: Text(
                            NumberFormat.simpleCurrency(
                              locale: locale,
                            ).format(visibleRows[index].price),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: textTheme.titleSmall?.copyWith(
                              color: colors.ink,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Purchase date (a calendar date) or, failing that, the server's UTC
/// creation instant shown in local time.
DateTime _dateOf(FoodItemBatchOut batch) =>
    batch.purchaseDate ?? batch.createdAt!.toLocal();
