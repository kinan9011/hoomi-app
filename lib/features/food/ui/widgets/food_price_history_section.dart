import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/section_header.dart';
import '../../models/food_models.dart';

class FoodPriceHistorySection extends StatelessWidget {
  const FoodPriceHistorySection({
    super.key,
    required this.batches,
  });

  final List<FoodItemBatchOut> batches;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final pricedBatches = batches
        .where((b) => b.price != null)
        .take(5)
        .toList();

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(label: l10n.foodDetailPriceHistory),
          const SizedBox(height: HoomiSpacing.sm),
          if (pricedBatches.isEmpty)
            Text(
              l10n.foodDetailNoPriceHistory,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            )
          else
            Column(
              children: [
                for (var i = 0; i < pricedBatches.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      color: colors.hairlineSoft,
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Text(
                          DateFormat('MMM d, y').format(
                            pricedBatches[i].createdAt ?? DateTime.now(),
                          ),
                          style: textTheme.bodySmall
                              ?.copyWith(color: colors.inkSoft),
                        ),
                        const Spacer(),
                        Text(
                          NumberFormat.simpleCurrency()
                              .format(pricedBatches[i].price),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: colors.ink,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}
