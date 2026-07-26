import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/food_categories_controller.dart';

class FoodCategoryPickerSheet extends ConsumerStatefulWidget {
  const FoodCategoryPickerSheet({
    super.key,
    required this.selectedCategoryId,
    required this.onSelected,
    this.showDragHandle = true,
  });

  final String? selectedCategoryId;
  final ValueChanged<String?> onSelected;
  final bool showDragHandle;

  @override
  ConsumerState<FoodCategoryPickerSheet> createState() =>
      _FoodCategoryPickerSheetState();
}

class _FoodCategoryPickerSheetState
    extends ConsumerState<FoodCategoryPickerSheet> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final categories = ref.watch(foodCategoriesControllerProvider).categories;
    final normalizedQuery = _query.trim().toLowerCase();
    final filtered = normalizedQuery.isEmpty
        ? categories
        : categories
        .where(
          (category) =>
      category.name.toLowerCase().contains(normalizedQuery) ||
          category.description.toLowerCase().contains(
            normalizedQuery,
          ),
    )
        .toList(growable: false);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.showDragHandle) ...[
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.hairlineSoft,
                    borderRadius: BorderRadius.circular(
                      HoomiSpacing.radiusFull,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
            ] else
              const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.foodFilterCategory,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.commonClose,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _searchController,
              autofocus: !widget.showDragHandle,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.foodCategoriesSearchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                  tooltip: l10n.foodCategoriesClearSearch,
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Expanded(
              child: ListView(
                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,
                children: [
                  _CategoryOption(
                    title: l10n.foodCategoryNone,
                    icon: Icons.block_outlined,
                    selected: widget.selectedCategoryId == null,
                    onTap: () => _select(null),
                  ),
                  Divider(height: 1, color: colors.hairlineSoft),
                  if (filtered.isEmpty && normalizedQuery.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.lg),
                      child: Text(
                        l10n.foodCategoriesNoResults(_query.trim()),
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    )
                  else
                    for (var index = 0; index < filtered.length; index++) ...[
                      if (index > 0)
                        Divider(height: 1, color: colors.hairlineSoft),
                      _CategoryOption(
                        title: filtered[index].name,
                        subtitle: filtered[index].description.isEmpty
                            ? null
                            : filtered[index].description,
                        icon: Icons.category_outlined,
                        selected:
                        widget.selectedCategoryId == filtered[index].id,
                        onTap: () => _select(filtered[index].id),
                      ),
                    ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _select(String? id) {
    widget.onSelected(id);
    Navigator.of(context).pop();
  }
}

class _CategoryOption extends StatelessWidget {
  const _CategoryOption({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: selected
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest,
        foregroundColor: selected
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSurfaceVariant,
        child: Icon(icon),
      ),
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, maxLines: 2, overflow: TextOverflow.ellipsis),
      trailing: AnimatedSwitcher(
        duration: const Duration(milliseconds: 160),
        child: selected
            ? Icon(
          Icons.check_circle,
          key: const ValueKey(true),
          color: colorScheme.primary,
        )
            : const SizedBox.shrink(key: ValueKey(false)),
      ),
      selected: selected,
      onTap: onTap,
    );
  }
}