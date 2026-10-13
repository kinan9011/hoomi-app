import 'package:flutter/material.dart';

import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/core/widgets/one_ui.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import 'pantry_categories_config.dart';
import 'pantry_category_form.dart';

export 'pantry_categories_config.dart';

enum _CategoryViewMode { list, grid, table }

enum _CategoryDescriptionFilter { all, withDescription, withoutDescription }

/// The categories screen shared by food and supplies: search, description
/// filter, name sort, list/grid/table views and the create/edit/delete
/// flows. Each module wraps it and supplies its state, controller actions,
/// wording and list row ([PantryCategoriesConfig]).
class PantryCategoriesView<C> extends StatefulWidget {
  const PantryCategoriesView({
    super.key,
    required this.config,
    required this.strings,
    required this.data,
    required this.actions,
    this.showAppBar = true,
  });

  final PantryCategoriesConfig<C> config;
  final PantryCategoriesStrings strings;
  final PantryCategoriesData<C> data;
  final PantryCategoriesActions<C> actions;
  final bool showAppBar;

  @override
  State<PantryCategoriesView<C>> createState() =>
      _PantryCategoriesViewState<C>();
}

class _PantryCategoriesViewState<C> extends State<PantryCategoriesView<C>> {
  static const double _desktopBreakpoint = 900;
  static const double _wideLayoutBreakpoint = 1180;
  static const double _contentMaxWidth = 1440;

  late final TextEditingController _searchController;
  _CategoryDescriptionFilter _descriptionFilter =
      _CategoryDescriptionFilter.all;
  _CategoryViewMode _viewMode = _CategoryViewMode.list;
  bool _didSetInitialViewMode = false;

