import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/category_tile.dart';

// Optional app bar integration placeholders per design system contract:
// final bool showAppBar;
// this.showAppBar = true,
// appBar: showAppBar ? _buildAppBar(context, l10n) : null,

enum _CategoryTypeFilter { all, income, expense, both }

/// S4 — Category list with One UI responsive layout, real-time search, type filtering,
/// hierarchy grouping, and drag-reorder shortcut.
class ExpensesCategoryListScreen extends ConsumerStatefulWidget {
  const ExpensesCategoryListScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  ConsumerState<ExpensesCategoryListScreen> createState() =>
      _ExpensesCategoryListScreenState();
}

class _ExpensesCategoryListScreenState
    extends ConsumerState<ExpensesCategoryListScreen> {
  static const double _desktopBreakpoint = 900;
  static const double _contentMaxWidth = 1440;

  late final TextEditingController _searchController;
  _CategoryTypeFilter _typeFilter = _CategoryTypeFilter.all;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(categoryListControllerProvider);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDesktop = screenWidth >= _desktopBreakpoint;

    Widget body;
    switch (state.status) {
      case CategoryListStatus.initial:
      case CategoryListStatus.loading:
        body = LoadingView(message: l10n.expensesCategoriesTitle);
      case CategoryListStatus.error:
        body = ErrorView(
          message: l10n.expensesCategoriesLoadError,
          retryLabel: l10n.commonRetry,
          onRetry: () =>
              ref.read(categoryListControllerProvider.notifier).load(),
        );
      case CategoryListStatus.loaded:
        if (state.categories.isEmpty) {
          body = EmptyStateView(
            icon: Icons.label_outlined,
            title: l10n.expensesCategoriesEmpty,
            subtitle: l10n.expensesCategoriesEmptyBody,
            action: FilledButton.icon(
              icon: const Icon(Icons.add_rounded),
              onPressed: () => context.push(Routes.expensesCategoryCreate_),
              label: Text(l10n.expensesAddCategoryCta),
            ),
          );
        } else {
          body = _buildContent(
            context: context,
            l10n: l10n,
            colors: colors,
            categories: state.categories,
            isDesktop: isDesktop,
          );
        }
    }

    // When optional app bar support is enabled, hide page header so the title
    // and navigation action remain single-source.
    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context, l10n) : null,
      floatingActionButton: isDesktop
          ? null
          : FloatingActionButton.extended(
              tooltip: l10n.expensesAddCategoryTooltip,
              backgroundColor: colors.accent,
              foregroundColor: colors.accentInk,
              onPressed: () => context.push(Routes.expensesCategoryCreate_),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.expensesAddCategoryCta),
            ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(
          maxWidth: _contentMaxWidth,
          child: Column(
            children: [
              if (!widget.showAppBar)
                HoomiOneUiViewingHeader(
                  title: l10n.expensesCategoriesTitle,
                  subtitle: l10n.expensesCategoriesEmptyBody,
                ),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return AppBar(
      title: Text(l10n.expensesCategoriesTitle),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => Navigator.of(context).pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.sort_rounded),
          tooltip: l10n.expensesCategoryReorderTitle,
          onPressed: () =>
              context.push(Routes.expensesBudgetCategoriesReorder_),
        ),
      ],
    );
  }

  Widget _buildContent({
    required BuildContext context,
    required AppLocalizations l10n,
    required HoomiColors colors,
    required List<CategoryOut> categories,
    required bool isDesktop,
  }) {
    // 1. Apply Search Filter
    final query = _searchController.text.trim().toLowerCase();
    final searchFiltered = categories.where((c) {
      if (query.isEmpty) return true;
      return c.name.toLowerCase().contains(query);
    }).toList();

    // 2. Apply Category Type Filter
    final typeFiltered = searchFiltered.where((c) {
      return switch (_typeFilter) {
        _CategoryTypeFilter.all => true,
        _CategoryTypeFilter.income => c.categoryType == 'income',
        _CategoryTypeFilter.expense => c.categoryType == 'expense',
        _CategoryTypeFilter.both => c.categoryType == null,
      };
    }).toList();

    // 3. Compute Metrics
    final totalCount = categories.length;
    final incomeCount = categories
        .where((c) => c.categoryType == 'income')
        .length;
    final expenseCount = categories
        .where((c) => c.categoryType == 'expense')
        .length;
    final bothCount = categories.where((c) => c.categoryType == null).length;

    return RefreshIndicator(
      onRefresh: () => ref.read(categoryListControllerProvider.notifier).load(),
      child: Column(
        children: [
          // Filter & Summary Controls Focus Block
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
            ),
            child: HoomiCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Search Field & Reorder Shortcut
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            hintText: l10n.expensesCategoryNameHint,
                            prefixIcon: const Icon(Icons.search_rounded),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.close_rounded),
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() {});
                                    },
                                  )
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusMd,
                              ),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.md,
                              vertical: HoomiSpacing.sm,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      IconButton.filledTonal(
                        icon: const Icon(Icons.swap_vert_rounded),
                        tooltip: l10n.expensesCategoryReorderTitle,
                        onPressed: () => context.push(
                          Routes.expensesBudgetCategoriesReorder_,
                        ),
                      ),
                      if (isDesktop) ...[
                        const SizedBox(width: HoomiSpacing.sm),
                        FilledButton.icon(
                          icon: const Icon(Icons.add_rounded),
                          onPressed: () =>
                              context.push(Routes.expensesCategoryCreate_),
                          label: Text(l10n.expensesAddCategoryCta),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.md),

                  // Category Type Filter Segment Controls
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        FilterChip(
                          selected: _typeFilter == _CategoryTypeFilter.all,
                          label: Text(
                            '${l10n.expensesCategoryTypeBoth} ($totalCount)',
                          ),
                          onSelected: (_) => setState(
                            () => _typeFilter = _CategoryTypeFilter.all,
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.xs),
                        FilterChip(
                          selected: _typeFilter == _CategoryTypeFilter.income,
                          avatar: Icon(
                            Icons.arrow_downward_rounded,
                            size: 14,
                            color: colors.success,
                          ),
                          label: Text(
                            '${l10n.expensesCategoryTypeIncome} ($incomeCount)',
                          ),
                          onSelected: (_) => setState(
                            () => _typeFilter = _CategoryTypeFilter.income,
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.xs),
                        FilterChip(
                          selected: _typeFilter == _CategoryTypeFilter.expense,
                          avatar: Icon(
                            Icons.arrow_upward_rounded,
                            size: 14,
                            color: colors.danger,
                          ),
                          label: Text(
                            '${l10n.expensesCategoryTypeExpense} ($expenseCount)',
                          ),
                          onSelected: (_) => setState(
                            () => _typeFilter = _CategoryTypeFilter.expense,
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.xs),
                        FilterChip(
                          selected: _typeFilter == _CategoryTypeFilter.both,
                          avatar: Icon(
                            Icons.swap_vert_rounded,
                            size: 14,
                            color: colors.accent,
                          ),
                          label: Text(
                            '${l10n.expensesCategoryTypeBoth} ($bothCount)',
                          ),
                          onSelected: (_) => setState(
                            () => _typeFilter = _CategoryTypeFilter.both,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Categories List/Grid Area
          Expanded(
            child: typeFiltered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.xl),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 48,
                            color: colors.inkMuted,
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          Text(
                            l10n.expensesCategoriesEmpty,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: colors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : isDesktop
                ? _buildDesktopGrid(
                    context: context,
                    l10n: l10n,
                    allCategories: categories,
                    filteredCategories: typeFiltered,
                  )
                : _buildMobileList(
                    context: context,
                    l10n: l10n,
                    allCategories: categories,
                    filteredCategories: typeFiltered,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileList({
    required BuildContext context,
    required AppLocalizations l10n,
    required List<CategoryOut> allCategories,
    required List<CategoryOut> filteredCategories,
  }) {
    // Organize by roots and children
    final filteredIds = filteredCategories.map((c) => c.id).toSet();
    final roots =
        allCategories
            .where((c) => c.parentId == null && filteredIds.contains(c.id))
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));

    // Also include children whose parent might not match filter if searching
    final items = <({CategoryOut category, bool isChild})>[];
    for (final root in roots) {
      items.add((category: root, isChild: false));
      final children =
          allCategories
              .where((c) => c.parentId == root.id && filteredIds.contains(c.id))
              .toList()
            ..sort((a, b) => a.name.compareTo(b.name));
      for (final child in children) {
        items.add((category: child, isChild: true));
      }
    }

    // Add orphaned subcategories if parent was filtered out
    final processedIds = items.map((i) => i.category.id).toSet();
    final orphaned =
        filteredCategories
            .where((c) => c.parentId != null && !processedIds.contains(c.id))
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));
    for (final child in orphaned) {
      items.add((category: child, isChild: true));
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiOneUi.minimumSideMargin,
      ).copyWith(bottom: HoomiSpacing.xl3),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final childCount = allCategories
            .where((c) => c.parentId == item.category.id)
            .length;

        return CategoryTile(
          category: item.category,
          isChild: item.isChild,
          childCount: childCount,
          onTap: () =>
              context.push(Routes.expensesCategoryEdit_(id: item.category.id)),
          onDeleteConfirm: () =>
              _showDeleteSheet(context, ref, item.category, l10n),
        );
      },
    );
  }

  Widget _buildDesktopGrid({
    required BuildContext context,
    required AppLocalizations l10n,
    required List<CategoryOut> allCategories,
    required List<CategoryOut> filteredCategories,
  }) {
    final filteredIds = filteredCategories.map((c) => c.id).toSet();
    final roots =
        allCategories
            .where((c) => c.parentId == null && filteredIds.contains(c.id))
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));

    return GridView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiOneUi.minimumSideMargin,
      ).copyWith(bottom: HoomiSpacing.xl3),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.5,
        crossAxisSpacing: HoomiSpacing.lg,
        mainAxisSpacing: HoomiSpacing.lg,
      ),
      itemCount: roots.length,
      itemBuilder: (context, index) {
        final root = roots[index];
        final children =
            allCategories
                .where(
                  (c) => c.parentId == root.id && filteredIds.contains(c.id),
                )
                .toList()
              ..sort((a, b) => a.name.compareTo(b.name));

        return HoomiCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CategoryTile(
                category: root,
                isChild: false,
                childCount: children.length,
                onTap: () =>
                    context.push(Routes.expensesCategoryEdit_(id: root.id)),
                onDeleteConfirm: () =>
                    _showDeleteSheet(context, ref, root, l10n),
              ),
              if (children.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: children
                          .map(
                            (child) => CategoryTile(
                              category: child,
                              isChild: true,
                              childCount: 0,
                              onTap: () => context.push(
                                Routes.expensesCategoryEdit_(id: child.id),
                              ),
                              onDeleteConfirm: () =>
                                  _showDeleteSheet(context, ref, child, l10n),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

Future<bool?> _showDeleteSheet(
  BuildContext context,
  WidgetRef ref,
  CategoryOut category,
  AppLocalizations l10n,
) async {
  final hasTransactions = category.transactionCount > 0;
  var confirmed = false;

  await showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => ConfirmDeleteSheet(
      icon: Icons.delete_outline_rounded,
      title: l10n.expensesDeleteCategoryTitle,
      description: hasTransactions
          ? l10n.expensesDeleteCategoryBodyWithTransactions
          : l10n.expensesDeleteCategoryBody,
      destructiveLabel: l10n.expensesDeleteCategoryConfirm,
      keepLabel: l10n.expensesDeleteCategoryCancel,
      onConfirm: () {
        confirmed = true;
      },
    ),
  );

  if (confirmed) {
    try {
      await ref
          .read(categoryListControllerProvider.notifier)
          .delete(category.id);
      return true;
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.expensesDeleteCategoryError)),
        );
      }
      return false;
    }
  }
  return false;
}
