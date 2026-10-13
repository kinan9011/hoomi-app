import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/meta_chip.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../models/expenses_models.dart';
import 'category_type_badge.dart';

/// Parses a category `#RRGGBB` color. The backend stores colors without the
/// `#` and seeds default categories with an empty color (served as `"#"`), so
/// anything that is not a valid 6-digit hex falls back to [fallback].
Color categoryColorFromHex(String hex, Color fallback) {
  final cleaned = hex.trim().replaceFirst('#', '');
  if (cleaned.length != 6) return fallback;
  final value = int.tryParse(cleaned, radix: 16);
  return value == null ? fallback : Color(0xFF000000 | value);
}

const Map<String, IconData> _categoryIcons = <String, IconData>{
  'restaurant_outlined': Icons.restaurant_outlined,
  'local_cafe_outlined': Icons.local_cafe_outlined,
  'local_grocery_store_outlined': Icons.local_grocery_store_outlined,
  'fastfood_outlined': Icons.fastfood_outlined,
  'liquor_outlined': Icons.liquor_outlined,
  'directions_car_outlined': Icons.directions_car_outlined,
  'directions_bus_outlined': Icons.directions_bus_outlined,
  'local_taxi_outlined': Icons.local_taxi_outlined,
  'flight_outlined': Icons.flight_outlined,
  'train_outlined': Icons.train_outlined,
  'home_outlined': Icons.home_outlined,
  'electrical_services_outlined': Icons.electrical_services_outlined,
  'water_drop_outlined': Icons.water_drop_outlined,
  'wifi_outlined': Icons.wifi_outlined,
  'weekend_outlined': Icons.weekend_outlined,
  'medical_services_outlined': Icons.medical_services_outlined,
  'fitness_center_outlined': Icons.fitness_center_outlined,
  'local_pharmacy_outlined': Icons.local_pharmacy_outlined,
  'shopping_bag_outlined': Icons.shopping_bag_outlined,
  'checkroom_outlined': Icons.checkroom_outlined,
  'devices_outlined': Icons.devices_outlined,
  'movie_outlined': Icons.movie_outlined,
  'music_note_outlined': Icons.music_note_outlined,
  'sports_esports_outlined': Icons.sports_esports_outlined,
  'book_outlined': Icons.book_outlined,
  'account_balance_outlined': Icons.account_balance_outlined,
  'credit_card_outlined': Icons.credit_card_outlined,
  'savings_outlined': Icons.savings_outlined,
  'category_outlined': Icons.category_outlined,
  'more_horiz_outlined': Icons.more_horiz_outlined,
};

/// Maps a stored icon name to its Material icon (unknown/empty → generic).
IconData categoryIconFromName(String name) =>
    _categoryIcons[name] ?? Icons.category_outlined;

/// A One UI styled list tile for category items.
class CategoryTile extends ConsumerWidget {
  const CategoryTile({
    super.key,
    required this.category,
    this.isChild = false,
    this.childCount = 0,
    required this.onTap,
    required this.onDeleteConfirm,
  });

  final CategoryOut category;
  final bool isChild;
  final int childCount;
  final VoidCallback onTap;
  final Future<bool?> Function() onDeleteConfirm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final categoryColor = categoryColorFromHex(category.color, colors.inkMuted);
    final iconData = categoryIconFromName(category.icon);

    return Semantics(
      label: isChild
          ? '${category.name}, ${l10n.expensesCategorySubcategoryLabel}'
          : category.name,
      button: true,
      child: Dismissible(
        key: ValueKey(category.id),
        direction: DismissDirection.endToStart,
        background: Container(
          decoration: BoxDecoration(
            color: colors.danger.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          ),
          alignment: AlignmentDirectional.centerEnd,
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
          child: Icon(
            Icons.delete_outline_rounded,
            color: colors.danger,
            size: 24,
          ),
        ),
        confirmDismiss: (_) => onDeleteConfirm(),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: EdgeInsetsDirectional.only(
                start: isChild ? HoomiSpacing.xl : HoomiSpacing.md,
                end: HoomiSpacing.md,
                top: HoomiSpacing.sm,
                bottom: HoomiSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: isChild
                    ? colors.surfaceAlt.withValues(alpha: 0.4)
                    : colors.surface,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                border: Border.all(
                  color: isChild ? colors.hairlineSoft : colors.hairline,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  // Category Thumbnail / Icon
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: categoryColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                      border: Border.all(
                        color: categoryColor.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Icon(iconData, size: 22, color: categoryColor),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  // Title & Badge Column
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                category.name,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: isChild
                                      ? FontWeight.w500
                                      : FontWeight.w600,
                                  color: colors.ink,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (!isChild && childCount > 0) ...[
                              const SizedBox(width: HoomiSpacing.xs),
                              HoomiStatusPill(
                                label: l10n.expensesCategoryChildCount(
                                  childCount,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        CategoryTypeBadge(
                          categoryType: category.categoryType,
                          compact: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colors.inkMuted,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