  PantryCategoriesConfig<C> get _config => widget.config;
  PantryCategoriesStrings get _strings => widget.strings;
  PantryCategoriesActions<C> get _actions => widget.actions;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.data.searchQuery);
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
    final screenWidth = MediaQuery.sizeOf(context).width;
    final showDesktopAddButton = screenWidth >= _desktopBreakpoint;

    final visibleCategories = _applyDescriptionFilter(
      widget.data.visibleCategories,
      _descriptionFilter,
    );

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              leading: const BackButton(),
              title: Text(
                _strings.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          : null,
      floatingActionButton: showDesktopAddButton
          ? null
          : FloatingActionButton(
              tooltip: _strings.addTooltip,
              onPressed: () => _showCreateForm(context),
              child: const Icon(Icons.add),
            ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(
          maxWidth: _contentMaxWidth,
          child: _buildBody(
            context: context,
            visibleCategories: visibleCategories,
            showDesktopAddButton: showDesktopAddButton,
          ),
        ),
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required List<C> visibleCategories,
    required bool showDesktopAddButton,
  }) {
    final data = widget.data;
    final l10n = AppLocalizations.of(context)!;

    if (data.isLoading && data.categories.isEmpty) {
      return LoadingView(
        message: _strings.loading,
        semanticsLabel: _strings.loading,
      );
    }

    if (data.isFailure && data.categories.isEmpty) {
      return ErrorView(
        message: _strings.loadError,
        retryLabel: l10n.retry,
        onRetry: _actions.load,
      );
    }

    if (data.categories.isEmpty) {
      return EmptyStateView(
        icon: Icons.category_outlined,
        title: _strings.empty,
        subtitle: _strings.emptyBody,
        action: FilledButton.icon(
          onPressed: () => _showCreateForm(context),
          icon: const Icon(Icons.add),
          label: Text(_strings.addLabel),
        ),
      );
    }

    return Column(
      children: [
        if (data.isLoading) const LinearProgressIndicator(minHeight: 2),
        if (data.isFailure)
          HoomiInlineErrorBanner(
            message: _strings.loadError,
            retryLabel: l10n.retry,
            onRetry: _actions.load,
          ),
        _CategoriesToolbar(
          strings: _strings,
          horizontalInset: _config.horizontalInset,
          isLoading: data.isLoading,
          sortAscending: data.sortAscending,
          searchController: _searchController,
          resultCount: visibleCategories.length,
          descriptionFilter: _descriptionFilter,
          viewMode: _viewMode,
          showAddButton: showDesktopAddButton,
          onSearchChanged: _actions.setSearch,
          onClearSearch: _clearSearch,
          onDescriptionFilterChanged: (filter) {
            setState(() => _descriptionFilter = filter);
          },
          onViewModeChanged: (mode) {
            setState(() => _viewMode = mode);
          },
          onToggleSort: _actions.toggleSort,
          onRefresh: _actions.load,
          onAdd: () => _showCreateForm(context),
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
                    key: _config.filteredEmptyKey,
                    strings: _strings,
                    query: data.searchQuery,
                    hasDescriptionFilter:
                        _descriptionFilter != _CategoryDescriptionFilter.all,
                    onClear: _clearSearchAndFilters,
                  )
                : _CategoryResults<C>(
                    key: ValueKey(
                      '${_viewMode.name}-${visibleCategories.length}',
                    ),
                    config: _config,
                    strings: _strings,
                    categories: visibleCategories,
                    viewMode: _viewMode,
                    sortAscending: data.sortAscending,
                    onRefresh: _actions.load,
                    onEdit: (category) => _showEditForm(context, category),
                    onDelete: (category) => _showDeleteSheet(context, category),
                    onToggleSort: _actions.toggleSort,
                  ),
          ),
        ),
      ],
    );
  }

  List<C> _applyDescriptionFilter(
    List<C> categories,
    _CategoryDescriptionFilter filter,
  ) {
    bool hasDescription(C category) =>
        _config.descriptionOf(category).trim().isNotEmpty;

    return switch (filter) {
      _CategoryDescriptionFilter.all => categories,
      _CategoryDescriptionFilter.withDescription =>
        categories.where(hasDescription).toList(growable: false),
      _CategoryDescriptionFilter.withoutDescription =>
        categories
            .where((category) => !hasDescription(category))
            .toList(growable: false),
    };
  }

  void _clearSearch() {
    _searchController.clear();
    _actions.setSearch('');
  }

  void _clearSearchAndFilters() {
    _clearSearch();
    setState(() => _descriptionFilter = _CategoryDescriptionFilter.all);
  }

  Future<void> _showCreateForm(BuildContext context) async {
    final saved = await _showCategoryForm(
      context: context,
      title: _strings.addLabel,
      onSubmit: _actions.create,
    );

    if (saved == true && context.mounted) {
      _showSnackBar(context, _strings.createSuccess);
    }
  }

  Future<void> _showEditForm(BuildContext context, C category) async {
    final saved = await _showCategoryForm(
      context: context,
      title: _strings.editAction,
      exceptId: _config.idOf(category),
      initialName: _config.nameOf(category),
      initialDescription: _config.descriptionOf(category),
      onSubmit: (name, description) =>
          _actions.update(category, name, description),
    );

    if (saved == true && context.mounted) {
      _showSnackBar(context, _strings.updateSuccess);
    }
  }

  Future<bool?> _showCategoryForm({
    required BuildContext context,
    required String title,
    required Future<String?> Function(String name, String description) onSubmit,
    String initialName = '',
    String initialDescription = '',
    String? exceptId,
  }) {
    final isWide = MediaQuery.sizeOf(context).width >= _desktopBreakpoint;
    final form = PantryCategoryForm(
      title: title,
      nameRequiredMessage: _strings.nameRequired,
      saveErrorMessage: _strings.saveError,
      // Caught here first; a server 409 maps to the same message.
      nameValidator: (name) => _actions.isNameTaken(name, exceptId: exceptId)
          ? _strings.nameTaken
          : null,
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

  Future<void> _showDeleteSheet(BuildContext context, C category) async {
    final l10n = AppLocalizations.of(context)!;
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
        title: _strings.deleteTitle,
        description: _actions.deleteDescription(category),
        destructiveLabel: l10n.delete,
        keepLabel: _strings.deleteKeep,
        onConfirm: () async {
          final deleted = await _actions.delete(category);
          if (!context.mounted) return;
          _showSnackBar(
            context,
            deleted ? _strings.deleteSuccess : _strings.deleteError,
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
    required this.strings,
    required this.horizontalInset,
    required this.isLoading,
    required this.sortAscending,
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

  final PantryCategoriesStrings strings;
  final double horizontalInset;
  final bool isLoading;
  final bool sortAscending;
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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Scaled: at 2x text the inline controls need twice the room.
        final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
        final isCompact = constraints.maxWidth < 760 * scale;
        final showExpandedControls = constraints.maxWidth >= 1040 * scale;

        return Padding(
          padding: EdgeInsets.fromLTRB(
            horizontalInset,
            HoomiOneUi.sectionSpacing,
            horizontalInset,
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
                      strings: strings,
                      controller: searchController,
                      onChanged: onSearchChanged,
                      onClear: onClearSearch,
                    )
                  else
                    Expanded(
                      child: _SearchField(
                        strings: strings,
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
                      strings: strings,
                      isLoading: isLoading,
                      sortAscending: sortAscending,
                      descriptionFilter: descriptionFilter,
                      viewMode: viewMode,
                      onDescriptionFilterChanged: onDescriptionFilterChanged,
                      onViewModeChanged: onViewModeChanged,
                      onToggleSort: onToggleSort,
                      onRefresh: onRefresh,
                    )
                  else ...[
                    _DescriptionFilterMenu(
                      strings: strings,
                      value: descriptionFilter,
                      onChanged: onDescriptionFilterChanged,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    IconButton(
                      tooltip: sortAscending
                          ? strings.sortDescending
                          : strings.sortAscending,
                      onPressed: onToggleSort,
                      icon: Icon(
                        sortAscending
                            ? Icons.sort_by_alpha_outlined
                            : Icons.sort_by_alpha,
                      ),
                    ),
                    IconButton(
                      tooltip: strings.refresh,
                      onPressed: isLoading ? null : onRefresh,
                      icon: const Icon(Icons.refresh_outlined),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    if (showExpandedControls)
                      _ViewSegmentedButton(
                        strings: strings,
                        value: viewMode,
                        onChanged: onViewModeChanged,
                      )
                    else
                      _ViewModeMenu(
                        strings: strings,
                        value: viewMode,
                        onChanged: onViewModeChanged,
                      ),
                    if (showAddButton) ...[
                      const SizedBox(width: HoomiSpacing.md),
                      FilledButton.icon(
                        onPressed: onAdd,
                        icon: const Icon(Icons.add),
                        label: Text(strings.addLabel),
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
                      strings.count(resultCount),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.inkSoft,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (descriptionFilter != _CategoryDescriptionFilter.all)
                    if (isCompact)
                      IconButton(
                        tooltip: strings.clearFilters,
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
                        label: Text(strings.clearFilters),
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
    required this.strings,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final PantryCategoriesStrings strings;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final radius = BorderRadius.circular(HoomiOneUi.mediumGridRadius);

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        return TextField(
          controller: controller,
          textInputAction: TextInputAction.search,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: strings.searchHint,
            hintStyle: TextStyle(color: colors.inkMuted),
            prefixIcon: const Icon(Icons.search_outlined),
            suffixIcon: value.text.isEmpty
                ? null
                : IconButton(
                    tooltip: strings.clearSearch,
                    onPressed: onClear,
                    icon: const Icon(Icons.close),
                  ),
            filled: true,
            fillColor: colors.surfaceAlt,
            border: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: colors.hairlineSoft),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: radius,
              borderSide: BorderSide(color: colors.hairlineSoft),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: radius,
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
    required this.strings,
    required this.isLoading,
    required this.sortAscending,
    required this.descriptionFilter,
    required this.viewMode,
    required this.onDescriptionFilterChanged,
    required this.onViewModeChanged,
    required this.onToggleSort,
    required this.onRefresh,
  });

  final PantryCategoriesStrings strings;
  final bool isLoading;
  final bool sortAscending;
  final _CategoryDescriptionFilter descriptionFilter;
  final _CategoryViewMode viewMode;
  final ValueChanged<_CategoryDescriptionFilter> onDescriptionFilterChanged;
  final ValueChanged<_CategoryViewMode> onViewModeChanged;
  final VoidCallback onToggleSort;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _DescriptionFilterMenu(
            strings: strings,
            value: descriptionFilter,
            onChanged: onDescriptionFilterChanged,
            compact: true,
          ),
          const SizedBox(width: HoomiSpacing.xs),
          IconButton.outlined(
            tooltip: sortAscending
                ? strings.sortDescending
                : strings.sortAscending,
            onPressed: onToggleSort,
            icon: Icon(
              sortAscending ? Icons.arrow_downward : Icons.arrow_upward,
            ),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          _ViewModeMenu(
            strings: strings,
            value: viewMode,
            onChanged: onViewModeChanged,
          ),
          const SizedBox(width: HoomiSpacing.xs),
          IconButton(
            tooltip: strings.refresh,
            onPressed: isLoading ? null : onRefresh,
            icon: const Icon(Icons.refresh_outlined),
          ),
        ],
      ),
    );
  }
}

class _DescriptionFilterMenu extends StatelessWidget {
  const _DescriptionFilterMenu({
    required this.strings,
    required this.value,
    required this.onChanged,
    this.compact = false,
  });

  final PantryCategoriesStrings strings;
  final _CategoryDescriptionFilter value;
  final ValueChanged<_CategoryDescriptionFilter> onChanged;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isActive = value != _CategoryDescriptionFilter.all;

    return PopupMenuButton<_CategoryDescriptionFilter>(
      tooltip: strings.filtersTooltip,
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
                Text(_descriptionFilterLabel(strings, filter)),
              ],
            ),
          ),
      ],
      child: Semantics(
        button: true,
        label: strings.filtersTooltip,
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
                    Text(_descriptionFilterLabel(strings, value)),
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
  const _ViewModeMenu({
    required this.strings,
    required this.value,
    required this.onChanged,
  });

  final PantryCategoriesStrings strings;
  final _CategoryViewMode value;
  final ValueChanged<_CategoryViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<_CategoryViewMode>(
      tooltip: strings.viewTooltip,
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
                Text(_viewModeLabel(strings, mode)),
              ],
            ),
          ),
      ],
    );
  }
}

