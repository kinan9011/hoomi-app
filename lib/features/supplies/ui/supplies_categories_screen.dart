import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../data/supplies_categories_controller.dart';
import '../models/supplies_models.dart';
import '../../../core/widgets/one_ui.dart';
import 'widgets/supply_category_row.dart';

enum _CategoryViewMode { list, grid, table }

enum _CategoryDescriptionFilter { all, withDescription, withoutDescription }

class SuppliesCategoriesScreen extends ConsumerStatefulWidget {
  const SuppliesCategoriesScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  ConsumerState<SuppliesCategoriesScreen> createState() =>
      _SuppliesCategoriesScreenState();
}

class _SuppliesCategoriesScreenState
    extends ConsumerState<SuppliesCategoriesScreen> {
  static const double _desktopBreakpoint = 900;
  static const double _wideLayoutBreakpoint = 1180;
  static const double _contentMaxWidth = 1440;

  late final TextEditingController _searchController;
  _CategoryDescriptionFilter _descriptionFilter =
      _CategoryDescriptionFilter.all;
  _CategoryViewMode _viewMode = _CategoryViewMode.list;
  bool _didSetInitialViewMode = false;

  @override
  void initState() {
    super.initState();
    final state = ref.read(suppliesCategoriesControllerProvider);
    _searchController = TextEditingController(text: state.searchQuery);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didSetInitialViewMode) return;

    final width = MediaQuery.sizeOf(context).width;
    _viewMode = width >= _wideLayoutBreakpoint
        ? _CategoryViewMode.table
        : width >= _desktopBreakpoint
        ? _CategoryViewMode.grid
        : _CategoryViewMode.list;
    _didSetInitialViewMode = true;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(suppliesCategoriesControllerProvider);
    final controller = ref.read(suppliesCategoriesControllerProvider.notifier);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final showDesktopAddButton = screenWidth >= _desktopBreakpoint;
    final visibleCategories = _applyDescriptionFilter(
      state.visibleCategories,
      _descriptionFilter,
    );

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(l10n) : null,
      floatingActionButton: showDesktopAddButton
          ? null
          : FloatingActionButton(
              tooltip: l10n.addSupplyCategoryTooltip,
              onPressed: () => _showCreateForm(context, l10n),
              child: const Icon(Icons.add),
            ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(
          maxWidth: _contentMaxWidth,
          child: _buildBody(
            context: context,
            l10n: l10n,
            state: state,
            onLoad: controller.load,
            onSetSearch: controller.setSearch,
            onToggleNameSort: controller.toggleNameSort,
            visibleCategories: visibleCategories,
            showDesktopAddButton: showDesktopAddButton,
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(AppLocalizations l10n) {
    return AppBar(
      leading: const BackButton(),
      title: Text(l10n.pantryCategoriesTitle),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required AppLocalizations l10n,
    required SuppliesCategoriesState state,
    required Future<void> Function() onLoad,
    required ValueChanged<String> onSetSearch,
    required VoidCallback onToggleNameSort,
    required List<SupplyCategoryOut> visibleCategories,
    required bool showDesktopAddButton,
  }) {
    if (state.status == SuppliesCategoriesStatus.loading &&
        state.categories.isEmpty) {
      return LoadingView(
        message: l10n.pantryCategoriesLoading,
        semanticsLabel: l10n.pantryCategoriesLoading,
      );
    }

    if (state.status == SuppliesCategoriesStatus.failure &&
        state.categories.isEmpty) {
      return ErrorView(
        message: l10n.pantryCategoriesError,
        retryLabel: l10n.retry,
        onRetry: onLoad,
      );
    }

    if (state.categories.isEmpty) {
      return EmptyStateView(
        icon: Icons.category_outlined,
        title: l10n.pantryCategoriesEmpty,
        subtitle: l10n.pantryCategoriesEmptyBody,
        action: FilledButton.icon(
          onPressed: () => _showCreateForm(context, l10n),
          icon: const Icon(Icons.add),
          label: Text(l10n.addSupplyCategory),
        ),
      );
    }

    return Column(
      children: [
        if (state.status == SuppliesCategoriesStatus.loading)
          const LinearProgressIndicator(minHeight: 2),
        if (state.status == SuppliesCategoriesStatus.failure)
          HoomiInlineErrorBanner(
            message: l10n.pantryCategoriesError,
            retryLabel: l10n.retry,
            onRetry: onLoad,
          ),
        _CategoriesToolbar(
          state: state,
          searchController: _searchController,
          resultCount: visibleCategories.length,
          descriptionFilter: _descriptionFilter,
          viewMode: _viewMode,
          showAddButton: showDesktopAddButton,
          onSearchChanged: onSetSearch,
          onClearSearch: _clearSearch,
          onDescriptionFilterChanged: (filter) {
            setState(() => _descriptionFilter = filter);
          },
          onViewModeChanged: (mode) {
            setState(() => _viewMode = mode);
          },
          onToggleSort: onToggleNameSort,
          onRefresh: onLoad,
          onAdd: () => _showCreateForm(context, l10n),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: HoomiOneUi.motionDuration(
              context,
              const Duration(milliseconds: 220),
            ),
            reverseDuration: HoomiOneUi.motionDuration(
              context,
              const Duration(milliseconds: 160),
            ),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) {
              final offset = Tween<Offset>(
                begin: const Offset(0, 0.025),
                end: Offset.zero,
              ).animate(animation);
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(position: offset, child: child),
              );
            },
            child: visibleCategories.isEmpty
                ? _FilteredEmptyState(
                    key: const ValueKey('supply-category-filtered-empty'),
                    query: state.searchQuery,
                    hasDescriptionFilter:
                        _descriptionFilter != _CategoryDescriptionFilter.all,
                    onClear: _clearSearchAndFilters,
                  )
                : _CategoryResults(
                    key: ValueKey(
                      '${_viewMode.name}-${visibleCategories.length}',
                    ),
                    categories: visibleCategories,
                    viewMode: _viewMode,
                    nameSort: state.nameSort,
                    onRefresh: onLoad,
                    onEdit: (category) =>
                        _showEditForm(context, l10n, category),
                    onDelete: (category) =>
                        _showDeleteSheet(context, l10n, category),
                    onToggleSort: onToggleNameSort,
                  ),
          ),
        ),
      ],
    );
  }

  List<SupplyCategoryOut> _applyDescriptionFilter(
    List<SupplyCategoryOut> categories,
    _CategoryDescriptionFilter filter,
  ) {
    return switch (filter) {
      _CategoryDescriptionFilter.all => categories,
      _CategoryDescriptionFilter.withDescription =>
        categories
            .where((category) => category.description.trim().isNotEmpty)
            .toList(growable: false),
      _CategoryDescriptionFilter.withoutDescription =>
        categories
            .where((category) => category.description.trim().isEmpty)
            .toList(growable: false),
    };
  }

  void _clearSearch() {
    _searchController.clear();
    ref.read(suppliesCategoriesControllerProvider.notifier).setSearch('');
  }

  void _clearSearchAndFilters() {
    _clearSearch();
    setState(() => _descriptionFilter = _CategoryDescriptionFilter.all);
  }

  Future<void> _showCreateForm(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final saved = await _showCategoryForm(
      context: context,
      title: l10n.addSupplyCategory,
      isNameTaken: (name) => ref
          .read(suppliesCategoriesControllerProvider.notifier)
          .isNameTaken(name),
      onSubmit: (name, description) async {
        await ref
            .read(suppliesCategoriesControllerProvider.notifier)
            .createCategory(
              SupplyCategoryCreate(name: name, description: description),
            );
        return _savedOrThrowConflict();
      },
    );

    if (saved == true && context.mounted) {
      _showSnackBar(context, l10n.pantrySuppliesCategoryCreateSuccess);
    }
  }

  Future<void> _showEditForm(
    BuildContext context,
    AppLocalizations l10n,
    SupplyCategoryOut category,
  ) async {
    final saved = await _showCategoryForm(
      context: context,
      title: l10n.pantryCategoryEdit,
      initialName: category.name,
      initialDescription: category.description,
      isNameTaken: (name) => ref
          .read(suppliesCategoriesControllerProvider.notifier)
          .isNameTaken(name, exceptId: category.id),
      onSubmit: (name, description) async {
        await ref
            .read(suppliesCategoriesControllerProvider.notifier)
            .updateCategory(
              category.id,
              SupplyCategoryUpdate(name: name, description: description),
            );
        return _savedOrThrowConflict();
      },
    );

    if (saved == true && context.mounted) {
      _showSnackBar(context, l10n.pantrySuppliesCategoryUpdateSuccess);
    }
  }

  /// The last write's outcome; a 409 (name taken on another device) is
  /// rethrown so the form can say so.
  bool _savedOrThrowConflict() {
    final state = ref.read(suppliesCategoriesControllerProvider);
    if (state.mutationStatus != SuppliesCategoryMutationStatus.failure) {
      return true;
    }
    final error = state.mutationError;
    if (error is ConflictException) throw error;
    return false;
  }

  Future<bool?> _showCategoryForm({
    required BuildContext context,
    required String title,
    required Future<bool> Function(String name, String description) onSubmit,
    required bool Function(String name) isNameTaken,
    String initialName = '',
    String initialDescription = '',
  }) {
    final isWide = MediaQuery.sizeOf(context).width >= _desktopBreakpoint;
    final form = _CategoryForm(
      title: title,
      isNameTaken: isNameTaken,
      initialName: initialName,
      initialDescription: initialDescription,
      isDialog: isWide,
      onSubmit: onSubmit,
    );

    if (isWide) {
      return showDialog<bool>(
        context: context,
        builder: (_) => Dialog(
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: form,
          ),
        ),
      );
    }

    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => form,
    );
  }

  Future<void> _showDeleteSheet(
    BuildContext context,
    AppLocalizations l10n,
    SupplyCategoryOut category,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiOneUi.focusBlockRadius),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.category_outlined,
        title: l10n.pantryCategoryDeleteTitle,
        description: l10n.pantryCategoryDeleteDescription(category.name),
        destructiveLabel: l10n.delete,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          await ref
              .read(suppliesCategoriesControllerProvider.notifier)
              .deleteCategory(category.id);
          final state = ref.read(suppliesCategoriesControllerProvider);
          if (!context.mounted) return;
          _showSnackBar(
            context,
            state.mutationStatus == SuppliesCategoryMutationStatus.failure
                ? l10n.pantrySuppliesCategoryDeleteError
                : l10n.pantryCategoryDeleteSuccess,
          );
        },
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _CategoriesToolbar extends StatelessWidget {
  const _CategoriesToolbar({
    required this.state,
    required this.searchController,
    required this.resultCount,
    required this.descriptionFilter,
    required this.viewMode,
    required this.showAddButton,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onDescriptionFilterChanged,
    required this.onViewModeChanged,
    required this.onToggleSort,
    required this.onRefresh,
    required this.onAdd,
  });

  final SuppliesCategoriesState state;
  final TextEditingController searchController;
  final int resultCount;
  final _CategoryDescriptionFilter descriptionFilter;
  final _CategoryViewMode viewMode;
  final bool showAddButton;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<_CategoryDescriptionFilter> onDescriptionFilterChanged;
  final ValueChanged<_CategoryViewMode> onViewModeChanged;
  final VoidCallback onToggleSort;
  final VoidCallback onRefresh;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 760;
        final showExpandedControls = constraints.maxWidth >= 1040;

        return Padding(
          padding: const EdgeInsets.fromLTRB(
            0,
            HoomiOneUi.sectionSpacing,
            0,
            8,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flex(
                direction: isCompact ? Axis.vertical : Axis.horizontal,
                crossAxisAlignment: isCompact
                    ? CrossAxisAlignment.stretch
                    : CrossAxisAlignment.center,
                children: [
                  if (isCompact)
                    _SearchField(
                      controller: searchController,
                      onChanged: onSearchChanged,
                      onClear: onClearSearch,
                    )
                  else
                    Expanded(
                      child: _SearchField(
                        controller: searchController,
                        onChanged: onSearchChanged,
                        onClear: onClearSearch,
                      ),
                    ),
                  SizedBox(
                    width: isCompact ? 0 : HoomiSpacing.md,
                    height: isCompact ? HoomiSpacing.sm : 0,
                  ),
                  if (isCompact)
                    _CompactToolbarActions(
                      state: state,
                      descriptionFilter: descriptionFilter,
                      viewMode: viewMode,
                      onDescriptionFilterChanged: onDescriptionFilterChanged,
                      onViewModeChanged: onViewModeChanged,
                      onToggleSort: onToggleSort,
                      onRefresh: onRefresh,
                    )
                  else ...[
                    _DescriptionFilterMenu(
                      value: descriptionFilter,
                      onChanged: onDescriptionFilterChanged,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    IconButton(
                      tooltip: state.nameSort == SuppliesCategoryNameSort.asc
                          ? l10n.pantrySuppliesCategoriesSortDescending
                          : l10n.pantrySuppliesCategoriesSortAscending,
                      onPressed: onToggleSort,
                      icon: Icon(
                        state.nameSort == SuppliesCategoryNameSort.asc
                            ? Icons.sort_by_alpha_outlined
                            : Icons.sort_by_alpha,
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.pantrySuppliesCategoriesRefresh,
                      onPressed:
                          state.status == SuppliesCategoriesStatus.loading
                          ? null
                          : onRefresh,
                      icon: const Icon(Icons.refresh_outlined),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    if (showExpandedControls)
                      _ViewSegmentedButton(
                        value: viewMode,
                        onChanged: onViewModeChanged,
                      )
                    else
                      _ViewModeMenu(
                        value: viewMode,
                        onChanged: onViewModeChanged,
                      ),
                    if (showAddButton) ...[
                      const SizedBox(width: HoomiSpacing.md),
                      FilledButton.icon(
                        onPressed: onAdd,
                        icon: const Icon(Icons.add),
                        label: Text(l10n.addSupplyCategory),
                      ),
                    ],
                  ],
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.pantrySuppliesCategoriesCount(resultCount),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.inkSoft,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (descriptionFilter != _CategoryDescriptionFilter.all)
                    if (isCompact)
                      IconButton(
                        tooltip: l10n.pantrySuppliesClearFilters,
                        onPressed: () => onDescriptionFilterChanged(
                          _CategoryDescriptionFilter.all,
                        ),
                        icon: const Icon(Icons.filter_alt_off_outlined),
                      )
                    else
                      FilledButton.tonalIcon(
                        onPressed: () => onDescriptionFilterChanged(
                          _CategoryDescriptionFilter.all,
                        ),
                        icon: const Icon(
                          Icons.filter_alt_off_outlined,
                          size: 18,
                        ),
                        label: Text(l10n.pantrySuppliesClearFilters),
                      ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        return TextField(
          controller: controller,
          textInputAction: TextInputAction.search,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: l10n.pantryCategoriesSearchHint,
            hintStyle: TextStyle(color: colors.inkMuted),
            prefixIcon: const Icon(Icons.search_outlined),
            suffixIcon: value.text.isEmpty
                ? null
                : IconButton(
                    tooltip: l10n.pantryCategoriesClearSearch,
                    onPressed: onClear,
                    icon: const Icon(Icons.close),
                  ),
            filled: true,
            fillColor: colors.surfaceAlt,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
              borderSide: BorderSide(color: colors.hairlineSoft),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
              borderSide: BorderSide(color: colors.hairlineSoft),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
              borderSide: BorderSide(color: colors.accent, width: 1.5),
            ),
          ),
        );
      },
    );
  }
}

class _CompactToolbarActions extends StatelessWidget {
  const _CompactToolbarActions({
    required this.state,
    required this.descriptionFilter,
    required this.viewMode,
    required this.onDescriptionFilterChanged,
    required this.onViewModeChanged,
    required this.onToggleSort,
    required this.onRefresh,
  });

  final SuppliesCategoriesState state;
  final _CategoryDescriptionFilter descriptionFilter;
  final _CategoryViewMode viewMode;
  final ValueChanged<_CategoryDescriptionFilter> onDescriptionFilterChanged;
  final ValueChanged<_CategoryViewMode> onViewModeChanged;
  final VoidCallback onToggleSort;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _DescriptionFilterMenu(
            value: descriptionFilter,
            onChanged: onDescriptionFilterChanged,
            compact: true,
          ),
          const SizedBox(width: HoomiSpacing.xs),
          IconButton.outlined(
            tooltip: state.nameSort == SuppliesCategoryNameSort.asc
                ? l10n.pantrySuppliesCategoriesSortDescending
                : l10n.pantrySuppliesCategoriesSortAscending,
            onPressed: onToggleSort,
            icon: Icon(
              state.nameSort == SuppliesCategoryNameSort.asc
                  ? Icons.arrow_downward
                  : Icons.arrow_upward,
            ),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          _ViewModeMenu(value: viewMode, onChanged: onViewModeChanged),
          const SizedBox(width: HoomiSpacing.xs),
          IconButton(
            tooltip: l10n.pantrySuppliesCategoriesRefresh,
            onPressed: state.status == SuppliesCategoriesStatus.loading
                ? null
                : onRefresh,
            icon: const Icon(Icons.refresh_outlined),
          ),
        ],
      ),
    );
  }
}

