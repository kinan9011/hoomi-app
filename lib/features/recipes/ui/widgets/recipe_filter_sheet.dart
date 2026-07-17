import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/data/recipe_tags_controller.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class RecipeFilterSheet extends ConsumerStatefulWidget {
  const RecipeFilterSheet({
    super.key,
    required this.currentQuery,
    required this.currentReadiness,
    required this.currentSort,
    required this.onApply,
  });

  final RecipeQuery currentQuery;
  final String currentReadiness;
  final String currentSort;
  final Future<void> Function(RecipeQuery, String, String) onApply;

  @override
  ConsumerState<RecipeFilterSheet> createState() => _RecipeFilterSheetState();
}

class _RecipeFilterSheetState extends ConsumerState<RecipeFilterSheet> {
  String? _categoryId;
  late List<String> _selectedTagIds;
  late String _readiness;
  late String _sort;
  late bool _favoritesOnly;

  List<FoodCategoryOut> _categories = const [];
  bool _categoriesLoading = true;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.currentQuery.categoryId;
    _selectedTagIds = List<String>.from(widget.currentQuery.tag ?? []);
    _favoritesOnly = widget.currentQuery.favorites == true;
    _readiness = widget.currentReadiness;
    _sort = widget.currentSort;
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final repo = ref.read(recipesRepositoryProvider);
      final cats = await repo.fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = cats;
        _categoriesLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _categoriesLoading = false);
    }
  }

  void _reset() {
    setState(() {
      _categoryId = null;
      _selectedTagIds = [];
      _readiness = 'all';
      _sort = 'recent';
      _favoritesOnly = false;
    });
  }

  Future<void> _apply() async {
    final query = RecipeQuery(
      categoryId: _categoryId,
      tag: _selectedTagIds.isEmpty ? null : List<String>.from(_selectedTagIds),
      favorites: _favoritesOnly ? true : null,
    );
    await widget.onApply(query, _readiness, _sort);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final tagsState = ref.watch(recipeTagsControllerProvider);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            _SectionLabel(text: l10n.recipeListFilterCategory),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String?>(
              initialValue: _categoryId,
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                filled: true,
                fillColor: colors.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide: BorderSide.none,
                ),
              ),
              hint: Text(
                _categoriesLoading ? '…' : l10n.recipeListFilterCategoryAll,
              ),
              items: [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text(l10n.recipeListFilterCategoryAll),
                ),
                for (final c in _categories)
                  DropdownMenuItem<String?>(value: c.id, child: Text(c.name)),
              ],
              onChanged: (v) => setState(() => _categoryId = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _SectionLabel(text: l10n.recipeListFilterReadiness),
            const SizedBox(height: HoomiSpacing.sm),
            _SegmentedChoice(
              values: const [
                'all',
                'ready',
                'partial',
                'missing',
                'needs-linking',
              ],
              current: _readiness,
              labelFor: (v) {
                switch (v) {
                  case 'all':
                    return l10n.recipeListFilterReadinessAll;
                  case 'ready':
                    return l10n.recipeReadinessReady;
                  case 'partial':
                    return l10n.recipeReadinessPartial;
                  case 'missing':
                    return l10n.recipeReadinessMissing;
                  case 'needs-linking':
                    return l10n.recipeReadinessNeedsLinking;
                  default:
                    return v;
                }
              },
              onChanged: (v) => setState(() => _readiness = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _SectionLabel(text: l10n.recipeListFilterSort),
            const SizedBox(height: HoomiSpacing.sm),
            _SegmentedChoice(
              values: const ['recent', 'stocked'],
              current: _sort,
              labelFor: (v) => v == 'recent'
                  ? l10n.recipeListFilterSortRecent
                  : l10n.recipeListFilterSortStocked,
              onChanged: (v) => setState(() => _sort = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _SectionLabel(text: l10n.recipesTagsTitle),
            const SizedBox(height: HoomiSpacing.sm),
            if (tagsState.tags.isNotEmpty)
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                children: tagsState.tags.map((tag) {
                  final selected = _selectedTagIds.contains(tag.id);
                  return FilterChip(
                    label: Text(tag.name),
                    selected: selected,
                    onSelected: (value) {
                      setState(() {
                        if (value) {
                          _selectedTagIds.add(tag.id);
                        } else {
                          _selectedTagIds.remove(tag.id);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            const SizedBox(height: HoomiSpacing.md),
            SwitchListTile(
              title: Text(l10n.recipeListFilterFavorites),
              value: _favoritesOnly,
              onChanged: (v) => setState(() => _favoritesOnly = v),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _reset,
                    child: Text(l10n.recipeListFilterReset),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: _apply,
                    child: Text(l10n.recipeListFilterApply),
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

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Text(
      text.toUpperCase(),
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: colors.inkMuted,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _SegmentedChoice extends StatelessWidget {
  const _SegmentedChoice({
    required this.values,
    required this.current,
    required this.labelFor,
    required this.onChanged,
  });

  final List<String> values;
  final String current;
  final String Function(String) labelFor;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: values.map((v) {
          final selected = v == current;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => onChanged(v),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: selected ? colors.accent : colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
                child: Text(
                  labelFor(v),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: selected ? colors.accentInk : colors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
