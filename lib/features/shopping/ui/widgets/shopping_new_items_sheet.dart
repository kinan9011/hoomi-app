import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';

class ShoppingNewItemsSheet extends ConsumerStatefulWidget {
  const ShoppingNewItemsSheet({
    super.key,
    required this.listId,
    this.newItems,
  });
  final String listId;
  final List<ShoppingItemOut>? newItems;

  @override
  ConsumerState<ShoppingNewItemsSheet> createState() =>
      _ShoppingNewItemsSheetState();
}

class _ShoppingNewItemsSheetState
    extends ConsumerState<ShoppingNewItemsSheet> {
  final Set<String> _selected = {};
  bool _submitting = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final items = widget.newItems ?? const <ShoppingItemOut>[];

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Text(
                'New items since template',
                style: textTheme.headlineLarge?.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: Text(
                'Select items to sync back to the source template.',
                style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Text(
                  'No new items to sync.',
                  style: textTheme.bodySmall,
                ),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: items.length,
                  itemBuilder: (_, i) {
                    final it = items[i];
                    return CheckboxListTile(
                      value: _selected.contains(it.id),
                      title: Text(it.name),
                      subtitle: Text('${it.quantity} ${it.unit}'),
                      onChanged: (v) => setState(() {
                        if (v ?? false) {
                          _selected.add(it.id);
                        } else {
                          _selected.remove(it.id);
                        }
                      }),
                    );
                  },
                ),
              ),
            const SizedBox(height: HoomiSpacing.sm),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _submitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: const Text('Skip'),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: FilledButton(
                              onPressed: _submitting || _selected.isEmpty
                          ? null
                          : () async {
                              setState(() => _submitting = true);
                              final navigator = Navigator.of(context);
                              try {
                                await ref
                                    .read(
                                      shoppingDetailControllerProvider(
                                        widget.listId,
                                      ).notifier,
                                    )
                                    .syncNewItems(_selected.toList());
                                if (!mounted) return;
                                navigator.pop();
                              } catch (_) {
                                if (!mounted) return;
                                setState(() => _submitting = false);
                              }
                            },
                      child: _submitting
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Sync'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
