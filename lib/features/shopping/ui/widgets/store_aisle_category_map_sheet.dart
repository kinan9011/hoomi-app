import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../food/data/food_repository.dart';
import '../../../food/models/food_models.dart';
import '../../data/shopping_stores_controller.dart';
import '../../models/shopping_models.dart';

class StoreAisleCategoryMapSheet extends ConsumerStatefulWidget {
  const StoreAisleCategoryMapSheet({super.key, required this.store});

  final StoreOut store;

  @override
  ConsumerState<StoreAisleCategoryMapSheet> createState() =>
      _StoreAisleCategoryMapSheetState();
}

class _StoreAisleCategoryMapSheetState
    extends ConsumerState<StoreAisleCategoryMapSheet> {
  late Map<String, Set<String>> _selected;
  List<FoodCategoryOut> _categories = [];
  bool _submitting = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _selected = <String, Set<String>>{};
    for (final aisle in widget.store.aisles) {
      final aisleId = aisle.id;
      if (aisleId == null) continue;
      final ids = widget.store.aisleCategoryMap[aisleId] ?? <String>[];
      final initial = ids.toSet();
      _selected[aisleId] = initial;
    }
    _load();
  }

  Future<void> _load() async {
    try {
      final cats = await ref.read(foodRepositoryProvider).fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = cats;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  void _toggle(String aisleId, String categoryId) {
    setState(() {
      // ponytail: one-aisle-per-category mutex — clear this category from
      // every other aisle before assigning it to this one.
      for (final entry in _selected.entries.toList()) {
        if (entry.key == aisleId) continue;
        entry.value.remove(categoryId);
      }
      final current = _selected[aisleId] ?? <String>{};
      if (current.contains(categoryId)) {
        current.remove(categoryId);
      } else {
        current.add(categoryId);
      }
      _selected[aisleId] = current;
    });
  }

  Future<void> _save() async {
    setState(() => _submitting = true);
    final mapping = <String, List<String>>{
      for (final entry in _selected.entries)
        if (entry.value.isNotEmpty) entry.key: entry.value.toList(),
    };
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.shoppingMappingSaved)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.shoppingMappingSaveFailed)));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.shoppingAisleMappingTitle,
                style: textTheme.headlineLarge?.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.shoppingAisleMappingDescription,
                style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
              const SizedBox(height: HoomiSpacing.md),
              if (_loading)
                const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (widget.store.aisles.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Text(
                    l10n.shoppingNoAislesToMap,
                    style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                  ),
                )
              else
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final aisle in widget.store.aisles) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: HoomiSpacing.sm,
                          ),
                          child: Text(aisle.name, style: textTheme.titleSmall),
                        ),
                        Wrap(
                          spacing: HoomiSpacing.xs,
                          runSpacing: HoomiSpacing.xs,
                          children: [
                            for (final cat in _categories)
                              FilterChip(
                                label: Text(cat.name),
                                selected:
                                    (_selected[aisle.id] ?? const <String>{})
                                        .contains(cat.id),
                                onSelected: aisle.id == null
                                    ? null
                                    : (_) => _toggle(aisle.id!, cat.id),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              const SizedBox(height: HoomiSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _submitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: Text(l10n.shoppingCancel),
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
                          : Text(l10n.shoppingSaveMapping),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
