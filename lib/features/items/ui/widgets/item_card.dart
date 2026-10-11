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

enum ItemCardLayout { list, grid }

/// Returns the thumbnail URL for an [ItemSummary] given the server base URL, or
/// null when no image is available.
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
    this.layout = ItemCardLayout.list,
    this.onLongPress,
    this.onTap,
    this.onSaveAsTemplate,
    this.onDuplicate,
  });

  final ItemSummary item;
  final bool isSelected;
  final bool isSelectionMode;
  final ItemCardLayout layout;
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
      color: colors.surfaceAlt,
      child: Center(
        child: Icon(
          Icons.inventory_2_outlined,
          color: colors.inkMuted,
          size: layout == ItemCardLayout.grid ? 48 : 24,
        ),
      ),
    );

    final String semanticsLabel = [
      item.name,
      if (item.quantity > 1) 'Quantity ${item.quantity}',
      if (item.location != null) 'Location ${item.location!.name}',
      if (value != null) currencyFormat.format(value),
    ].join(', ');

    Widget? popupMenu;
    if (!isSelectionMode && (onSaveAsTemplate != null || onDuplicate != null)) {
      popupMenu = PopupMenuButton<_ItemCardAction>(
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
              child: Text(AppLocalizations.of(ctx)!.saveAsTemplateMenuLabel),
            ),
          if (onDuplicate != null)
            PopupMenuItem(
              value: _ItemCardAction.duplicate,
              child: Text(AppLocalizations.of(ctx)!.duplicateItemMenuLabel),
            ),
        ],
      );
    }

    final selectionIcon = isSelected
        ? Icon(Icons.check_circle, color: colors.accent)
        : null;

    Widget content;
    if (layout == ItemCardLayout.list) {
      content = Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            child: SizedBox(
              width: 60,
              height: 60,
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
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(child: _buildItemInfo(theme, colors, currencyFormat, value)),
          if (selectionIcon != null) ...[
            const SizedBox(width: HoomiSpacing.sm),
            selectionIcon,
          ],
          if (popupMenu != null) popupMenu,
        ],
      );
    } else {
      // Grid Layout
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(HoomiSpacing.radiusMd),
                  ),
                  child: imageUrl != null
                      ? HoomiNetworkImage(
                          url: imageUrl,
                          width: double.infinity,
                          height: double.infinity,
                          thumbWidth: 320,
                          errorWidget: imageFallback,
                        )
                      : imageFallback,
                ),
                if (popupMenu != null)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors.surface.withAlpha(220),
                        shape: BoxShape.circle,
                      ),
                      child: popupMenu,
                    ),
                  ),
                if (selectionIcon != null)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors.surface,
                        shape: BoxShape.circle,
                      ),
                      child: selectionIcon,
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: _buildItemInfo(theme, colors, currencyFormat, value),
          ),
        ],
      );
    }

    return Semantics(
      label: semanticsLabel,
      selected: isSelected,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: HoomiCard(
          onTap: onTap,
          onLongPress: onLongPress,
          padding: layout == ItemCardLayout.grid ? EdgeInsets.zero : null,
          child: content,
        ),
      ),
    );
  }

  Widget _buildItemInfo(
    ThemeData theme,
    HoomiColors colors,
    NumberFormat currencyFormat,
    num? value,
  ) {
    return Column(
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
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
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
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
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
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.sm,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.accentSoft,
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                  ),
                  child: Text(
                    currencyFormat.format(value),
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colors.ink,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
