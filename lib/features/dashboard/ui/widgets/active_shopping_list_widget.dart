import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shopping/data/shopping_lists_controller.dart';

class ActiveShoppingListWidget extends ConsumerWidget {
  const ActiveShoppingListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingListsControllerProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    // 1. IMPROVED EMPTY STATE
    // Added a subtle icon, better text styling, and a Card container to match
    // the layout of the active state.
    if (state.items.isEmpty) {
      return Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.md),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.shopping_cart_outlined,
                  color: theme.colorScheme.onSurfaceVariant,
                  size: 28,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  // TODO(l10n): Replace with l10n.noActiveShoppingList
                  'No active shopping list',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final list = state.items.first;
    final totalCount = list.items.length;
    final checkedCount =
        list.items.where((i) => i.status == ShoppingItemStatus.checked).length;
    final progress = totalCount == 0 ? 0.0 : checkedCount / totalCount;

    return Semantics(
      label: l10n.semanticsOpenActiveShoppingList,
      button: true,
      // 2. ADDED VISUAL TOUCH FEEDBACK
      // Replaced standard Container/GestureDetector with a Card + InkWell
      // for proper Material ripple effects.
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias, // Ensures the InkWell ripple respects rounded corners
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.md),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: InkWell(
          onTap: () => context.push(Routes.shoppingListDetail_(id: list.id)),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 3. IMPROVED HEADER LAYOUT
                // Added a row with an arrow to intuitively show it's clickable
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        list.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),

                // 4. IMPROVED PROGRESS BAR
                // Rounded corners and slightly thicker for a modern look
                ClipRRect(
                  borderRadius: BorderRadius.circular(HoomiSpacing.sm),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8.0,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      theme.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),

                // 5. TEXT STYLING
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      // TODO(l10n): Replace with l10n.shoppingListItemsCount(checkedCount, totalCount)
                      '$checkedCount / $totalCount items',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    // Optional: Show percentage text
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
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