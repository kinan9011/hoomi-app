import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart' show ItemSummary;
import 'analytics_chart_utils.dart';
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
    this.currencyCode,
  });

  final List<ItemSummary> items;
  final bool showRank;
  final bool warrantyMode;

  /// Household currency (ISO code) for purchase prices; null = plain number.
  final String? currencyCode;

  static const int maxItems = 10;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final money = analyticsMoneyFormat(locale, currencyCode);
    final dateFormat = DateFormat.yMMMd(locale);
    final displayItems = items.take(maxItems).toList(growable: false);

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: Column(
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
                  ? _formatDate(displayItems[i].warrantyExpires, dateFormat)
                  : _formatPrice(displayItems[i].purchasePrice, money),
              trailing: warrantyMode
                  ? _WarrantyBadge(expiresAt: displayItems[i].warrantyExpires)
                  : null,
            ),
          ],
        ],
      ),
    );
  }

  static String _formatPrice(num? price, NumberFormat money) {
    if (price == null || !price.isFinite) return '';
    return money.format(price);
  }

  static String _formatDate(DateTime? date, DateFormat format) {
    if (date == null) return '';
    return format.format(date);
  }
}

class _WarrantyBadge extends StatelessWidget {
  const _WarrantyBadge({required this.expiresAt});

  final DateTime? expiresAt;

  @override
  Widget build(BuildContext context) {
    final expires = expiresAt;
    if (expires == null) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;

    // Calendar-day difference so "expires tomorrow at 00:00" is 1 day, not 0.
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(expires.year, expires.month, expires.day);
    final daysLeft = day.difference(today).inDays;

    final urgent = daysLeft <= 7;
    final accent = urgent ? colors.danger : colors.warning;
    final label = daysLeft < 0
        ? l10n.dashboardWarrantyExpired
        : l10n.dashboardWarrantyDaysLeft(daysLeft);

    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            urgent ? Icons.warning_amber_rounded : Icons.schedule,
            size: 14,
            color: accent,
          ),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              // Ink, not the accent: warning-on-tint fails contrast in light.
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: urgent ? FontWeight.w600 : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
