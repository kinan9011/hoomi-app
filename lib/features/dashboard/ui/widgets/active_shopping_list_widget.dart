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

    if (state.items.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: const Center(
          child: Text('No active shopping list'),
        ),
      );
    }

    final list = state.items.first;
    final totalCount = list.items.length;
    final checkedCount =
        list.items.where((i) => i.status == ShoppingItemStatus.checked).length;
    final progress = totalCount == 0 ? 0.0 : checkedCount / totalCount;

    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.semanticsOpenActiveShoppingList,
      button: true,
      child: GestureDetector(
        onTap: () => context.push(AppRoutes.shoppingListDetail(list.id)),
        child: Container(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                list.name,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              LinearProgressIndicator(value: progress),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                '$checkedCount / $totalCount items',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
