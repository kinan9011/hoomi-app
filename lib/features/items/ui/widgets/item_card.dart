import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/ui/widgets/room_identity.dart';
import '../../models/item_models.dart';
import 'item_status_pill.dart';

enum _ItemCardAction { select, saveAsTemplate, duplicate }

/// [list]: a standalone glass card holding one row. [row]: the bare row, for
/// hosts that group rows in one [GlassList]. [grid]: a tile with a 110 px
/// image (`hoomi-screens1.jsx:47-58`).
enum ItemCardLayout { list, grid, row }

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

/// Item row (`hoomi-screens1.jsx:38-45`): photo or room-hue thumb, title,
/// "Room · spot", status pill, chevron.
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
    this.room,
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

  /// The item's room (`roomFor`); without it the row falls back to the
  /// location name and a neutral hue.
  final RoomRef? room;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final value = item.purchasePrice;
    final imageUrl = _thumbUrl(item, ref.watch(currentBaseUrlProvider));
    // Without a resolved room the hue stays neutral: hashing the leaf
    // location id would give a spot a different hue from its room.
    final hue = room?.hue ?? kRoomHues.first;
    final place = room?.label ?? item.location?.name;

    final semanticsLabel = [
      item.name,
      if (item.quantity > 1) l10n.itemsListQuantitySemantics(item.quantity),
      if (place != null) l10n.itemsListLocationSemantics(place),
      if (value != null) _getCurrencyFormat(locale).format(value),
    ].join(', ');

    Widget? menu;
    if (!isSelectionMode &&
        (onSaveAsTemplate != null || onDuplicate != null || onSelect != null)) {
      menu = PopupMenuButton<_ItemCardAction>(
        icon: Icon(Icons.more_vert_rounded, size: 20, color: g.inkMuted),
        tooltip: l10n.commonMore,
        onSelected: (action) => switch (action) {
          _ItemCardAction.select => onSelect?.call(),
          _ItemCardAction.saveAsTemplate => onSaveAsTemplate?.call(),
          _ItemCardAction.duplicate => onDuplicate?.call(),
        },
        itemBuilder: (ctx) => [
          if (onSelect != null)
            PopupMenuItem(
              value: _ItemCardAction.select,
              child: Text(l10n.itemsListSelectItem),
            ),
          if (onSaveAsTemplate != null)
            PopupMenuItem(
              value: _ItemCardAction.saveAsTemplate,
              child: Text(l10n.saveAsTemplateMenuLabel),
            ),
          if (onDuplicate != null)
            PopupMenuItem(
              value: _ItemCardAction.duplicate,
              child: Text(l10n.duplicateItemMenuLabel),
            ),
        ],
      );
    }

    // In selection mode every row shows its state, not just selected ones,
    // so it is obvious that tapping toggles instead of opening.
    final check = isSelectionMode
        ? Icon(
            isSelected
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: isSelected ? g.accent : g.inkMuted,
          )
        : null;
    final pill = ItemStatusPill.summary(item);
    final placeText = [
      ?place,
      if (item.quantity > 1) '×${item.quantity}',
    ].join(' · ');

    final Widget body;
    if (layout == ItemCardLayout.grid) {
      body = GlassCard(
        padding: const EdgeInsets.all(10),
        onTap: onTap,
        onLongPress: onLongPress,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 110,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(
                      math.max(g.radius - 8, 6),
                    ),
                    child: _image(g, imageUrl, hue, 44, thumbWidth: 320),
                  ),
                  if (check != null)
                    PositionedDirectional(
                      top: 6,
                      start: 6,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: g.glassBase,
                          shape: BoxShape.circle,
                        ),
                        child: check,
                      ),
                    ),
                  if (menu != null)
                    PositionedDirectional(
                      top: 0,
                      end: 0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: g.glassBase.withValues(alpha: 0.85),
                          shape: BoxShape.circle,
                        ),
                        child: menu,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 15, weight: FontWeight.w800),
            ),
            if (placeText.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  placeText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 13, color: g.inkSoft),
                ),
              ),
            if (pill.hasStatus)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: pill,
                ),
              ),
          ],
        ),
      );
    } else {
      Widget row = HRow(
        onTap: onTap,
        leading: SizedBox.square(
          dimension: 50,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(
              math.min(50 * 0.3, g.radius * 0.7),
            ),
            child: _image(g, imageUrl, hue, 24, thumbWidth: 100, size: 50),
          ),
        ),
        title: Text(item.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (placeText.isNotEmpty)
              Text(placeText, maxLines: 1, overflow: TextOverflow.ellipsis),
            if (pill.hasStatus)
              Padding(padding: const EdgeInsets.only(top: 6), child: pill),
          ],
        ),
        trailing:
            check ??
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ?menu,
                Icon(Icons.chevron_right_rounded, color: g.inkMuted),
              ],
            ),
      );
      if (onLongPress != null) {
        row = GestureDetector(onLongPress: onLongPress, child: row);
      }
      body = layout == ItemCardLayout.list
          ? GlassCard(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 2, 14, 2),
              child: row,
            )
          : row;
    }

    return Semantics(label: semanticsLabel, selected: isSelected, child: body);
  }

  /// Photo, or the room-hue tile when there is none; a broken photo shows
  /// an error tile instead of crashing.
  Widget _image(
    HoomiGlass g,
    String? url,
    double hue,
    double iconSize, {
    required int thumbWidth,
    double size = double.infinity,
  }) {
    final t = g.modTone(hue);
    final fallback = ColoredBox(
      color: t.bg,
      child: Center(
        child: Icon(kRoomIcon, size: iconSize, color: t.fg),
      ),
    );
    if (url == null) return fallback;
    return HoomiNetworkImage(
      url: url,
      width: size,
      height: size,
      thumbWidth: thumbWidth,
      errorWidget: ColoredBox(
        color: g.field,
        child: Center(
          child: Icon(
            Icons.broken_image_rounded,
            size: iconSize,
            color: g.inkMuted,
          ),
        ),
      ),
    );
  }
}
