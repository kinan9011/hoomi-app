import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../data/food_categories_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_category_row.dart';

class FoodCategoriesScreen extends ConsumerWidget {
  const FoodCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(foodCategoriesControllerProvider);
    final controller = ref.read(foodCategoriesControllerProvider.notifier);

    // State guards
    if (state.status == FoodCategoriesStatus.loading &&
        state.categories.isEmpty) {
      return Scaffold(
        body: LoadingView(
          message: l10n.foodCategoriesLoading,
          semanticsLabel: l10n.foodCategoriesLoading,
        ),
      );
    }

    if (state.status == FoodCategoriesStatus.failure &&
        state.categories.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.foodCategoriesError,
          retryLabel: l10n.retry,
          onRetry: controller.load,
        ),
      );
    }

    final visible = state.visibleCategories;
    final hasCategories = state.categories.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.foodCategoriesTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l10n.addCategory,
            onPressed: () => _showCreateSheet(context, ref, l10n),
          ),
        ],
      ),
      body: Column(
        children: [
          if (hasCategories) _CategoriesToolbar(state: state),
          Expanded(
            child: state.status == FoodCategoriesStatus.empty
                ? EmptyStateView(
                    icon: Icons.category_outlined,
                    title: l10n.foodCategoriesEmpty,
                    subtitle: l10n.foodCategoriesEmptyBody,
                    action: FilledButton(
                      onPressed: () => _showCreateSheet(context, ref, l10n),
                      child: Text(l10n.addCategory),
                    ),
                  )
                : visible.isEmpty
                    ? EmptyStateView(
                        icon: Icons.search_off_outlined,
                        title: l10n.foodCategoriesNoResults(state.searchQuery),
                      )
                    : ListView.separated(
                        itemCount: visible.length,
                        separatorBuilder: (_, _) =>
                            Divider(height: 1, color: colors.hairlineSoft),
                        itemBuilder: (_, i) {
                          final cat = visible[i];
                          return FoodCategoryRow(
                            category: cat,
                            onEdit: () =>
                                _showEditSheet(context, ref, l10n, cat),
                            onDelete: () =>
                                _showDeleteSheet(context, ref, l10n, colors, cat),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  void _showCreateSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _CategoryFormSheet(
        title: l10n.addCategory,
        onSubmit: (name, description) async {
          await ref
              .read(foodCategoriesControllerProvider.notifier)
              .createCategory(
                FoodCategoryCreate(name: name, description: description),
              );
          final state = ref.read(foodCategoriesControllerProvider);
          if (state.mutationStatus == FoodCategoryMutationStatus.failure) {
            return false;
          }
          return true;
        },
      ),
    );
  }

  void _showEditSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    FoodCategoryOut category,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _CategoryFormSheet(
        title: l10n.foodCategoryEdit,
        initialName: category.name,
        initialDescription: category.description,
        onSubmit: (name, description) async {
          await ref
              .read(foodCategoriesControllerProvider.notifier)
              .updateCategory(
                category.id,
                FoodCategoryUpdate(name: name, description: description),
              );
          final state = ref.read(foodCategoriesControllerProvider);
          if (state.mutationStatus == FoodCategoryMutationStatus.failure) {
            return false;
          }
          return true;
        },
      ),
    );
  }

  void _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors colors,
    FoodCategoryOut category,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.category_outlined,
        title: l10n.foodCategoryDeleteTitle,
        description: l10n.foodCategoryDeleteDescription(category.name),
        destructiveLabel: l10n.delete,
        keepLabel: l10n.foodConsumeCancel,
        onConfirm: () async {
          await ref
              .read(foodCategoriesControllerProvider.notifier)
              .deleteCategory(category.id);
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.foodCategoryDeleteSuccess)),
              );
          }
        },
      ),
    );
  }
}

// ─── Category Form Sheet ──────────────────────────────────────────────────────

class _CategoryFormSheet extends ConsumerStatefulWidget {
  const _CategoryFormSheet({
    required this.title,
    required this.onSubmit,
    this.initialName = '',
    this.initialDescription = '',
  });

  final String title;
  final String initialName;
  final String initialDescription;
  // Returns true on success, false on failure
  final Future<bool> Function(String name, String description) onSubmit;

  @override
  ConsumerState<_CategoryFormSheet> createState() =>
      _CategoryFormSheetState();
}

class _CategoryFormSheetState extends ConsumerState<_CategoryFormSheet> {
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _nameCtrl = TextEditingController(text: widget.initialName);
    _descCtrl = TextEditingController(text: widget.initialDescription);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);

    final success = await widget.onSubmit(
      _nameCtrl.text.trim(),
      _descCtrl.text.trim(),
    );

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (success) {
      Navigator.of(context).pop();
    } else {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.foodCategoriesError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 2,
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(l10n.cancel),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: _isSubmitting ? null : _submit,
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.save),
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

// ─── Toolbar (search + sort) ──────────────────────────────────────────────────

class _CategoriesToolbar extends ConsumerStatefulWidget {
  const _CategoriesToolbar({required this.state});

  final FoodCategoriesState state;

  @override
  ConsumerState<_CategoriesToolbar> createState() => _CategoriesToolbarState();
}

class _CategoriesToolbarState extends ConsumerState<_CategoriesToolbar> {
  late final TextEditingController _searchCtrl;
  late final FocusNode _focusNode;
  late bool _searchFocused;

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController(text: widget.state.searchQuery);
    _focusNode = FocusNode();
    _searchFocused = _focusNode.hasFocus;
    _focusNode.addListener(_onFocusChanged);
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus != _searchFocused) {
      setState(() => _searchFocused = _focusNode.hasFocus);
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    _searchCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        HoomiSpacing.xs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextField(
              controller: _searchCtrl,
              focusNode: _focusNode,
              onChanged: (v) =>
                  ref.read(foodCategoriesControllerProvider.notifier).setSearch(v),
              decoration: InputDecoration(
                hintText: l10n.foodCategoriesSearchHint,
                hintStyle: TextStyle(color: colors.inkMuted),
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: colors.surfaceAlt,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide:
                      BorderSide(color: colors.hairlineSoft, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide:
                      BorderSide(color: colors.hairlineSoft, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusMd),
                  borderSide:
                      BorderSide(color: colors.accent, width: 1.5),
                ),
                suffixIcon: _searchCtrl.text.isNotEmpty
                    ? IconButton(
                        tooltip: l10n.foodCategoriesClearSearch,
                        onPressed: () {
                          _searchCtrl.clear();
                          ref
                              .read(foodCategoriesControllerProvider.notifier)
                              .setSearch('');
                          setState(() {});
                        },
                        icon: const Icon(Icons.close),
                      )
                    : null,
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            child: _searchFocused
                ? const SizedBox(width: 0)
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(width: HoomiSpacing.sm),
                        IconButton(
                          tooltip: l10n.foodCategoriesSortByName,
                          icon: Icon(
                            widget.state.nameSort == FoodCategoryNameSort.asc
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                          ),
                          onPressed: () => ref
                              .read(foodCategoriesControllerProvider.notifier)
                              .toggleNameSort(),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