class _DescriptionFilterMenu extends StatelessWidget {
  const _DescriptionFilterMenu({
    required this.value,
    required this.onChanged,
    this.compact = false,
  });

  final _CategoryDescriptionFilter value;
  final ValueChanged<_CategoryDescriptionFilter> onChanged;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final isActive = value != _CategoryDescriptionFilter.all;

    return PopupMenuButton<_CategoryDescriptionFilter>(
      tooltip: l10n.pantrySuppliesCategoriesFiltersTooltip,
      initialValue: value,
      onSelected: onChanged,
      itemBuilder: (_) => [
        for (final filter in _CategoryDescriptionFilter.values)
          PopupMenuItem(
            value: filter,
            child: Row(
              children: [
                Icon(
                  filter == value
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  size: 20,
                  color: filter == value ? colorScheme.primary : null,
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Text(_descriptionFilterLabel(l10n, filter)),
              ],
            ),
          ),
      ],
      child: Semantics(
        button: true,
        label: l10n.pantrySuppliesCategoriesFiltersTooltip,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
          decoration: BoxDecoration(
            color: isActive ? colorScheme.secondaryContainer : null,
            border: Border.all(
              color: isActive
                  ? colorScheme.secondary
                  : colorScheme.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          ),
          child: compact
              ? Icon(
                  isActive ? Icons.filter_alt : Icons.filter_alt_outlined,
                  size: 20,
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isActive ? Icons.filter_alt : Icons.filter_alt_outlined,
                      size: 20,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(_descriptionFilterLabel(l10n, value)),
                    const SizedBox(width: HoomiSpacing.xs),
                    const Icon(Icons.arrow_drop_down, size: 20),
                  ],
                ),
        ),
      ),
    );
  }
}

