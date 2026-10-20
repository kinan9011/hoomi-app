import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/category_tile.dart';

/// Filter values mirror the backend `category_type` enum.
enum _CategoryTypeFilter { all, expense, income, transfer }

typedef _Entry = ({CategoryOut category, bool isChild});

/// Category list (List pattern): title with count, search + reorder, type
/// chips, then one glass card per root category with its subcategories.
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

  Future<void> _openReorder() async {
    await context.push<bool>(Routes.expensesBudgetCategoriesReorder_);
    // The reorder screen saves or resets server-side; pick up the new state.
    if (!mounted) return;
    await ref.read(categoryListControllerProvider.notifier).load();
  }

  void _openCreate() => context.push(Routes.expensesCategoryCreate_);

  Future<void> _reload() =>
      ref.read(categoryListControllerProvider.notifier).load();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(categoryListControllerProvider);
    final isDesktop = MediaQuery.sizeOf(context).width >= _desktopBreakpoint;
    final loaded = state.status == CategoryListStatus.loaded;

    final List<Widget> body;
    switch (state.status) {
      case CategoryListStatus.initial:
      case CategoryListStatus.loading:
        body = [
          _StateBox(child: LoadingView(message: l10n.expensesCategoriesTitle)),
        ];
      case CategoryListStatus.error:
        body = [
          _StateBox(
            child: ErrorView(
              message: l10n.expensesCategoriesLoadError,
              retryLabel: l10n.commonRetry,
              onRetry: _reload,
            ),
          ),
        ];
      case CategoryListStatus.loaded:
        body = state.categories.isEmpty
            ? [
                EmptyStateView(
                  icon: Icons.label_outlined,
                  title: l10n.expensesCategoriesEmpty,
                  subtitle: l10n.expensesCategoriesEmptyBody,
                  action: HButton(
                    icon: Icons.add_rounded,
                    label: l10n.expensesAddCategoryCta,
                    onPressed: _openCreate,
                  ),
                ),
              ]
            : _buildContent(l10n, state.categories, isDesktop);
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: isDesktop
          ? null
          : HFab(label: l10n.expensesAddCategoryCta, onPressed: _openCreate),
      body: GlassScreen(
        top: widget.showAppBar
            ? shellTopBar(
                context,
                title: l10n.expensesCategoriesTitle,
                actions: [
                  HIconButton(
                    icon: Icons.sort_rounded,
                    label: l10n.expensesCategoryReorderTitle,
                    onPressed: _openReorder,
                  ),
                ],
              )
            : null,
        onRefresh: _reload,
        children: [
          BigTitle(
            title: l10n.expensesCategoriesTitle,
            subtitle: loaded
                ? l10n.moneyCategoriesCount(state.categories.length)
                : null,
            module: HoomiModule.expenses,
          ),
          ...body,
          // Keeps the last card clear of the floating Add button.
          if (!isDesktop) const SizedBox(height: 72),
        ],
      ),
    );
  }

  List<Widget> _buildContent(
    AppLocalizations l10n,
    List<CategoryOut> categories,
    bool isDesktop,
  ) {
    final query = _searchController.text.trim().toLowerCase();
    final filtered = categories.where((c) {
      if (query.isNotEmpty && !c.name.toLowerCase().contains(query)) {
        return false;
      }
      return switch (_typeFilter) {
        _CategoryTypeFilter.all => true,
        _CategoryTypeFilter.income => c.categoryType == 'income',
        _CategoryTypeFilter.expense => c.categoryType == 'expense',
        _CategoryTypeFilter.transfer => c.categoryType == 'transfer',
      };
    }).toList();

    int countOf(String type) =>
        categories.where((c) => c.categoryType == type).length;

    Widget chip(
      _CategoryTypeFilter value,
      String label,
      int count, {
      IconData? icon,
    }) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: HChip(
          selected: _typeFilter == value,
          icon: icon,
          label: '$label ($count)',
          onTap: () => setState(() => _typeFilter = value),
        ),
      );
    }

    final groups = _groups(categories, filtered);
    return [
      Row(
        children: [
          Expanded(
            child: HField(
              controller: _searchController,
              hint: l10n.expensesCategoriesSearchHint,
              icon: Icons.search_rounded,
              onChanged: (_) => setState(() {}),
            ),
          ),
          const SizedBox(width: 10),
          HIconButton(
            icon: Icons.swap_vert_rounded,
            label: l10n.expensesCategoryReorderTitle,
            onPressed: _openReorder,
          ),
          if (isDesktop) ...[
            const SizedBox(width: 10),
            HButton(
              icon: Icons.add_rounded,
              label: l10n.expensesAddCategoryCta,
              onPressed: _openCreate,
            ),
          ],
        ],
      ),
      const SizedBox(height: 12),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            chip(
              _CategoryTypeFilter.all,
              l10n.expensesCategoryFilterAll,
              categories.length,
            ),
            chip(
              _CategoryTypeFilter.expense,
              l10n.expensesCategoryTypeExpense,
              countOf('expense'),
              icon: Icons.arrow_upward_rounded,
            ),
            chip(
              _CategoryTypeFilter.income,
              l10n.expensesCategoryTypeIncome,
              countOf('income'),
              icon: Icons.arrow_downward_rounded,
            ),
            if (countOf('transfer') > 0)
              chip(
                _CategoryTypeFilter.transfer,
                l10n.expensesTransactionTypeTransfer,
                countOf('transfer'),
                icon: Icons.swap_horiz_rounded,
              ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      if (groups.isEmpty)
        EmptyStateView(
          icon: Icons.search_off_rounded,
          title: l10n.globalSearchNoResults,
        )
      else if (isDesktop)
        // Two columns of root cards, each as tall as its subcategories.
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final column in const [0, 1]) ...[
              if (column == 1) const SizedBox(width: 16),
              Expanded(
                child: Column(
                  children: [
                    for (var i = column; i < groups.length; i += 2)
                      _groupCard(l10n, categories, groups[i]),
                  ],
                ),
              ),
            ],
          ],
        )
      else
        for (final group in groups) _groupCard(l10n, categories, group),
    ];
  }

  /// Roots in backend display order (set on the reorder screen) with their
  /// matching subcategories; subcategories whose parent was filtered out
  /// form a last group of their own.
  List<List<_Entry>> _groups(List<CategoryOut> all, List<CategoryOut> shown) {
    final ids = shown.map((c) => c.id).toSet();
    final groups = <List<_Entry>>[];
    final placed = <String>{};
    for (final root in all.where((c) => c.parentId == null)) {
      if (!ids.contains(root.id)) continue;
      placed.add(root.id);
      final group = <_Entry>[(category: root, isChild: false)];
      for (final child in all.where(
        (c) => c.parentId == root.id && ids.contains(c.id),
      )) {
        placed.add(child.id);
        group.add((category: child, isChild: true));
      }
      groups.add(group);
    }
    final orphans = shown.where(
      (c) => c.parentId != null && !placed.contains(c.id),
    );
    if (orphans.isNotEmpty) {
      groups.add([for (final c in orphans) (category: c, isChild: true)]);
    }
    return groups;
  }

  Widget _groupCard(
    AppLocalizations l10n,
    List<CategoryOut> all,
    List<_Entry> group,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassList(
        children: [
          for (final item in group)
            CategoryTile(
              category: item.category,
              isChild: item.isChild,
              childCount: all
                  .where((c) => c.parentId == item.category.id)
                  .length,
              onTap: () => context.push(
                Routes.expensesCategoryEdit_(id: item.category.id),
              ),
              onDeleteConfirm: () =>
                  _showDeleteSheet(context, ref, item.category, l10n),
            ),
        ],
      ),
    );
  }
}

