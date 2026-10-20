import 'package:flutter/widgets.dart';

import '../../../features/_shared/module_definitions.dart';

/// Builds one category row in the list view. The row's tap opens the edit
/// form, like its edit action.
typedef PantryCategoryRowBuilder<C> =
    Widget Function(
      BuildContext context,
      C category,
      VoidCallback onEdit,
      VoidCallback onDelete,
    );

/// Static, per-module setup of [PantryCategoriesView]: how to read a
/// category, how a list row looks and which keys the views use.
///
/// Food and supplies keep their own category models; core only sees them
/// through these accessors.
class PantryCategoriesConfig<C> {
  const PantryCategoriesConfig({
    required this.idOf,
    required this.nameOf,
    required this.descriptionOf,
    required this.rowBuilder,
    required this.storageKeyPrefix,
    required this.filteredEmptyKey,
    this.horizontalInset = 0,
    this.module,
  });

  final String Function(C category) idOf;
  final String Function(C category) nameOf;
  final String Function(C category) descriptionOf;
  final PantryCategoryRowBuilder<C> rowBuilder;

  /// Prefix of the list/grid/table `PageStorageKey`s, e.g. `food-category`.
  final String storageKeyPrefix;

  /// Key of the "nothing matches the search/filter" state; tests find it.
  final Key filteredEmptyKey;

  /// Side padding of the toolbar, grid and table. Food rows are cards with
  /// their own side margin, so food insets the rest to line up with them;
  /// supplies rows run edge to edge.
  final double horizontalInset;

  /// Module whose icon heads the screen title; none shows a plain title.
  final HoomiModule? module;
}

/// The module's own wording for every label on the categories screen.
class PantryCategoriesStrings {
  const PantryCategoriesStrings({
    required this.title,
    required this.loading,
    required this.loadError,
    required this.empty,
    required this.emptyBody,
    required this.addLabel,
    required this.addTooltip,
    required this.searchHint,
    required this.clearSearch,
    required this.count,
    required this.clearFilters,
    required this.filtersTooltip,
    required this.filterAll,
    required this.filterWithDescription,
    required this.filterWithoutDescription,
    required this.sortAscending,
    required this.sortDescending,
    required this.refresh,
    required this.viewTooltip,
    required this.viewList,
    required this.viewGrid,
    required this.viewTable,
    required this.noDescription,
    required this.editAction,
    required this.deleteAction,
    required this.filteredEmpty,
    required this.filteredEmptyBody,
    required this.noResults,
    required this.nameRequired,
    required this.nameTaken,
    required this.saveError,
    required this.createSuccess,
    required this.updateSuccess,
    required this.deleteTitle,
    required this.deleteKeep,
    required this.deleteSuccess,
    required this.deleteError,
  });

  final String title;
  final String loading;
  final String loadError;
  final String empty;
  final String emptyBody;

  /// Add button label (toolbar, empty state) and the create form's title.
  final String addLabel;

  /// Tooltip of the phone-width add FAB.
  final String addTooltip;

  final String searchHint;
  final String clearSearch;
  final String Function(int count) count;
  final String clearFilters;
  final String filtersTooltip;
  final String filterAll;
  final String filterWithDescription;
  final String filterWithoutDescription;
  final String sortAscending;
  final String sortDescending;
  final String refresh;
  final String viewTooltip;
  final String viewList;
  final String viewGrid;
  final String viewTable;

  final String noDescription;

  /// Edit action label/tooltip and the edit form's title.
  final String editAction;
  final String deleteAction;
  final String filteredEmpty;
  final String filteredEmptyBody;
  final String Function(String query) noResults;

  final String nameRequired;
  final String nameTaken;

  /// Shown in the form when a save throws unexpectedly.
  final String saveError;
  final String createSuccess;
  final String updateSuccess;

  final String deleteTitle;
  final String deleteKeep;
  final String deleteSuccess;
  final String deleteError;
}

/// What the screen shows, mapped from the module's controller state.
class PantryCategoriesData<C> {
  const PantryCategoriesData({
    required this.categories,
    required this.visibleCategories,
    required this.searchQuery,
    required this.isLoading,
    required this.isFailure,
    required this.sortAscending,
  });

  /// Every loaded category; empty means the empty state.
  final List<C> categories;

  /// [categories] after the controller's search and name sort.
  final List<C> visibleCategories;
  final String searchQuery;
  final bool isLoading;
  final bool isFailure;
  final bool sortAscending;
}

/// The module controller's operations, wrapped for the shared screen.
class PantryCategoriesActions<C> {
  const PantryCategoriesActions({
    required this.load,
    required this.setSearch,
    required this.toggleSort,
    required this.isNameTaken,
    required this.create,
    required this.update,
    required this.delete,
    required this.deleteDescription,
  });

  final Future<void> Function() load;
  final ValueChanged<String> setSearch;
  final VoidCallback toggleSort;

  /// Rejects a name already in the loaded list before any request; a
  /// duplicate the list didn't know about comes back from [create]/[update].
  final bool Function(String name, {String? exceptId}) isNameTaken;

  /// Null on success, otherwise the message shown inside the form.
  final Future<String?> Function(String name, String description) create;

  /// Null on success, otherwise the message shown inside the form.
  final Future<String?> Function(C category, String name, String description)
  update;

  /// True when the category was deleted.
  final Future<bool> Function(C category) delete;

  /// Body of the delete confirmation for [category].
  final String Function(C category) deleteDescription;
}
