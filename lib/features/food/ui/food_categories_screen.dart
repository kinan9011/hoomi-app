import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_categories_view.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../data/food_categories_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_category_row.dart';

/// Food categories: the shared [PantryCategoriesView] with food's state,
/// wording and card rows.
class FoodCategoriesScreen extends ConsumerWidget {
  const FoodCategoriesScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  static final _config = PantryCategoriesConfig<FoodCategoryOut>(
    idOf: (category) => category.id,
    nameOf: (category) => category.name,
    descriptionOf: (category) => category.description,
    rowBuilder: (context, category, onEdit, onDelete) => FoodCategoryRow(
      category: category,
      onTap: onEdit,
      onEdit: onEdit,
      onDelete: onDelete,
    ),
    storageKeyPrefix: 'food-category',
    filteredEmptyKey: const ValueKey('category-filtered-empty'),
    // The rows are cards with this side margin; line the rest up with them.
    horizontalInset: HoomiSpacing.md,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodCategoriesControllerProvider);
    final controller = ref.read(foodCategoriesControllerProvider.notifier);

    return PantryCategoriesView<FoodCategoryOut>(
      showAppBar: showAppBar,
      config: _config,
      strings: _strings(l10n),
      data: PantryCategoriesData(
        categories: state.categories,
        visibleCategories: state.visibleCategories,
        searchQuery: state.searchQuery,
        isLoading: state.status == FoodCategoriesStatus.loading,
        isFailure: state.status == FoodCategoriesStatus.failure,
        sortAscending: state.nameSort == FoodCategoryNameSort.asc,
      ),
      actions: PantryCategoriesActions(
        load: controller.load,
        setSearch: controller.setSearch,
        toggleSort: controller.toggleNameSort,
        isNameTaken: (name, {exceptId}) => ref
            .read(foodCategoriesControllerProvider)
            .isDuplicateName(name, exceptId: exceptId),
        create: (name, description) async {
          await ref
              .read(foodCategoriesControllerProvider.notifier)
              .createCategory(
                FoodCategoryCreate(name: name, description: description),
              );
          return _takeMutationError(ref, l10n);
        },
        update: (category, name, description) async {
          await ref
              .read(foodCategoriesControllerProvider.notifier)
              .updateCategory(
                category.id,
                FoodCategoryUpdate(name: name, description: description),
              );
          return _takeMutationError(ref, l10n);
        },
        delete: (category) async {
          await ref
              .read(foodCategoriesControllerProvider.notifier)
              .deleteCategory(category.id);
          return ref.read(foodCategoriesControllerProvider).mutationStatus !=
              FoodCategoryMutationStatus.failure;
        },
        // Says how many items lose the category.
        deleteDescription: (category) => category.itemCount > 0
            ? '${l10n.foodCategoryDeleteDescription(category.name)}\n\n'
                  '${l10n.foodCategoryDeleteInUse(category.itemCount)}'
            : l10n.foodCategoryDeleteDescription(category.name),
      ),
    );
  }

  /// Null on success, otherwise the message to show inside the form.
  static String? _takeMutationError(WidgetRef ref, AppLocalizations l10n) {
    final latest = ref.read(foodCategoriesControllerProvider);
    if (latest.mutationStatus != FoodCategoryMutationStatus.failure) {
      return null;
    }
    final error = latest.mutationError;
    if (error is ConflictException) return l10n.foodCategoryNameDuplicate;
    if (error is ValidationException && error.code == 'empty_name') {
      return l10n.foodCategoryNameRequired;
    }
    return error is AppException && error.message.trim().isNotEmpty
        ? error.message
        : l10n.foodCategorySaveError;
  }

  static PantryCategoriesStrings _strings(AppLocalizations l10n) {
    return PantryCategoriesStrings(
      title: l10n.foodCategoriesTitle,
      loading: l10n.foodCategoriesLoading,
      loadError: l10n.foodCategoriesError,
      empty: l10n.foodCategoriesEmpty,
      emptyBody: l10n.foodCategoriesEmptyBody,
      addLabel: l10n.addCategory,
      addTooltip: l10n.addCategory,
      searchHint: l10n.foodCategoriesSearchHint,
      clearSearch: l10n.foodCategoriesClearSearch,
      count: l10n.foodCategoriesCount,
      clearFilters: l10n.foodClearFilters,
      filtersTooltip: l10n.foodCategoriesFiltersTooltip,
      filterAll: l10n.foodCategoriesFilterAll,
      filterWithDescription: l10n.foodCategoriesFilterWithDescription,
      filterWithoutDescription: l10n.foodCategoriesFilterWithoutDescription,
      sortAscending: l10n.foodCategoriesSortAscending,
      sortDescending: l10n.foodCategoriesSortDescending,
      refresh: l10n.foodCategoriesRefresh,
      viewTooltip: l10n.foodCategoriesViewTooltip,
      viewList: l10n.foodViewList,
      viewGrid: l10n.foodViewGrid,
      viewTable: l10n.foodViewTable,
      noDescription: l10n.foodCategoryNoDescription,
      editAction: l10n.foodCategoryEdit,
      deleteAction: l10n.foodCategoryDelete,
      filteredEmpty: l10n.foodCategoriesFilteredEmpty,
      filteredEmptyBody: l10n.foodCategoriesFilteredEmptyBody,
      noResults: l10n.foodCategoriesNoResults,
      nameRequired: l10n.foodCategoryNameRequired,
      nameTaken: l10n.foodCategoryNameDuplicate,
      saveError: l10n.foodCategorySaveError,
      createSuccess: l10n.foodCategoryCreateSuccess,
      updateSuccess: l10n.foodCategoryUpdateSuccess,
      deleteTitle: l10n.foodCategoryDeleteTitle,
      deleteKeep: l10n.foodCategoryDeleteCancel,
      deleteSuccess: l10n.foodCategoryDeleteSuccess,
      deleteError: l10n.foodCategoryDeleteError,
    );
  }
}
