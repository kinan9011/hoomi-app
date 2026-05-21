import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_stores_controller.dart';
import '../../models/shopping_models.dart';

class ShoppingStorePicker extends ConsumerWidget {
  const ShoppingStorePicker({super.key, required this.onSelected});

  final void Function(String storeId) onSelected;

  Color _storeColor(StoreOut store, HoomiColors colors) {
    return colors.surfaceAlt;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.store_outlined, size: 64, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              'Choose a store',
              style: textTheme.headlineLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              'Select a store to group items by aisle.',
              style: textTheme.bodySmall?.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            if (state.status == ShoppingStoresStatus.loading)
              const CircularProgressIndicator()
            else if (state.stores.isEmpty)
              Text(
                'No stores saved.',
                style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.stores.length,
                separatorBuilder: (_, __) =>
                    Divider(height: 1, color: colors.hairlineSoft),
                itemBuilder: (_, i) {
                  final store = state.stores[i];
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 22,
                      backgroundColor: _storeColor(store, colors),
                      child: Text(store.name[0].toUpperCase()),
                    ),
                    title: Text(store.name, style: textTheme.titleLarge),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => onSelected(store.id),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
