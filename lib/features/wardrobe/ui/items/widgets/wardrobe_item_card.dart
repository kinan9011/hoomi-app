// List/grid presentation cards for a Wardrobe item or search hit. Shared
// between the full item list (deterministic client-side filter) and the
// backend search results (card-ready hits — see search.md; this widget
// never triggers a per-row detail fetch).

import 'package:flutter/material.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/hoomi_card.dart';
import '../../../../../core/widgets/meta_chip.dart';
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
  });

  final String id;
  final String name;
  final String? wardrobeType;
  final String? category;
  final String? primaryColor;
  final String? highlight;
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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      onTap: isBusy ? null : onTap,
      onLongPress: isBusy ? null : onLongPress,
      style: selected ? HoomiCardStyle.outlined : HoomiCardStyle.elevated,
      child: Row(
        children: [
          if (selectionMode)
            Padding(
              padding: const EdgeInsets.only(right: HoomiSpacing.sm),
              child: Icon(
                selected ? Icons.check_circle : Icons.circle_outlined,
                color: selected ? colors.accentDeep : colors.hairline,
              ),
            ),
          _TypeAvatar(wardrobeType: data.wardrobeType),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    if (data.wardrobeType != null)
                      HoomiMetaChip(
                        icon: Icons.checkroom_outlined,
                        label: wardrobeTypeLabel(l10n, data.wardrobeType!),
                      ),
                    if (data.category != null && data.category!.isNotEmpty)
                      HoomiMetaChip(
                        icon: Icons.category_outlined,
                        label: formatWardrobeEnumValue(data.category!),
                      ),
                    if (data.primaryColor != null &&
                        data.primaryColor!.isNotEmpty)
                      HoomiMetaChip(
                        icon: Icons.palette_outlined,
                        label: formatWardrobeEnumValue(data.primaryColor!),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (isBusy)
            const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else if (onDelete != null && !selectionMode)
            IconButton(
              tooltip: l10n.delete,
              icon: Icon(Icons.delete_outline, color: colors.danger),
              onPressed: onDelete,
            ),
        ],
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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      onTap: isBusy ? null : onTap,
      onLongPress: isBusy ? null : onLongPress,
      style: selected ? HoomiCardStyle.outlined : HoomiCardStyle.elevated,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (selectionMode)
                Icon(
                  selected ? Icons.check_circle : Icons.circle_outlined,
                  color: selected ? colors.accentDeep : colors.hairline,
                  size: 20,
                )
              else
                _TypeAvatar(wardrobeType: data.wardrobeType, size: 40),
              const Spacer(),
              if (isBusy)
                const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else if (onDelete != null && !selectionMode)
                IconButton(
                  tooltip: l10n.delete,
                  icon: Icon(
                    Icons.delete_outline,
                    color: colors.danger,
                    size: 20,
                  ),
                  onPressed: onDelete,
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            data.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              if (data.wardrobeType != null)
                HoomiMetaChip(
                  icon: Icons.checkroom_outlined,
                  label: wardrobeTypeLabel(l10n, data.wardrobeType!),
                ),
              if (data.category != null && data.category!.isNotEmpty)
                HoomiMetaChip(
                  icon: Icons.category_outlined,
                  label: formatWardrobeEnumValue(data.category!),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TypeAvatar extends StatelessWidget {
  const _TypeAvatar({required this.wardrobeType, this.size = 48});

  final String? wardrobeType;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
      ),
      child: Icon(
        _iconFor(wardrobeType),
        color: colors.accentDeep,
        size: size * 0.55,
      ),
    );
  }

  IconData _iconFor(String? type) {
    return switch (type) {
      'shoes' => Icons.hiking_outlined,
      'accessory' => Icons.watch_later_outlined,
      'watch' => Icons.watch_outlined,
      'bag' => Icons.work_outline,
      'jewelry' => Icons.diamond_outlined,
      'perfume' => Icons.spa_outlined,
      _ => Icons.checkroom_outlined,
    };
  }
}
