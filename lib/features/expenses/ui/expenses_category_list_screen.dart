import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';

// ─── Private Helpers ──────────────────────────────────────────────────────────

Color _hexToColor(String hex) {
  final cleaned = hex.replaceFirst('#', '').padLeft(6, '0').substring(0, 6);
  return Color(int.tryParse('FF$cleaned', radix: 16) ?? 0xFF9E9E9E);
}

IconData _materialIconFromName(String name) {
  const map = <String, IconData>{
    'restaurant_outlined': Icons.restaurant_outlined,
    'local_cafe_outlined': Icons.local_cafe_outlined,
    'local_grocery_store_outlined': Icons.local_grocery_store_outlined,
    'fastfood_outlined': Icons.fastfood_outlined,
    'liquor_outlined': Icons.liquor_outlined,
    'directions_car_outlined': Icons.directions_car_outlined,
    'directions_bus_outlined': Icons.directions_bus_outlined,
    'local_taxi_outlined': Icons.local_taxi_outlined,
    'flight_outlined': Icons.flight_outlined,
    'train_outlined': Icons.train_outlined,
    'home_outlined': Icons.home_outlined,
    'electrical_services_outlined': Icons.electrical_services_outlined,
    'water_drop_outlined': Icons.water_drop_outlined,
    'wifi_outlined': Icons.wifi_outlined,
    'weekend_outlined': Icons.weekend_outlined,
    'medical_services_outlined': Icons.medical_services_outlined,
    'fitness_center_outlined': Icons.fitness_center_outlined,
    'local_pharmacy_outlined': Icons.local_pharmacy_outlined,
    'shopping_bag_outlined': Icons.shopping_bag_outlined,
    'checkroom_outlined': Icons.checkroom_outlined,
    'devices_outlined': Icons.devices_outlined,
    'movie_outlined': Icons.movie_outlined,
    'music_note_outlined': Icons.music_note_outlined,
    'sports_esports_outlined': Icons.sports_esports_outlined,
    'book_outlined': Icons.book_outlined,
    'account_balance_outlined': Icons.account_balance_outlined,
    'credit_card_outlined': Icons.credit_card_outlined,
    'savings_outlined': Icons.savings_outlined,
    'category_outlined': Icons.category_outlined,
    'more_horiz_outlined': Icons.more_horiz_outlined,
  };
  return map[name] ?? Icons.category_outlined;
}

// ─── Screen ───────────────────────────────────────────────────────────────────

/// S4 — Category list with flat hierarchy (parents first, children indented).
class ExpensesCategoryListScreen extends ConsumerWidget {
  const ExpensesCategoryListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(categoryListControllerProvider);

    Widget body;
    switch (state.status) {
      case CategoryListStatus.initial:
      case CategoryListStatus.loading:
        body = const LoadingView();
      case CategoryListStatus.error:
        body = ErrorView(
          message: l10n.expensesCategoriesLoadError,
          onRetry: () => ref.read(categoryListControllerProvider.notifier).load(),
        );
      case CategoryListStatus.loaded:
        if (state.categories.isEmpty) {
          body = _CategoryEmptyState();
        } else {
          body = _CategoryList(categories: state.categories);
        }
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesCategoriesTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddCategoryTooltip,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(AppRoutes.expensesCategoryCreate),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: body),
    );
  }
}

// ─── _CategoryEmptyState ──────────────────────────────────────────────────────