class _ViewModeMenu extends StatelessWidget {
  const _ViewModeMenu({required this.value, required this.onChanged});

  final _CategoryViewMode value;
  final ValueChanged<_CategoryViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopupMenuButton<_CategoryViewMode>(
      tooltip: l10n.pantrySuppliesCategoriesViewTooltip,
      initialValue: value,
      onSelected: onChanged,
      icon: Icon(_viewModeIcon(value)),
      itemBuilder: (_) => [
        for (final mode in _CategoryViewMode.values)
          PopupMenuItem(
            value: mode,
            child: Row(
              children: [
                Icon(_viewModeIcon(mode), size: 20),
                const SizedBox(width: HoomiSpacing.sm),
                Text(_viewModeLabel(l10n, mode)),
              ],
            ),
          ),
      ],
    );
  }
}

class _ViewSegmentedButton extends StatelessWidget {
  const _ViewSegmentedButton({required this.value, required this.onChanged});

  final _CategoryViewMode value;
  final ValueChanged<_CategoryViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.pantrySuppliesCategoriesViewTooltip,
      child: SegmentedButton<_CategoryViewMode>(
        showSelectedIcon: false,
        selected: {value},
        onSelectionChanged: (selection) => onChanged(selection.first),
        segments: [
          for (final mode in _CategoryViewMode.values)
            ButtonSegment(
              value: mode,
              icon: Icon(_viewModeIcon(mode), size: 18),
              label: Text(_viewModeLabel(l10n, mode)),
            ),
        ],
      ),
    );
  }
}