/// Loading / error body with room to centre in, below the title.
class _StateBox extends StatelessWidget {
  const _StateBox({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 320),
    child: child,
  );
}

Future<bool?> _showDeleteSheet(
  BuildContext context,
  WidgetRef ref,
  CategoryOut category,
  AppLocalizations l10n,
) async {
  // Backend DeleteCategory also removes the direct subcategories, and only
  // soft-deletes (hides) the category when transactions still reference it.
  final children = ref
      .read(categoryListControllerProvider)
      .categories
      .where((c) => c.parentId == category.id)
      .toList(growable: false);
  final inUse =
      category.transactionCount +
      children.fold<int>(0, (sum, c) => sum + c.transactionCount);
  final description = [
    if (inUse > 0)
      l10n.expensesDeleteCategoryBodyInUse(inUse)
    else
      l10n.expensesDeleteCategoryBody,
    if (children.isNotEmpty)
      l10n.expensesDeleteCategoryBodyChildren(children.length),
  ].join('\n\n');

  final confirmed = await ConfirmDeleteSheet.show(
    context,
    icon: Icons.delete_outline_rounded,
    title: l10n.expensesDeleteCategoryTitle,
    description: description,
    destructiveLabel: l10n.expensesDeleteCategoryConfirm,
    keepLabel: l10n.expensesDeleteCategoryCancel,
  );

  if (!confirmed || !context.mounted) return false;
  final messenger = ScaffoldMessenger.maybeOf(context);
  try {
    await ref.read(categoryListControllerProvider.notifier).delete(category.id);
    messenger?.showSnackBar(
      SnackBar(content: Text(l10n.expensesDeleteCategorySuccess)),
    );
    return true;
  } catch (_) {
    messenger?.showSnackBar(
      SnackBar(content: Text(l10n.expensesDeleteCategoryError)),
    );
    return false;
  }
}
