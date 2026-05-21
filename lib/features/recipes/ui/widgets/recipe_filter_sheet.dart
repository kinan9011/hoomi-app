import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/section_header.dart';
import 'package:hoomi_app/features/recipes/data/recipe_tags_controller.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';

class RecipeFilterSheet extends ConsumerStatefulWidget {
  const RecipeFilterSheet({
    super.key,
    required this.currentQuery,
    required this.onApply,
  });

  final RecipeQuery currentQuery;
  final Future<void> Function(RecipeQuery) onApply;

  @override
  ConsumerState<RecipeFilterSheet> createState() => _RecipeFilterSheetState();
}

class _RecipeFilterSheetState extends ConsumerState<RecipeFilterSheet> {
  late List<String> _selectedTagIds;
  late bool _favoritesOnly;

  @override
  void initState() {
    super.initState();
    _selectedTagIds = List<String>.from(widget.currentQuery.tag ?? []);
    _favoritesOnly = widget.currentQuery.favorites == true;
  }

  void _reset() {
    setState(() {
      _selectedTagIds = [];
      _favoritesOnly = false;
    });
  }

  Future<void> _apply() async {
    final query = RecipeQuery(
      tag: _selectedTagIds.isEmpty ? null : List<String>.from(_selectedTagIds),
      favorites: _favoritesOnly ? true : null,
    );
    await widget.onApply(query);
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SectionHeader(label: 'Tags'),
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
              title: const Text('Favorites only'),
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
                    child: const Text('Reset'),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: _apply,
                    child: const Text('Apply'),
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