class _CategoryResults extends StatelessWidget {
  const _CategoryResults({
    super.key,
    required this.categories,
    required this.viewMode,
    required this.nameSort,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleSort,
  });

  final List<SupplyCategoryOut> categories;
  final _CategoryViewMode viewMode;
  final SuppliesCategoryNameSort nameSort;
  final Future<void> Function() onRefresh;
  final ValueChanged<SupplyCategoryOut> onEdit;
  final ValueChanged<SupplyCategoryOut> onDelete;
  final VoidCallback onToggleSort;

  @override
  Widget build(BuildContext context) {
    return switch (viewMode) {
      _CategoryViewMode.list => _CategoryListView(
        categories: categories,
        onRefresh: onRefresh,
        onEdit: onEdit,
        onDelete: onDelete,
      ),
      _CategoryViewMode.grid => _CategoryGridView(
        categories: categories,
        onRefresh: onRefresh,
        onEdit: onEdit,
        onDelete: onDelete,
      ),
      _CategoryViewMode.table => _CategoryTableView(
        categories: categories,
        nameSort: nameSort,
        onRefresh: onRefresh,
        onEdit: onEdit,
        onDelete: onDelete,
        onToggleSort: onToggleSort,
      ),
    };
  }
}

class _CategoryListView extends StatelessWidget {
  const _CategoryListView({
    required this.categories,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
  });