class _CategoryEmptyState extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.label_outlined, size: 64, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.expensesCategoriesEmpty,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesCategoriesEmptyBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton(
              onPressed: () => context.push(AppRoutes.expensesCategoryCreate),
              child: Text(l10n.expensesAddCategoryCta),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── _CategoryList ────────────────────────────────────────────────────────────

class _CategoryList extends StatelessWidget {
  const _CategoryList({required this.categories});

  final List<CategoryOut> categories;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // Pre-flatten: roots alphabetically, then each root's children alphabetically
    final roots = categories
        .where((c) => c.parentId == null)
        .toList()
      ..sort((a, b) => a.name.compareTo(b.name));

    final items = <({CategoryOut category, bool isChild})>[];
    for (final root in roots) {
      items.add((category: root, isChild: false));
      final children = categories
          .where((c) => c.parentId == root.id)
          .toList()
        ..sort((a, b) => a.name.compareTo(b.name));
      for (final child in children) {
        items.add((category: child, isChild: true));
      }
    }

    return ListView.separated(
      padding: const EdgeInsets.only(
        top: HoomiSpacing.sm,
        bottom: HoomiSpacing.xl2,
      ),
      separatorBuilder: (context, index) =>
          Divider(color: colors.hairlineSoft),
      itemCount: items.length,
      itemBuilder: (_, i) => _CategoryRow(
        category: items[i].category,
        isChild: items[i].isChild,
      ),
    );
  }
}

// ─── _CategoryRow ─────────────────────────────────────────────────────────────

class _CategoryRow extends ConsumerWidget {
  const _CategoryRow({
    required this.category,
    required this.isChild,
  });

  final CategoryOut category;
  final bool isChild;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final allCategories =
        ref.watch(categoryListControllerProvider).categories;

    final childCount =
        allCategories.where((c) => c.parentId == category.id).length;
    final hasChildren = childCount > 0;

    return Semantics(
      label:
          '${category.name}${isChild ? ', subcategory' : ''}',
      button: true,
      child: Dismissible(
        key: ValueKey(category.id),
        direction: DismissDirection.endToStart,
        background: const _SwipeDeleteBackground(),
        confirmDismiss: (_) =>
            _showDeleteSheet(context, ref, category, l10n),
        onDismissed: (_) async {
          try {
            await ref
                .read(categoryListControllerProvider.notifier)
                .delete(category.id);
          } catch (_) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.expensesDeleteCategoryError),
                ),
              );
            }
          }
        },
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            start: isChild ? HoomiSpacing.md : 0,
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _hexToColor(category.color),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Icon(
                  _materialIconFromName(category.icon),
                  color: colors.inkSoft,
                  size: 20,
                ),
              ],
            ),
            title: Text(
              category.name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            subtitle: !isChild && hasChildren
                ? Text(
                    l10n.expensesCategoryChildCount(childCount),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: colors.inkMuted,
                    ),
                  )
                : null,
            trailing: Icon(
              Icons.chevron_right,
              color: colors.inkMuted,
              size: 20,
            ),
            onTap: () =>
                context.push(AppRoutes.expensesCategoryEdit(category.id)),
          ),
        ),
      ),
    );
  }
}

// ─── _SwipeDeleteBackground ───────────────────────────────────────────────────

class _SwipeDeleteBackground extends StatelessWidget {
  const _SwipeDeleteBackground();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      color: colors.danger.withValues(alpha: 0.12),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: HoomiSpacing.lg),
      child: Icon(Icons.delete_outline, color: colors.danger, size: 24),
    );
  }
}

// ─── _showDeleteSheet ─────────────────────────────────────────────────────────

Future<bool?> _showDeleteSheet(
  BuildContext context,
  WidgetRef ref,
  CategoryOut category,
  AppLocalizations l10n,
) async {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  final hasTransactions = category.transactionCount > 0;

  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: false,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusLg),
      ),
    ),
    builder: (_) => Padding(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.delete_outline, size: 48, color: colors.danger),
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.expensesDeleteCategoryTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            hasTransactions
                ? l10n.expensesDeleteCategoryBodyWithTransactions
                : l10n.expensesDeleteCategoryBody,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colors.inkMuted,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.xl),
          Semantics(
            button: true,
            label: l10n.expensesDeleteCategoryConfirm,
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.danger,
                ),
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.expensesDeleteCategoryConfirm),
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.expensesDeleteCategoryCancel),
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
      ),
    ),
  );
}
