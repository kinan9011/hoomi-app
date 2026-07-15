import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

enum _ItemCardAction { saveAsTemplate, duplicate }

String? _thumbUrl(ItemSummary item, String baseUrl) {
  final id = item.thumbnailId ?? item.imageId;
  if (id == null) return null;
  return '$baseUrl/api/v1/items/${item.id}/attachments/$id';
}

final _currencyFormatCache = <String, NumberFormat>{};

NumberFormat _getCurrencyFormat(String locale) {
  return _currencyFormatCache.putIfAbsent(
    locale,
    () => NumberFormat.simpleCurrency(locale: locale),
  );
}

class ItemCard extends ConsumerWidget {
  const ItemCard({
    super.key,
    required this.item,
    required this.isSelected,
    required this.isSelectionMode,
    this.onLongPress,
    this.onTap,
    this.onSaveAsTemplate,
    this.onDuplicate,
  });

  final ItemSummary item;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;
  final VoidCallback? onSaveAsTemplate;
  final VoidCallback? onDuplicate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final currencyFormat = _getCurrencyFormat(locale);
    final value = item.insuranceValue ?? item.purchasePrice;

    final baseUrl = ref.watch(currentBaseUrlProvider);
    final imageUrl = _thumbUrl(item, baseUrl);
    final imageFallback = Container(
      width: 60,
      height: 60,
      color: colors.surfaceAlt,
      child: Icon(Icons.inventory_2_outlined, color: colors.inkMuted, size: 24),
    );

    final String semanticsLabel = [
      item.name,
      if (item.quantity > 1) 'Quantity ${item.quantity}',
      if (item.location != null) 'Location ${item.location!.name}',
      if (value != null) currencyFormat.format(value),
    ].join(', ');

    return Semantics(
      label: semanticsLabel,
      selected: isSelected,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: HoomiCard(
          onTap: onTap,
          onLongPress: onLongPress,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                child: imageUrl != null
                    ? HoomiNetworkImage(
                        url: imageUrl,
                        width: 60,
                        height: 60,
                        thumbWidth: 120,
                        errorWidget: imageFallback,
                      )
                    : imageFallback,
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.ink,
                            ),
                          ),
                        ),
                        if (item.quantity > 1) ...[
                          const SizedBox(width: HoomiSpacing.sm),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: colors.surfaceAlt,
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              'x${item.quantity}',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors.inkMuted,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (item.location != null)
                          Flexible(
                            child: Container(
                              margin: const EdgeInsets.only(right: HoomiSpacing.sm),
                              padding: const EdgeInsets.symmetric(
                                horizontal: HoomiSpacing.sm,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colors.surfaceAlt,
                                borderRadius: BorderRadius.circular(
                                  HoomiSpacing.radiusXs,
                                ),
                              ),
                              child: Text(
                                item.location!.name,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: colors.inkSoft,
                                ),
                              ),
                            ),
                          ),
                        if (value != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.sm,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: colors.accentSoft,
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusXs,
                              ),
                            ),
                            child: Text(
                              currencyFormat.format(value),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: colors.ink,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isSelected) ...[
                const SizedBox(width: HoomiSpacing.sm),
                Icon(Icons.check_circle, color: colors.accent),
              ],
              if (!isSelectionMode &&
                  (onSaveAsTemplate != null || onDuplicate != null))
                PopupMenuButton<_ItemCardAction>(
                  icon: const Icon(Icons.more_vert, size: 20),
                  onSelected: (action) {
                    switch (action) {
                      case _ItemCardAction.saveAsTemplate:
                        onSaveAsTemplate?.call();
                      case _ItemCardAction.duplicate:
                        onDuplicate?.call();
                    }
                  },
                  itemBuilder: (ctx) => [
                    if (onSaveAsTemplate != null)
                      PopupMenuItem(
                        value: _ItemCardAction.saveAsTemplate,
                        child: Text(
                          AppLocalizations.of(ctx)!.saveAsTemplateMenuLabel,
                        ),
                      ),
                    if (onDuplicate != null)
                      PopupMenuItem(
                        value: _ItemCardAction.duplicate,
                        child: Text(
                          AppLocalizations.of(ctx)!.duplicateItemMenuLabel,
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