class _ViewSegmentedButton extends StatelessWidget {
  const _ViewSegmentedButton({
    required this.strings,
    required this.value,
    required this.onChanged,
  });

  final PantryCategoriesStrings strings;
  final _CategoryViewMode value;
  final ValueChanged<_CategoryViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: strings.viewTooltip,
      child: SegmentedButton<_CategoryViewMode>(
        showSelectedIcon: false,
        selected: {value},
        onSelectionChanged: (selection) => onChanged(selection.first),
        segments: [
          for (final mode in _CategoryViewMode.values)
            ButtonSegment(
              value: mode,
              icon: Icon(_viewModeIcon(mode), size: 18),
              label: Text(_viewModeLabel(strings, mode)),
            ),
        ],
      ),
    );
  }
}

class _CategoryResults<C> extends StatelessWidget {
  const _CategoryResults({
    super.key,
    required this.config,
    required this.strings,
    required this.categories,
    required this.viewMode,
    required this.sortAscending,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleSort,
  });

  final PantryCategoriesConfig<C> config;
  final PantryCategoriesStrings strings;
  final List<C> categories;
  final _CategoryViewMode viewMode;
  final bool sortAscending;
  final Future<void> Function() onRefresh;
  final ValueChanged<C> onEdit;
  final ValueChanged<C> onDelete;
  final VoidCallback onToggleSort;

