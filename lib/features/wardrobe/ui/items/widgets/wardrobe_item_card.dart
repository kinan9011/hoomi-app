// List/grid presentation cards for a Wardrobe item or search hit. Shared
// between the full item list (deterministic client-side filter) and the
// backend search results (card-ready hits — see search.md; this widget
// never triggers a per-row detail fetch).
//
// Glass redesign (Wave 10): the list row is a glass card with a thumb; the
// grid tile is the design's clothing tile (`hoomi-screens3.jsx:240`) — name
// and "Worn N×" under the item's cover photo, or a swatch gradient from its
// primary colour when it has none. GET /items has no cover photo: callers
// pass [WardrobeItemCardData.coverUrl] from `wardrobeItemCoversProvider`
// (one batched search), so tiles never fetch photos per item.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/api/server_config_provider.dart';
import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../core/widgets/hoomi_network_image.dart';
import '../../../../../l10n/app_localizations.dart';
import '../wardrobe_item_format.dart';

/// Presentation-only view of either a [WardrobeItem] or a [WardrobeSearchHit]
/// — built by the caller so this widget never depends on which source fed
/// it (list vs. search).
class WardrobeItemCardData {
  const WardrobeItemCardData({
    required this.id,
    required this.name,
    this.wardrobeType,
    this.category,
    this.primaryColor,
    this.highlight,
    this.coverUrl,
  });

  final String id;
  final String name;
  final String? wardrobeType;
  final String? category;
  final String? primaryColor;
  final String? highlight;

  /// Cover photo path (`cover_url`); null shows the colour swatch.
  final String? coverUrl;
}

/// Wardrobe module hue (`HoomiModule.wardrobe`), used for colourless items.
const double _wardrobeHue = 335;

/// Design swatch `oklch(l c h)` for a free-text colour name (en/de), from
/// the one wardrobe colour table ([wardrobeColorLch], shared with the detail
/// heroes and look tiles), or the wardrobe hue at low chroma when the name is
/// unknown or empty.
({double l, double c, double h}) wardrobeSwatchTone(String? color) {
  final lch = wardrobeColorLch(color);
  if (lch == null) return (l: 0.72, c: 0.06, h: _wardrobeHue);
  final (l, c, h) = lch;
  return (l: l, c: c, h: h);
}

IconData _typeIcon(String? type) => switch (type) {
  'shoes' => Icons.hiking_outlined,
  'accessory' => Icons.watch_later_outlined,
  'watch' => Icons.watch_outlined,
  'bag' => Icons.work_outline,
  'jewelry' => Icons.diamond_outlined,
  'perfume' => Icons.spa_outlined,
  _ => Icons.checkroom_outlined,
};

/// The design's clothing tile: a 160deg gradient in the item's colour with
/// a hairline border and a faint type glyph.
class WardrobeSwatch extends StatelessWidget {
  const WardrobeSwatch({
    super.key,
    this.color,
    this.wardrobeType,
    this.width,
    this.height = 84,
  });

  final String? color;
  final String? wardrobeType;
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final t = wardrobeSwatchTone(color);
    final darker = t.l - 0.12 < 0.15 ? 0.15 : t.l - 0.12;
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          g.radius - 8 < 6 ? 6 : g.radius - 8,
        ),
        border: Border.all(color: g.hair),
        gradient: LinearGradient(
          begin: const Alignment(-0.34, -0.94),
          end: const Alignment(0.34, 0.94),
          colors: [
            HoomiColors.oklch(t.l, t.c, t.h),
            HoomiColors.oklch(darker, t.c, t.h),
          ],
        ),
      ),
      child: ExcludeSemantics(
        child: Icon(
          _typeIcon(wardrobeType),
          size: height * 0.36,
          color: t.l > 0.7
              ? Colors.black.withValues(alpha: 0.35)
              : Colors.white.withValues(alpha: 0.7),
        ),
      ),
    );
  }
}

/// A cover photo (item or look) clipped like the swatches, or [fallback]
/// when there is no photo or it fails to load. [coverUrl] is the server's
/// relative `cover_url` path (or an absolute URL); the image goes through
/// [HoomiNetworkImage], which adds the auth token.
class WardrobeCoverImage extends ConsumerWidget {
  const WardrobeCoverImage({
    super.key,
    required this.coverUrl,
    required this.fallback,
    required this.height,
    this.width,
    this.radius,
    this.thumbWidth = 300,
  });

  final String? coverUrl;
  final Widget fallback;
  final double height;

  /// Null fills the available width.
  final double? width;

  /// Defaults to the swatch radius (glass radius − 8, at least 6).
  final double? radius;
  final int thumbWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final path = coverUrl;
    if (path == null || path.isEmpty) return fallback;
    final url = path.startsWith('http')
        ? path
        : '${ref.watch(currentBaseUrlProvider)}$path';
    final g = context.glass;
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          radius ?? (g.radius - 8).clamp(6, 40).toDouble(),
        ),
        child: HoomiNetworkImage(
          url: url,
          width: width ?? double.infinity,
          height: height,
          thumbWidth: thumbWidth,
          errorWidget: fallback,
        ),
      ),
    );
  }
}

