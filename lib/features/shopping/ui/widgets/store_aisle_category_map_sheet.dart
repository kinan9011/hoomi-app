import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_stores_controller.dart';
import '../../models/shopping_models.dart';

class StoreAisleCategoryMapSheet extends ConsumerStatefulWidget {
  const StoreAisleCategoryMapSheet({
    super.key,
    required this.store,
  });

  final StoreOut store;

  @override
  ConsumerState<StoreAisleCategoryMapSheet> createState() =>
      _StoreAisleCategoryMapSheetState();
}

class _StoreAisleCategoryMapSheetState
    extends ConsumerState<StoreAisleCategoryMapSheet> {
  late Map<String, TextEditingController> _controllers;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _controllers = {
      for (final aisle in widget.store.aisles)
        aisle.id ?? aisle.name: TextEditingController(
          text: (widget.store.aisleCategoryMap[aisle.id] ??
                  widget.store.aisleCategoryMap[aisle.name] ??
                  const <String>[])
              .join(', '),
        ),
    };
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _submitting = true);
    final mapping = <String, List<String>>{};
    widget.store.aisles.forEach((aisle) {
      final key = aisle.id ?? aisle.name;
      final raw = _controllers[key]?.text ?? '';
      final cats = raw
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
      if (aisle.id != null && cats.isNotEmpty) {
        mapping[aisle.id!] = cats;
      }
    });
    try {
      await ref
          .read(shoppingStoresControllerProvider.notifier)
          .updateStore(
            widget.store.id,
            StoreUpdate(
              name: widget.store.name,
              description: widget.store.description,
              address: widget.store.address,
              color: widget.store.color,
              aisles: widget.store.aisles,
              aisleCategoryMap: mapping,
            ),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mapping saved.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save mapping.')),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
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
              'Category ↔ Aisle mapping',
              style: textTheme.headlineLarge?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              'Comma-separated category IDs per aisle.',
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (widget.store.aisles.isEmpty)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Text(
                  'No aisles to map. Add some first.',
                  style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.store.aisles.length,
                  itemBuilder: (_, i) {
                    final aisle = widget.store.aisles[i];
                    final key = aisle.id ?? aisle.name;
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: HoomiSpacing.xs,
                      ),
                      child: TextField(
                        controller: _controllers[key],
                        decoration: InputDecoration(
                          labelText: aisle.name,
                          hintText: 'cat-id-1, cat-id-2',
                        ),
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed:
                        _submitting ? null : () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: FilledButton(
                    onPressed: _submitting ? null : _save,
                    child: _submitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Save mapping'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}