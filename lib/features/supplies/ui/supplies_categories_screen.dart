import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_categories_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../data/supplies_categories_controller.dart';
import '../models/supplies_models.dart';
import 'widgets/supply_category_row.dart';

/// Supplies categories: the shared [PantryCategoriesView] with supplies'
/// state, wording and edge-to-edge rows.
class SuppliesCategoriesScreen extends ConsumerWidget {
  const SuppliesCategoriesScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  static final _config = PantryCategoriesConfig<SupplyCategoryOut>(
    idOf: (category) => category.id,
    nameOf: (category) => category.name,
    descriptionOf: (category) => category.description,
    rowBuilder: (context, category, onEdit, onDelete) => SupplyCategoryRow(
      category: category,
      onTap: onEdit,
      onEdit: onEdit,
      onDelete: onDelete,
    ),
    storageKeyPrefix: 'supply-category',
    filteredEmptyKey: const ValueKey('supply-category-filtered-empty'),
    module: HoomiModule.supplies,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(suppliesCategoriesControllerProvider);
    final controller = ref.read(suppliesCategoriesControllerProvider.notifier);

    return PantryCategoriesView<SupplyCategoryOut>(
      showAppBar: showAppBar,
      config: _config,
      strings: _strings(l10n),
      data: PantryCategoriesData(
        categories: state.categories,
        visibleCategories: state.visibleCategories,
        searchQuery: state.searchQuery,
        isLoading: state.status == SuppliesCategoriesStatus.loading,
        isFailure: state.status == SuppliesCategoriesStatus.failure,
        sortAscending: state.nameSort == SuppliesCategoryNameSort.asc,
      ),
      actions: PantryCategoriesActions(
        load: controller.load,
        setSearch: controller.setSearch,
        toggleSort: controller.toggleNameSort,
        isNameTaken: (name, {exceptId}) => ref
            .read(suppliesCategoriesControllerProvider.notifier)
            .isNameTaken(name, exceptId: exceptId),
        create: (name, description) async {
          await ref
              .read(suppliesCategoriesControllerProvider.notifier)
              .createCategory(
                SupplyCategoryCreate(name: name, description: description),
              );
          return _takeMutationError(ref, l10n);
        },
        update: (category, name, description) async {
          await ref
              .read(suppliesCategoriesControllerProvider.notifier)
              .updateCategory(
                category.id,
                SupplyCategoryUpdate(name: name, description: description),
              );
          return _takeMutationError(ref, l10n);
        },
        delete: (category) async {
          await ref
              .read(suppliesCategoriesControllerProvider.notifier)
              .deleteCategory(category.id);
          return ref
                  .read(suppliesCategoriesControllerProvider)
                  .mutationStatus !=
              SuppliesCategoryMutationStatus.failure;
        },
        deleteDescription: (category) =>
            l10n.pantryCategoryDeleteDescription(category.name),
      ),
    );
  }

  /// Null on success, otherwise the message to show inside the form. A 409
  /// means the name was taken on another device.
  static String? _takeMutationError(WidgetRef ref, AppLocalizations l10n) {
    final state = ref.read(suppliesCategoriesControllerProvider);
    if (state.mutationStatus != SuppliesCategoryMutationStatus.failure) {
      return null;
    }
    return state.mutationError is ConflictException
        ? l10n.pantrySuppliesCategoryNameTaken
        : l10n.pantrySuppliesCategorySaveError;
  }

  static PantryCategoriesStrings _strings(AppLocalizations l10n) {
    return PantryCategoriesStrings(
      title: l10n.pantryCategoriesTitle,
      loading: l10n.pantryCategoriesLoading,
      loadError: l10n.pantryCategoriesError,
      empty: l10n.pantryCategoriesEmpty,
      emptyBody: l10n.pantryCategoriesEmptyBody,
      addLabel: l10n.addSupplyCategory,
      addTooltip: l10n.addSupplyCategoryTooltip,
      searchHint: l10n.pantryCategoriesSearchHint,
      clearSearch: l10n.pantryCategoriesClearSearch,
      count: l10n.pantrySuppliesCategoriesCount,
      clearFilters: l10n.pantrySuppliesClearFilters,
      filtersTooltip: l10n.pantrySuppliesCategoriesFiltersTooltip,
      filterAll: l10n.pantrySuppliesCategoriesFilterAll,
      filterWithDescription: l10n.pantrySuppliesCategoriesFilterWithDescription,
      filterWithoutDescription:
          l10n.pantrySuppliesCategoriesFilterWithoutDescription,
      sortAscending: l10n.pantrySuppliesCategoriesSortAscending,
      sortDescending: l10n.pantrySuppliesCategoriesSortDescending,
      refresh: l10n.pantrySuppliesCategoriesRefresh,
      viewTooltip: l10n.pantrySuppliesCategoriesViewTooltip,
      viewList: l10n.pantrySuppliesViewList,
      viewGrid: l10n.pantrySuppliesViewGrid,
      viewTable: l10n.pantrySuppliesViewTable,
      noDescription: l10n.pantrySuppliesCategoryNoDescription,
      editAction: l10n.pantryCategoryEdit,
      deleteAction: l10n.pantryCategoryDeleteTitle,
      filteredEmpty: l10n.pantrySuppliesCategoriesFilteredEmpty,
      filteredEmptyBody: l10n.pantrySuppliesCategoriesFilteredEmptyBody,
      noResults: l10n.pantryCategoriesNoResults,
      nameRequired: l10n.pantrySuppliesCategoryNameRequired,
      nameTaken: l10n.pantrySuppliesCategoryNameTaken,
      saveError: l10n.pantrySuppliesCategorySaveError,
      createSuccess: l10n.pantrySuppliesCategoryCreateSuccess,
      updateSuccess: l10n.pantrySuppliesCategoryUpdateSuccess,
      deleteTitle: l10n.pantryCategoryDeleteTitle,
      deleteKeep: l10n.cancel,
      deleteSuccess: l10n.pantryCategoryDeleteSuccess,
      deleteError: l10n.pantrySuppliesCategoryDeleteError,
    );
  }
}
