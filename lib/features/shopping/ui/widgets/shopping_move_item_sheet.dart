import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_detail_controller.dart';
import '../../data/shopping_lists_controller.dart';
import '../../models/shopping_models.dart';

class ShoppingMoveItemSheet extends ConsumerStatefulWidget {
  const ShoppingMoveItemSheet({
    super.key,
    required this.currentListId,
    required this.itemId,
  });

  final String currentListId;
  final String itemId;

  @override
  ConsumerState<ShoppingMoveItemSheet> createState() =>
      _ShoppingMoveItemSheetState();
}

class _ShoppingMoveItemSheetState extends ConsumerState<ShoppingMoveItemSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingListsControllerProvider);
    // ponytail: target must be active non-template.
    final filtered = state.items
        .where((l) => l.id != widget.currentListId)
        .where((l) =>
            l.status == ShoppingListStatus.active && !l.isTemplate)
        .where(
          (l) =>
              _query.isEmpty ||
              l.name.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();

    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Move to list',
              style: textTheme.headlineLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search lists...',
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (filtered.isEmpty)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Text(
                  'No other lists. Create one first.',
                  style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: filtered.length,
                  itemBuilder: (_, i) {
                    final list = filtered[i];
                    return ListTile(
                      leading: const Icon(Icons.list_alt_outlined),
                      title: Text(list.name),
                      subtitle: Text('${list.itemCount} items'),
                      onTap: () => _move(list),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _move(ShoppingListOut target) async {
    try {
      await ref
          .read(shoppingDetailControllerProvider(widget.currentListId).notifier)
          .moveItemTo(widget.itemId, target.id);
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Moved to "${target.name}".')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not move item. Try again.')),
      );
    }
  }
}