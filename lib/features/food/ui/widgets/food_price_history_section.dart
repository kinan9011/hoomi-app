import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

class FoodPriceHistorySection extends StatelessWidget {
  const FoodPriceHistorySection({super.key, required this.batches});

  final List<FoodItemBatchOut> batches;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toString();
    final pricedBatches =
        batches
            .where(
              (batch) =>
                  batch.price != null &&
                  (batch.purchaseDate != null || batch.createdAt != null),
            )
            .toList()
          ..sort(
            (a, b) => (b.purchaseDate ?? b.createdAt!).compareTo(
              a.purchaseDate ?? a.createdAt!,
            ),
          );
    final visibleBatches = pricedBatches.take(5).toList(growable: false);

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(label: l10n.foodDetailPriceHistory),
          const SizedBox(height: HoomiSpacing.sm),
          if (visibleBatches.isEmpty)
            Text(
              l10n.foodDetailNoPriceHistory,
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            )
          else
            for (var index = 0; index < visibleBatches.length; index++) ...[
              if (index > 0) Divider(height: 1, color: colors.hairlineSoft),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        DateFormat.yMMMd(locale).format(
                          visibleBatches[index].purchaseDate ??
                              visibleBatches[index].createdAt!,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Flexible(
                      child: Text(
                        NumberFormat.simpleCurrency(
                          locale: locale,
                        ).format(visibleBatches[index].price),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: textTheme.labelMedium?.copyWith(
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
    );
  }
}