  @override
  Widget build(BuildContext context) {
    return switch (viewMode) {
      _CategoryViewMode.list => _CategoryListView<C>(
        config: config,
        categories: categories,
        onRefresh: onRefresh,
        onEdit: onEdit,
        onDelete: onDelete,
      ),
      _CategoryViewMode.grid => _CategoryGridView<C>(
        config: config,
        strings: strings,
        categories: categories,
        onRefresh: onRefresh,
        onEdit: onEdit,
        onDelete: onDelete,
      ),
      _CategoryViewMode.table => _CategoryTableView<C>(
        config: config,
        strings: strings,
        categories: categories,
        sortAscending: sortAscending,
        onRefresh: onRefresh,
        onEdit: onEdit,
        onDelete: onDelete,
        onToggleSort: onToggleSort,
      ),
    };
  }
}

class _CategoryListView<C> extends StatelessWidget {
  const _CategoryListView({
    required this.config,
    required this.categories,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
  });

  final PantryCategoriesConfig<C> config;
  final List<C> categories;
  final Future<void> Function() onRefresh;
  final ValueChanged<C> onEdit;
  final ValueChanged<C> onDelete;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        key: PageStorageKey('${config.storageKeyPrefix}-list'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          0,
          HoomiSpacing.xs,
          0,
          HoomiOneUi.sectionSpacing,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return RepaintBoundary(
            child: config.rowBuilder(
              context,
              category,
              () => onEdit(category),
              () => onDelete(category),
            ),
          );
        },
      ),
    );
  }
}