/// Accent ring drawn over a selected card in bulk-selection mode.
Widget _selectable(BuildContext context, bool selected, Widget child) {
  if (!selected) return child;
  final g = context.glass;
  return Container(
    foregroundDecoration: BoxDecoration(
      borderRadius: BorderRadius.circular(g.radius),
      border: Border.all(color: g.accent, width: 2),
    ),
    child: child,
  );
}

Widget _selectionMark(BuildContext context, bool selected) {
  final g = context.glass;
  return Icon(
    selected ? Icons.check_circle : Icons.circle_outlined,
    color: selected ? g.accentDeep : g.inkMuted,
    size: 24,
  );
}

class WardrobeItemCard extends StatelessWidget {
  const WardrobeItemCard({
    super.key,
    required this.data,
    required this.onTap,
    this.onDelete,
    this.isBusy = false,
    this.onLongPress,
    this.selectionMode = false,
    this.selected = false,
  });

  final WardrobeItemCardData data;
  final VoidCallback onTap;
  final VoidCallback? onDelete;
  final bool isBusy;
  final VoidCallback? onLongPress;
  final bool selectionMode;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final meta = [
      if (data.wardrobeType != null)
        wardrobeTypeLabel(l10n, data.wardrobeType!),
      if (data.category != null && data.category!.isNotEmpty)
        wardrobeCategoryLabel(l10n, data.category!),
      if (data.primaryColor != null && data.primaryColor!.isNotEmpty)
        formatWardrobeEnumValue(data.primaryColor!),
    ].join(' · ');

    return _selectable(
      context,
      selected,
      GlassCard(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 6, 10),
        onTap: isBusy ? null : onTap,
        onLongPress: isBusy ? null : onLongPress,
        child: Row(
          children: [
            if (selectionMode)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 10),
                child: _selectionMark(context, selected),
              ),
            WardrobeCoverImage(
              coverUrl: data.coverUrl,
              width: 50,
              height: 50,
              thumbWidth: 150,
              fallback: WardrobeSwatch(
                color: data.primaryColor,
                wardrobeType: data.wardrobeType,
                width: 50,
                height: 50,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 16, weight: FontWeight.w700),
                  ),
                  if (meta.isNotEmpty)
                    Text(
                      meta,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 13.5, color: g.inkSoft),
                    ),
                ],
              ),
            ),
            if (isBusy)
              const Padding(
                padding: EdgeInsetsDirectional.only(start: 8, end: 8),
                child: SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else if (onDelete != null && !selectionMode)
              IconButton(
                tooltip: l10n.delete,
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                icon: Icon(Icons.delete_outline, color: g.danger.fg),
                onPressed: onDelete,
              ),
          ],
        ),
      ),
    );
  }
}

class WardrobeItemGridCard extends StatelessWidget {
  const WardrobeItemGridCard({
    super.key,
    required this.data,
    required this.onTap,
    this.onDelete,
    this.isBusy = false,
    this.onLongPress,
    this.selectionMode = false,
    this.selected = false,
    this.timesWorn,
  });

  final WardrobeItemCardData data;
  final VoidCallback onTap;
  final VoidCallback? onDelete;
  final bool isBusy;
  final VoidCallback? onLongPress;
  final bool selectionMode;
  final bool selected;

  /// Lifetime wear count ("Worn N×"); null shows the type instead.
  final int? timesWorn;

  /// Cell height for [textScale] (name 2 lines + one meta line).
  static double extentFor(double textScale) => 116 + 54 * textScale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final meta = timesWorn != null
        ? l10n.wardrobeHomeWornTimes(timesWorn!)
        : [
            if (data.wardrobeType != null)
              wardrobeTypeLabel(l10n, data.wardrobeType!),
            if (data.category != null && data.category!.isNotEmpty)
              wardrobeCategoryLabel(l10n, data.category!),
          ].join(' · ');

    return _selectable(
      context,
      selected,
      GlassCard(
        padding: const EdgeInsets.all(8),
        onTap: isBusy ? null : onTap,
        onLongPress: isBusy ? null : onLongPress,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                WardrobeCoverImage(
                  coverUrl: data.coverUrl,
                  height: 84,
                  fallback: WardrobeSwatch(
                    color: data.primaryColor,
                    wardrobeType: data.wardrobeType,
                  ),
                ),
                if (selectionMode)
                  PositionedDirectional(
                    top: 6,
                    start: 6,
                    child: _selectionMark(context, selected),
                  )
                else if (isBusy)
                  const PositionedDirectional(
                    top: 8,
                    end: 8,
                    child: SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                else if (onDelete != null)
                  PositionedDirectional(
                    top: 0,
                    end: 0,
                    child: IconButton(
                      tooltip: l10n.delete,
                      constraints: const BoxConstraints(
                        minWidth: 44,
                        minHeight: 44,
                      ),
                      icon: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: g.danger.bg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.delete_outline,
                          size: 18,
                          color: g.danger.fg,
                        ),
                      ),
                      onPressed: onDelete,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              data.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 13.5, weight: FontWeight.w800, height: 1.2),
            ),
            if (meta.isNotEmpty)
              Text(
                meta,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 12, color: g.inkSoft),
              ),
          ],
        ),
      ),
    );
  }
}