  final List<SupplyCategoryOut> categories;
  final Future<void> Function() onRefresh;
  final ValueChanged<SupplyCategoryOut> onEdit;
  final ValueChanged<SupplyCategoryOut> onDelete;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        key: const PageStorageKey('supply-category-list'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(0, 4, 0, HoomiOneUi.sectionSpacing),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return RepaintBoundary(
            child: SupplyCategoryRow(
              category: category,
              onTap: () => onEdit(category),
              onEdit: () => onEdit(category),
              onDelete: () => onDelete(category),
            ),
          );
        },
      ),
    );
  }
}

class _CategoryGridView extends StatelessWidget {
  const _CategoryGridView({
    required this.categories,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
  });

  final List<SupplyCategoryOut> categories;
  final Future<void> Function() onRefresh;
  final ValueChanged<SupplyCategoryOut> onEdit;
  final ValueChanged<SupplyCategoryOut> onDelete;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: GridView.builder(
        key: const PageStorageKey('supply-category-grid'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(0, 4, 0, HoomiOneUi.sectionSpacing),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 360,
          mainAxisExtent: 184,
          mainAxisSpacing: HoomiSpacing.md,
          crossAxisSpacing: HoomiSpacing.md,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return RepaintBoundary(
            child: _CategoryGridCard(
              category: category,
              onTap: () => onEdit(category),
              onEdit: () => onEdit(category),
              onDelete: () => onDelete(category),
            ),
          );
        },
      ),
    );
  }
}