class _CategoryGridView<C> extends StatelessWidget {
  const _CategoryGridView({
    required this.config,
    required this.strings,
    required this.categories,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
  });

  final PantryCategoriesConfig<C> config;
  final PantryCategoriesStrings strings;
  final List<C> categories;
  final Future<void> Function() onRefresh;
  final ValueChanged<C> onEdit;
  final ValueChanged<C> onDelete;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: GridView.builder(
        key: PageStorageKey('${config.storageKeyPrefix}-grid'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          config.horizontalInset,
          HoomiSpacing.xs,
          config.horizontalInset,
          HoomiOneUi.sectionSpacing,
        ),
        // Fixed-height cards must grow with the text or they overflow.
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 360,
          mainAxisExtent:
              184 * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0),
          mainAxisSpacing: HoomiSpacing.md,
          crossAxisSpacing: HoomiSpacing.md,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return RepaintBoundary(
            child: _CategoryGridCard(
              strings: strings,
              name: config.nameOf(category),
              description: config.descriptionOf(category),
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
    required this.strings,
    required this.name,
    required this.description,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final PantryCategoriesStrings strings;
  final String name;
  final String description;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;
    final hasDescription = description.trim().isNotEmpty;

    return Semantics(
      button: true,
      label: name,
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
                    _CategoryActionsMenu(
                      strings: strings,
                      onEdit: onEdit,
                      onDelete: onDelete,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: HoomiOneUi.mainList(
                    context,
                  )?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    hasDescription ? description : strings.noDescription,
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

class _CategoryTableView<C> extends StatelessWidget {
  const _CategoryTableView({
    required this.config,
    required this.strings,
    required this.categories,
    required this.sortAscending,
    required this.onRefresh,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleSort,
  });

  final PantryCategoriesConfig<C> config;
  final PantryCategoriesStrings strings;
  final List<C> categories;
  final bool sortAscending;
  final Future<void> Function() onRefresh;
  final ValueChanged<C> onEdit;
  final ValueChanged<C> onDelete;
  final VoidCallback onToggleSort;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;
    final headingStyle = theme.textTheme.bodyMedium?.copyWith(
      color: colorScheme.onSurface,
      fontWeight: FontWeight.w600,
    );
    final inset = config.horizontalInset;

    return LayoutBuilder(
      builder: (context, constraints) {
        final minimumWidth = constraints.maxWidth > 760
            ? constraints.maxWidth - (inset * 2)
            : 760.0;

        return RefreshIndicator(
          onRefresh: onRefresh,
          child: SingleChildScrollView(
            key: PageStorageKey('${config.storageKeyPrefix}-table-vertical'),
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              inset,
              HoomiSpacing.xs,
              inset,
              HoomiOneUi.sectionSpacing,
            ),
            child: SingleChildScrollView(
              key: PageStorageKey(
                '${config.storageKeyPrefix}-table-horizontal',
              ),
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
                    sortAscending: sortAscending,
                    showCheckboxColumn: false,
                    headingRowColor: WidgetStateProperty.all(colors.surfaceAlt),
                    columns: [
                      DataColumn(
                        label: Text(l10n.name, style: headingStyle),
                        onSort: (_, _) => onToggleSort(),
                      ),
                      DataColumn(
                        label: Text(l10n.description, style: headingStyle),
                      ),
                      DataColumn(
                        label: Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: Text(l10n.actions, style: headingStyle),
                        ),
                      ),
                    ],
                    rows: [
                      for (final category in categories)
                        _buildRow(context, category, colors, colorScheme),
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

  DataRow _buildRow(
    BuildContext context,
    C category,
    HoomiColors colors,
    ColorScheme colorScheme,
  ) {
    final textTheme = Theme.of(context).textTheme;
    final description = config.descriptionOf(category);
    final hasDescription = description.trim().isNotEmpty;

    return DataRow(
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
                    config.nameOf(category),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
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
              hasDescription ? description : strings.noDescription,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodySmall?.copyWith(
                color: hasDescription ? colors.inkSoft : colors.inkMuted,
              ),
            ),
          ),
        ),
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: strings.editAction,
                onPressed: () => onEdit(category),
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: strings.deleteAction,
                onPressed: () => onDelete(category),
                color: colors.danger,
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryActionsMenu extends StatelessWidget {
  const _CategoryActionsMenu({
    required this.strings,
    required this.onEdit,
    required this.onDelete,
  });

  final PantryCategoriesStrings strings;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return PopupMenuButton<_CategoryAction>(
      tooltip: l10n.actions,
      onSelected: (action) => switch (action) {
        _CategoryAction.edit => onEdit(),
        _CategoryAction.delete => onDelete(),
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _CategoryAction.edit,
          child: Row(
            children: [
              const Icon(Icons.edit_outlined, size: 20),
              const SizedBox(width: HoomiSpacing.sm),
              Text(strings.editAction),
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
                strings.deleteAction,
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
    required this.strings,
    required this.query,
    required this.hasDescriptionFilter,
    required this.onClear,
  });

  final PantryCategoriesStrings strings;
  final String query;
  final bool hasDescriptionFilter;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final hasQuery = query.trim().isNotEmpty;

    return EmptyStateView(
      icon: hasDescriptionFilter
          ? Icons.filter_alt_off_outlined
          : Icons.search_off_outlined,
      title: hasDescriptionFilter || !hasQuery
          ? strings.filteredEmpty
          : strings.noResults(query),
      subtitle: hasDescriptionFilter || !hasQuery
          ? strings.filteredEmptyBody
          : null,
      action: hasQuery || hasDescriptionFilter
          ? FilledButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.filter_alt_off_outlined),
              label: Text(strings.clearFilters),
            )
          : null,
    );
  }
}

String _descriptionFilterLabel(
  PantryCategoriesStrings strings,
  _CategoryDescriptionFilter filter,
) {
  return switch (filter) {
    _CategoryDescriptionFilter.all => strings.filterAll,
    _CategoryDescriptionFilter.withDescription => strings.filterWithDescription,
    _CategoryDescriptionFilter.withoutDescription =>
      strings.filterWithoutDescription,
  };
}

String _viewModeLabel(PantryCategoriesStrings strings, _CategoryViewMode mode) {
  return switch (mode) {
    _CategoryViewMode.list => strings.viewList,
    _CategoryViewMode.grid => strings.viewGrid,
    _CategoryViewMode.table => strings.viewTable,
  };
}

IconData _viewModeIcon(_CategoryViewMode mode) {
  return switch (mode) {
    _CategoryViewMode.list => Icons.view_agenda_outlined,
    _CategoryViewMode.grid => Icons.grid_view_outlined,
    _CategoryViewMode.table => Icons.table_rows_outlined,
  };
}
