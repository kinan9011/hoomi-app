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

enum _ItemCardAction { select, saveAsTemplate, duplicate }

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
    this.onSelect,
  });

  final ItemSummary item;
  final bool isSelected;
  final bool isSelectionMode;
  final ItemCardLayout layout;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;
  final VoidCallback? onSaveAsTemplate;
  final VoidCallback? onDuplicate;

  /// Menu entry that starts multi-select — the long-press alternative for
  /// mouse, keyboard and screen-reader users.
  final VoidCallback? onSelect;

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

    final l10n = AppLocalizations.of(context)!;
    final String semanticsLabel = [
      item.name,
      if (item.quantity > 1) l10n.itemsListQuantitySemantics(item.quantity),
      if (item.location != null)
        l10n.itemsListLocationSemantics(item.location!.name),
      if (value != null) currencyFormat.format(value),
    ].join(', ');

    Widget? popupMenu;
    if (!isSelectionMode &&
        (onSaveAsTemplate != null || onDuplicate != null || onSelect != null)) {
      popupMenu = PopupMenuButton<_ItemCardAction>(
        icon: const Icon(Icons.more_vert, size: 20),
        tooltip: l10n.commonMore,
        onSelected: (action) {
          switch (action) {
            case _ItemCardAction.select:
              onSelect?.call();
            case _ItemCardAction.saveAsTemplate:
              onSaveAsTemplate?.call();
            case _ItemCardAction.duplicate:
              onDuplicate?.call();
          }
        },
        itemBuilder: (ctx) => [
          if (onSelect != null)
            PopupMenuItem(
              value: _ItemCardAction.select,
              child: Text(AppLocalizations.of(ctx)!.itemsListSelectItem),
            ),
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

    // In selection mode every card shows its state, not just selected ones,
    // so it is obvious that tapping toggles instead of opening.
    final selectionIcon = isSelected
        ? Icon(Icons.check_circle, color: colors.accent)
        : isSelectionMode
        ? Icon(Icons.radio_button_unchecked, color: colors.inkMuted)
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
          ?popupMenu,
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
                  PositionedDirectional(
                    top: 4,
                    end: 4,
                    child: Container(
                      decoration: BoxDecoration(
                        color: colors.surface.withAlpha(220),
                        shape: BoxShape.circle,
                      ),
                      child: popupMenu,
                    ),
                  ),
                if (selectionIcon != null)
                  PositionedDirectional(
                    top: 12,
                    start: 12,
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
                  margin: const EdgeInsetsDirectional.only(
                    end: HoomiSpacing.sm,
                  ),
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
