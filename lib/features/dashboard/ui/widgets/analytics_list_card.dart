import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../items/models/item_models.dart' show ItemSummary;
import 'analytics_item_row.dart';

/// Non-scrollable column of [AnalyticsItemRow] entries.
/// Used for both "Most Expensive" and "Warranty Expiring" lists.
///
/// Set [warrantyMode] = true for warranty-expiring display (trailing badge +
/// date subtitle). Default (false) shows purchase price trailing text.
class AnalyticsListCard extends StatelessWidget {
  const AnalyticsListCard({
    super.key,
    required this.items,
    this.showRank = true,
    this.warrantyMode = false,
  });

  final List<ItemSummary> items;
  final bool showRank;
  final bool warrantyMode;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final displayItems = items.take(10).toList();

    return Column(
      children: [
        for (var i = 0; i < displayItems.length; i++) ...[
          if (i > 0)
            const Divider(
              height: 1,
              indent: HoomiSpacing.md,
              endIndent: HoomiSpacing.md,
            ),
          AnalyticsItemRow(
            item: displayItems[i],
            rank: showRank ? i + 1 : null,
            subtitle: warrantyMode
                ? _formatWarrantyDate(displayItems[i].warrantyExpires)
                : _formatPrice(displayItems[i].purchasePrice, locale),
            trailing: warrantyMode
                ? _WarrantyBadge(expiresAt: displayItems[i].warrantyExpires)
                : null,
          ),
        ],
      ],
    );
  }

  static String _formatPrice(num? price, String locale) {
    if (price == null) return '';
    return NumberFormat.compact(locale: locale).format(price);
  }

  static String _formatWarrantyDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('MMM d, yyyy').format(date);
  }
}

class _WarrantyBadge extends StatelessWidget {
  const _WarrantyBadge({required this.expiresAt});

  final DateTime? expiresAt;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hoomiColors = theme.extension<HoomiColors>();

    if (expiresAt == null) return const SizedBox.shrink();

    final daysLeft = expiresAt!.difference(DateTime.now()).inDays;
    final label = daysLeft <= 7 ? '< 7 days' : '$daysLeft days';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color:
            hoomiColors?.warningContainer ?? theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: hoomiColors?.warning ?? theme.colorScheme.onErrorContainer,
        ),
      ),
    );
  }
}
