import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/shopping_stores_controller.dart';
import '../../models/shopping_models.dart';

class StoreAisleCategoryMapSheet extends ConsumerStatefulWidget {
  const StoreAisleCategoryMapSheet({
    super.key,
    required this.storeId,
    required this.aisles,
    required this.mapping,
  });

  final String storeId;
  final List<AisleOut> aisles;
  final StoreCategoryMapping mapping;

  @override
  ConsumerState<StoreAisleCategoryMapSheet> createState() =>
      _StoreAisleCategoryMapSheetState();
}

class _StoreAisleCategoryMapSheetState
    extends ConsumerState<StoreAisleCategoryMapSheet> {
  late Map<String, String?> _categoryToAisle;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _categoryToAisle = {};
    for (final entry in widget.mapping.mappings) {
      for (final catId in entry.categoryIds) {
        _categoryToAisle[catId] = entry.aisleId;
      }
    }
  }

  Future<void> _save() async {
    setState(() => _submitting = true);
    final entries = <AisleCategoryEntry>[];
    for (final aisle in widget.aisles) {
      final cats = _categoryToAisle.entries
          .where((e) => e.value == aisle.id)
          .map((e) => e.key)
          .toList();
      entries.add(AisleCategoryEntry(
        aisleId: aisle.id,
        aisleName: aisle.name,
        categoryIds: cats,
      ));
    }
    final mapping = StoreCategoryMapping(
      storeId: widget.storeId,
      mappings: entries,
    );
    try {
      await ref
          .read(shoppingStoresControllerProvider.notifier)
          .updateAisleMappingStore(widget.storeId, mapping);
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
    final categories = <String>{
      for (final entry in widget.mapping.mappings) ...entry.categoryIds,
    }.toList();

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
            const SizedBox(height: HoomiSpacing.md),
            if (categories.isEmpty)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Text(
                  'No categories to map. Add some first.',
                  style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
              )
            else
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: categories.length,
                  itemBuilder: (_, i) {
                    final catId = categories[i];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: HoomiSpacing.xs,
                      ),
                      child: Row(
                        children: [
                          Expanded(child: Text(catId)),
                          DropdownButton<String?>(
                            value: _categoryToAisle[catId],
                            hint: const Text('(none)'),
                            items: [
                              const DropdownMenuItem<String?>(
                                value: null,
                                child: Text('(none)'),
                              ),
                              ...widget.aisles.map(
                                (a) => DropdownMenuItem<String?>(
                                  value: a.id,
                                  child: Text(a.name),
                                ),
                              ),
                            ],
                            onChanged: (v) {
                              setState(() => _categoryToAisle[catId] = v);
                            },
                          ),
                        ],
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