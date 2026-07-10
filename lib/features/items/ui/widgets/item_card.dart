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

/// Returns the thumbnail URL for an [ItemSummary] given the server base URL, or
/// null when no image is available.
String? _thumbUrl(ItemSummary item, String baseUrl) {
  final id = item.thumbnailId ?? item.imageId;
  if (id == null) return null;
  return '$baseUrl/api/v1/items/${item.id}/attachments/$id';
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
    final currencyFormat = NumberFormat.simpleCurrency(locale: locale);
    final value = item.insuranceValue ?? item.purchasePrice;

    final baseUrl = ref.watch(currentBaseUrlProvider);
    final imageUrl = _thumbUrl(item, baseUrl);
    final imageFallback = Container(
      width: 60,
      height: 60,
      color: colors.surfaceAlt,
      child: Icon(Icons.inventory_2_outlined, color: colors.inkMuted, size: 24),
    );

    return Semantics(
      selected: isSelected,
      child: GestureDetector(
        onLongPress: onLongPress,
        onTap: onTap,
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
                      Text(
                        item.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colors.ink,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Row(
                        children: [
                          if (item.location != null)
                            Container(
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
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: colors.inkSoft,
                                ),
                              ),
                            ),
                          const Spacer(),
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
      ),
    );
  }
}