class _CategoryGridCard extends StatelessWidget {
  const _CategoryGridCard({
    required this.category,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final SupplyCategoryOut category;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;
    final hasDescription = category.description.trim().isNotEmpty;

    return Semantics(
      button: true,
      label: category.name,
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        color: colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                      ),
                      child: Icon(
                        Icons.category_outlined,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const Spacer(),
                    _CategoryActionsMenu(onEdit: onEdit, onDelete: onDelete),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  category.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: HoomiOneUi.mainList(
                    context,
                  )?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    hasDescription
                        ? category.description
                        : l10n.pantrySuppliesCategoryNoDescription,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: hasDescription ? colors.inkSoft : colors.inkMuted,
                      fontStyle: hasDescription
                          ? FontStyle.normal
                          : FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryTableView extends StatelessWidget {
  const _CategoryTableView({
    required this.categories,
    required this.nameSort,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleSort,
  });

  final List<SupplyCategoryOut> categories;
  final SuppliesCategoryNameSort nameSort;
  final Future<void> Function() onRefresh;
  final ValueChanged<SupplyCategoryOut> onEdit;
  final ValueChanged<SupplyCategoryOut> onDelete;
  final VoidCallback onToggleSort;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final minimumWidth = constraints.maxWidth > 760
            ? constraints.maxWidth - (HoomiSpacing.md * 2)
            : 760.0;

        return RefreshIndicator(
          onRefresh: onRefresh,
          child: SingleChildScrollView(
            key: const PageStorageKey('supply-category-table-vertical'),
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              0,
              4,
              0,
              HoomiOneUi.sectionSpacing,
            ),
            child: SingleChildScrollView(
              key: const PageStorageKey('supply-category-table-horizontal'),
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: minimumWidth),
                child: Card(
                  margin: EdgeInsets.zero,
                  elevation: 0,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.mediumGridRadius,
                    ),
                    side: BorderSide(color: colorScheme.outlineVariant),
                  ),
                  child: DataTable(
                    sortColumnIndex: 0,
                    sortAscending: nameSort == SuppliesCategoryNameSort.asc,
                    showCheckboxColumn: false,
                    headingRowColor: WidgetStateProperty.all(colors.surfaceAlt),
                    columns: [
                      DataColumn(
                        label: Text(
                          l10n.name,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onSort: (_, _) => onToggleSort(),
                      ),
                      DataColumn(
                        label: Text(
                          l10n.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      DataColumn(
                        label: Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: Text(
                            l10n.actions,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                    rows: [
                      for (final category in categories)
                        DataRow(
                          onSelectChanged: (_) => onEdit(category),
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 220,
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.category_outlined,
                                      size: 20,
                                      color: colorScheme.primary,
                                    ),
                                    const SizedBox(width: HoomiSpacing.sm),
                                    Expanded(
                                      child: Text(
                                        category.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 420,
                                child: Text(
                                  category.description.trim().isEmpty
                                      ? l10n.pantrySuppliesCategoryNoDescription
                                      : category.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: category.description.trim().isEmpty
                                        ? colors.inkMuted
                                        : colors.inkSoft,
                                  ),
                                ),
                              ),
                            ),
                            DataCell(
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    tooltip: l10n.pantryCategoryEdit,
                                    onPressed: () => onEdit(category),
                                    icon: const Icon(Icons.edit_outlined),
                                  ),
                                  IconButton(
                                    tooltip: l10n.pantryCategoryDeleteTitle,
                                    onPressed: () => onDelete(category),
                                    color: colors.danger,
                                    icon: const Icon(Icons.delete_outline),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CategoryActionsMenu extends StatelessWidget {
  const _CategoryActionsMenu({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return PopupMenuButton<_CategoryAction>(
      tooltip: l10n.actions,
      onSelected: (action) {
        switch (action) {
          case _CategoryAction.edit:
            onEdit();
            break;
          case _CategoryAction.delete:
            onDelete();
            break;
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _CategoryAction.edit,
          child: Row(
            children: [
              const Icon(Icons.edit_outlined, size: 20),
              const SizedBox(width: HoomiSpacing.sm),
              Text(l10n.pantryCategoryEdit),
            ],
          ),
        ),
        PopupMenuItem(
          value: _CategoryAction.delete,
          child: Row(
            children: [
              Icon(Icons.delete_outline, size: 20, color: colors.danger),
              const SizedBox(width: HoomiSpacing.sm),
              Text(
                l10n.pantryCategoryDeleteTitle,
                style: TextStyle(color: colors.danger),
              ),
            ],
          ),
        ),
      ],
      icon: const Icon(Icons.more_horiz),
    );
  }
}

enum _CategoryAction { edit, delete }

class _FilteredEmptyState extends StatelessWidget {
  const _FilteredEmptyState({
    super.key,
    required this.query,
    required this.hasDescriptionFilter,
    required this.onClear,
  });

  final String query;
  final bool hasDescriptionFilter;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasQuery = query.trim().isNotEmpty;

    return EmptyStateView(
      icon: hasDescriptionFilter
          ? Icons.filter_alt_off_outlined
          : Icons.search_off_outlined,
      title: hasDescriptionFilter || !hasQuery
          ? l10n.pantrySuppliesCategoriesFilteredEmpty
          : l10n.pantryCategoriesNoResults(query),
      subtitle: hasDescriptionFilter || !hasQuery
          ? l10n.pantrySuppliesCategoriesFilteredEmptyBody
          : null,
      action: hasQuery || hasDescriptionFilter
          ? FilledButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.filter_alt_off_outlined),
              label: Text(l10n.pantrySuppliesClearFilters),
            )
          : null,
    );
  }
}

class _CategoryForm extends StatefulWidget {
  const _CategoryForm({
    required this.title,
    required this.onSubmit,
    required this.isNameTaken,
    required this.isDialog,
    this.initialName = '',
    this.initialDescription = '',
  });

  final String title;
  final String initialName;
  final String initialDescription;
  final bool isDialog;
  final Future<bool> Function(String name, String description) onSubmit;

  /// Rejects a name already in the loaded list up front; a duplicate the
  /// list didn't know about comes back as a 409.
  final bool Function(String name) isNameTaken;

  @override
  State<_CategoryForm> createState() => _CategoryFormState();
}

class _CategoryFormState extends State<_CategoryForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  bool _isSubmitting = false;
  String? _submitError;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _descriptionController = TextEditingController(
      text: widget.initialDescription,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _isSubmitting = true;
      _submitError = null;
    });

    var saved = false;
    var nameTaken = false;
    try {
      saved = await widget.onSubmit(
        _nameController.text.trim(),
        _descriptionController.text.trim(),
      );
    } catch (error) {
      nameTaken = error is ConflictException;
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (saved) {
      Navigator.of(context).pop(true);
      return;
    }

    // Shown in the form: a snackbar would sit under the modal sheet.
    final l10n = AppLocalizations.of(context)!;
    setState(
      () => _submitError = nameTaken
          ? l10n.pantrySuppliesCategoryNameTaken
          : l10n.pantrySuppliesCategorySaveError,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return AnimatedPadding(
      duration: HoomiOneUi.motionDuration(
        context,
        const Duration(milliseconds: 180),
      ),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          HoomiOneUi.minimumSideMargin,
          8,
          HoomiOneUi.minimumSideMargin,
          HoomiOneUi.sectionSpacing,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  if (widget.isDialog)
                    IconButton(
                      tooltip: l10n.cancel,
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(false),
                      icon: const Icon(Icons.close),
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.lg),
              TextFormField(
                controller: _nameController,
                enabled: !_isSubmitting,
                autofocus: widget.initialName.isEmpty,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.name,
                  prefixIcon: const Icon(Icons.category_outlined),
                ),
                validator: (value) {
                  final name = value?.trim() ?? '';
                  if (name.isEmpty) {
                    return l10n.pantrySuppliesCategoryNameRequired;
                  }
                  if (widget.isNameTaken(name)) {
                    return l10n.pantrySuppliesCategoryNameTaken;
                  }
                  return null;
                },
                onFieldSubmitted: (_) => FocusScope.of(context).nextFocus(),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _descriptionController,
                enabled: !_isSubmitting,
                minLines: 2,
                maxLines: 4,
                textInputAction: TextInputAction.newline,
                decoration: InputDecoration(
                  labelText: l10n.description,
                  alignLabelWithHint: true,
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 52),
                    child: Icon(Icons.notes_outlined),
                  ),
                ),
              ),
              if (_submitError != null) ...[
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  _submitError!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ],
              const SizedBox(height: HoomiSpacing.lg),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stackButtons =
                      constraints.maxWidth < 380 ||
                      HoomiOneUi.isLargeText(context);
                  final cancelButton = FilledButton.tonal(
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(false),
                    child: Text(l10n.cancel),
                  );
                  final saveButton = FilledButton.icon(
                    onPressed: _isSubmitting ? null : _submit,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check),
                    label: Text(l10n.save),
                  );

                  if (stackButtons) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        saveButton,
                        const SizedBox(height: HoomiSpacing.sm),
                        cancelButton,
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: cancelButton),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(child: saveButton),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _descriptionFilterLabel(
  AppLocalizations l10n,
  _CategoryDescriptionFilter filter,
) {
  return switch (filter) {
    _CategoryDescriptionFilter.all => l10n.pantrySuppliesCategoriesFilterAll,
    _CategoryDescriptionFilter.withDescription =>
      l10n.pantrySuppliesCategoriesFilterWithDescription,
    _CategoryDescriptionFilter.withoutDescription =>
      l10n.pantrySuppliesCategoriesFilterWithoutDescription,
  };
}

String _viewModeLabel(AppLocalizations l10n, _CategoryViewMode mode) {
  return switch (mode) {
    _CategoryViewMode.list => l10n.pantrySuppliesViewList,
    _CategoryViewMode.grid => l10n.pantrySuppliesViewGrid,
    _CategoryViewMode.table => l10n.pantrySuppliesViewTable,
  };
}

IconData _viewModeIcon(_CategoryViewMode mode) {
  return switch (mode) {
    _CategoryViewMode.list => Icons.view_agenda_outlined,
    _CategoryViewMode.grid => Icons.grid_view_outlined,
    _CategoryViewMode.table => Icons.table_rows_outlined,
  };
}
