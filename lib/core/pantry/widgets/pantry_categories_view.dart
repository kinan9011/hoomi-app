import 'package:flutter/material.dart';

import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/filter_controls.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/inline_error_banner.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import 'pantry_categories_config.dart';
import 'pantry_category_form.dart';
import 'pantry_glass.dart';

export 'pantry_categories_config.dart';

enum _CategoryViewMode { list, grid, table }

enum _CategoryDescriptionFilter { all, withDescription, withoutDescription }

/// The categories screen shared by food and supplies: search, description
/// filter, name sort, list/grid/table views and the create/edit/delete
/// flows. Each module wraps it and supplies its state, controller actions,
/// wording and list row ([PantryCategoriesConfig]).
///
/// Glass hub layout: top bar (when [showAppBar]), title, toolbar and results
/// scroll together; the add button is a [HFab] on phones and a header button
/// from 900 px.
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
      backgroundColor: Colors.transparent,
      floatingActionButton: showDesktopAddButton
          ? null
          : HFab(
              label: _strings.addTooltip,
              onPressed: () => _showCreateForm(context),
            ),
      body: BackdropGroup(
        // Without our own top bar the content must clear the status bar.
        child: SafeArea(
          top: !widget.showAppBar,
          bottom: false,
          child: Column(
            children: [
              if (widget.showAppBar) shellTopBar(context),
              Expanded(
                child: _buildBody(
                  context: context,
                  visibleCategories: visibleCategories,
                  showDesktopAddButton: showDesktopAddButton,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _title() => BigTitle(title: _strings.title, module: _config.module);

  /// Loading / error / empty states keep the title (and the top bar above)
  /// so the user is never stuck.
  Widget _stateBody(BuildContext context, Widget child) {
    final side = pantryGutter(MediaQuery.sizeOf(context).width);
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(side, 4, side, 40),
      children: [
        _title(),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: child,
        ),
      ],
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
      return _stateBody(
        context,
        LoadingView(
          message: _strings.loading,
          semanticsLabel: _strings.loading,
        ),
      );
    }

    if (data.isFailure && data.categories.isEmpty) {
      return _stateBody(
        context,
        ErrorView(
          message: _strings.loadError,
          retryLabel: l10n.retry,
          onRetry: _actions.load,
        ),
      );
    }

    if (data.categories.isEmpty) {
      return _stateBody(
        context,
        EmptyStateView(
          icon: Icons.category_rounded,
          title: _strings.empty,
          subtitle: _strings.emptyBody,
          action: HButton(
            onPressed: () => _showCreateForm(context),
            icon: Icons.add_rounded,
            label: _strings.addLabel,
          ),
        ),
      );
    }

    final side = pantryGutter(MediaQuery.sizeOf(context).width);
    final gutter = EdgeInsets.symmetric(horizontal: side);

    return RefreshIndicator(
      onRefresh: _actions.load,
      child: CustomScrollView(
        key: PageStorageKey('${_config.storageKeyPrefix}-scroll'),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: gutter.copyWith(top: 4),
            sliver: SliverToBoxAdapter(child: _title()),
          ),
          if (data.isLoading)
            const SliverToBoxAdapter(
              child: LinearProgressIndicator(minHeight: 2),
            ),
          if (data.isFailure)
            SliverPadding(
              padding: gutter,
              sliver: SliverToBoxAdapter(
                child: HoomiInlineErrorBanner(
                  message: _strings.loadError,
                  retryLabel: l10n.retry,
                  onRetry: _actions.load,
                ),
              ),
            ),
          SliverPadding(
            padding: gutter,
            sliver: SliverToBoxAdapter(
              child: _CategoriesToolbar(
                strings: _strings,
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
            ),
          ),
          SliverPadding(
            padding: gutter.copyWith(top: 12, bottom: 96),
            sliver: visibleCategories.isEmpty
                ? SliverToBoxAdapter(
                    child: _FilteredEmptyState(
                      key: _config.filteredEmptyKey,
                      strings: _strings,
                      query: data.searchQuery,
                      hasDescriptionFilter:
                          _descriptionFilter != _CategoryDescriptionFilter.all,
                      onClear: _clearSearchAndFilters,
                    ),
                  )
                : _results(visibleCategories, data.sortAscending),
          ),
        ],
      ),
    );
  }

  Widget _results(List<C> categories, bool sortAscending) {
    return switch (_viewMode) {
      _CategoryViewMode.list => SliverList.separated(
        key: PageStorageKey('${_config.storageKeyPrefix}-list'),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          return RepaintBoundary(
            child: _config.rowBuilder(
              context,
              category,
              () => _showEditForm(context, category),
              () => _showDeleteSheet(context, category),
            ),
          );
        },
      ),
      _CategoryViewMode.grid => SliverGrid.builder(
        key: PageStorageKey('${_config.storageKeyPrefix}-grid'),
        // Fixed-height cards must grow with the text or they overflow.
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 360,
          mainAxisExtent:
              184 * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return RepaintBoundary(
            child: _CategoryGridCard(
              strings: _strings,
              module: _config.module,
              name: _config.nameOf(category),
              description: _config.descriptionOf(category),
              onTap: () => _showEditForm(context, category),
              onEdit: () => _showEditForm(context, category),
              onDelete: () => _showDeleteSheet(context, category),
            ),
          );
        },
      ),
      _CategoryViewMode.table => SliverToBoxAdapter(
        child: _CategoryTable<C>(
          config: _config,
          strings: _strings,
          categories: categories,
          sortAscending: sortAscending,
          onEdit: (category) => _showEditForm(context, category),
          onDelete: (category) => _showDeleteSheet(context, category),
          onToggleSort: _actions.toggleSort,
        ),
      ),
    };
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
      builder: (_) => form,
    );
  }

  Future<void> _showDeleteSheet(BuildContext context, C category) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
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
    final g = context.glass;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Scaled: at 2x text the inline controls need twice the room.
        final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
        final isCompact = constraints.maxWidth < 760 * scale;
        final showExpandedControls = constraints.maxWidth >= 1040 * scale;

        final search = PantrySearchField(
          controller: searchController,
          hint: strings.searchHint,
          label: strings.searchHint,
          clearTooltip: strings.clearSearch,
          onChanged: onSearchChanged,
          onClear: onClearSearch,
        );
        final controls = <Widget>[
          _DescriptionFilterMenu(
            strings: strings,
            value: descriptionFilter,
            onChanged: onDescriptionFilterChanged,
            compact: isCompact,
          ),
          HIconButton(
            icon: sortAscending
                ? Icons.arrow_downward_rounded
                : Icons.arrow_upward_rounded,
            label: sortAscending
                ? strings.sortDescending
                : strings.sortAscending,
            size: 48,
            onPressed: onToggleSort,
          ),
          if (showExpandedControls)
            HoomiViewToggle<_CategoryViewMode>(
              options: [
                for (final mode in _CategoryViewMode.values)
                  HoomiViewOption<_CategoryViewMode>(
                    value: mode,
                    icon: _viewModeIcon(mode),
                    label: _viewModeLabel(strings, mode),
                  ),
              ],
              selected: viewMode,
              showLabels: true,
              onChanged: onViewModeChanged,
            )
          else
            _ViewModeMenu(
              strings: strings,
              value: viewMode,
              onChanged: onViewModeChanged,
            ),
          HIconButton(
            icon: Icons.refresh_rounded,
            label: strings.refresh,
            size: 48,
            onPressed: isLoading ? null : onRefresh,
          ),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isCompact) ...[
              search,
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: controls,
              ),
            ] else
              Row(
                children: [
                  Expanded(child: search),
                  for (final control in controls) ...[
                    const SizedBox(width: 8),
                    control,
                  ],
                  if (showAddButton) ...[
                    const SizedBox(width: 12),
                    HButton(
                      onPressed: onAdd,
                      icon: Icons.add_rounded,
                      label: strings.addLabel,
                    ),
                  ],
                ],
              ),
            if (isCompact && showAddButton) ...[
              const SizedBox(height: 10),
              HButton(
                onPressed: onAdd,
                icon: Icons.add_rounded,
                label: strings.addLabel,
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    strings.count(resultCount),
                    style: hText(
                      context,
                      14,
                      weight: FontWeight.w600,
                      color: g.inkSoft,
                    ),
                  ),
                ),
                if (descriptionFilter != _CategoryDescriptionFilter.all)
                  if (isCompact)
                    HIconButton(
                      icon: Icons.filter_alt_off_rounded,
                      label: strings.clearFilters,
                      size: 48,
                      onPressed: () => onDescriptionFilterChanged(
                        _CategoryDescriptionFilter.all,
                      ),
                    )
                  else
                    HButton.tonal(
                      small: true,
                      onPressed: () => onDescriptionFilterChanged(
                        _CategoryDescriptionFilter.all,
                      ),
                      icon: Icons.filter_alt_off_rounded,
                      label: strings.clearFilters,
                    ),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// Round glass icon for use as the `child` of a [PopupMenuButton] (which
/// owns the tap), 48 px like [HIconButton].
class _GlassCircle extends StatelessWidget {
  const _GlassCircle({required this.icon, this.active = false});

  final IconData icon;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final circle = BorderRadius.circular(999);
    return GlassSurface(
      decoration: active
          ? BoxDecoration(color: g.accentSoft, borderRadius: circle)
          : g.bar.copyWith(borderRadius: circle),
      blur: active ? 0 : g.barBlur,
      child: SizedBox(
        width: 48,
        height: 48,
        child: Icon(icon, size: 22, color: active ? g.accentText : g.ink),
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
    final g = context.glass;
    final isActive = value != _CategoryDescriptionFilter.all;
    final icon = isActive
        ? Icons.filter_alt_rounded
        : Icons.filter_alt_outlined;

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
                  color: filter == value ? g.accentText : null,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    _descriptionFilterLabel(strings, filter),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
      ],
      child: Semantics(
        button: true,
        label: strings.filtersTooltip,
        child: compact
            ? _GlassCircle(icon: icon, active: isActive)
            : GlassSurface(
                decoration:
                    (isActive ? BoxDecoration(color: g.accentSoft) : g.bar)
                        .copyWith(borderRadius: BorderRadius.circular(999)),
                blur: isActive ? 0 : g.barBlur,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 10, 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icon,
                        size: 20,
                        color: isActive ? g.accentText : g.ink,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          _descriptionFilterLabel(strings, value),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: hText(context, 14, weight: FontWeight.w700),
                        ),
                      ),
                      Icon(
                        Icons.arrow_drop_down_rounded,
                        size: 22,
                        color: g.inkSoft,
                      ),
                    ],
                  ),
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
      itemBuilder: (_) => [
        for (final mode in _CategoryViewMode.values)
          PopupMenuItem(
            value: mode,
            child: Row(
              children: [
                Icon(_viewModeIcon(mode), size: 20),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    _viewModeLabel(strings, mode),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
      ],
      child: Semantics(
        button: true,
        label: strings.viewTooltip,
        child: _GlassCircle(icon: _viewModeIcon(value)),
      ),
    );
  }
}

class _CategoryGridCard extends StatelessWidget {
  const _CategoryGridCard({
    required this.strings,
    required this.module,
    required this.name,
    required this.description,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final PantryCategoriesStrings strings;
  final HoomiModule? module;
  final String name;
  final String description;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final hasDescription = description.trim().isNotEmpty;

    return Semantics(
      button: true,
      label: name,
      child: GlassCard(
        onTap: onTap,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                HThumb(
                  icon: Icons.category_rounded,
                  hue: (module ?? HoomiModule.food).hue,
                  size: 44,
                ),
                const Spacer(),
                _CategoryActionsMenu(
                  strings: strings,
                  onEdit: onEdit,
                  onDelete: onDelete,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 16, weight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: Text(
                hasDescription ? description : strings.noDescription,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: hText(
                  context,
                  13.5,
                  color: hasDescription ? g.inkSoft : g.inkMuted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTable<C> extends StatelessWidget {
  const _CategoryTable({
    required this.config,
    required this.strings,
    required this.categories,
    required this.sortAscending,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleSort,
  });

  final PantryCategoriesConfig<C> config;
  final PantryCategoriesStrings strings;
  final List<C> categories;
  final bool sortAscending;
  final ValueChanged<C> onEdit;
  final ValueChanged<C> onDelete;
  final VoidCallback onToggleSort;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final headingStyle = hText(
      context,
      13.5,
      weight: FontWeight.w700,
      color: g.inkSoft,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final minimumWidth = constraints.maxWidth > 760
            ? constraints.maxWidth
            : 760.0;

        return GlassCard(
          padding: EdgeInsets.zero,
          child: SingleChildScrollView(
            key: PageStorageKey('${config.storageKeyPrefix}-table-horizontal'),
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: minimumWidth),
              child: DataTable(
                sortColumnIndex: 0,
                sortAscending: sortAscending,
                showCheckboxColumn: false,
                headingRowColor: WidgetStatePropertyAll(g.field),
                dataTextStyle: hText(context, 14, color: g.ink),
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
                    _buildRow(context, category),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  DataRow _buildRow(BuildContext context, C category) {
    final g = context.glass;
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
                Icon(Icons.category_rounded, size: 20, color: g.accentText),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    config.nameOf(category),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 14, weight: FontWeight.w700),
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
              style: hText(
                context,
                13.5,
                color: hasDescription ? g.inkSoft : g.inkMuted,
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
                color: g.danger.fg,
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
    final g = context.glass;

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
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  strings.editAction,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          value: _CategoryAction.delete,
          child: Row(
            children: [
              Icon(Icons.delete_outline, size: 20, color: g.danger.fg),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  strings.deleteAction,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: g.danger.fg),
                ),
              ),
            ],
          ),
        ),
      ],
      icon: Icon(Icons.more_horiz_rounded, color: g.inkSoft),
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
          ? Icons.filter_alt_off_rounded
          : Icons.search_off_rounded,
      title: hasDescriptionFilter || !hasQuery
          ? strings.filteredEmpty
          : strings.noResults(query),
      subtitle: hasDescriptionFilter || !hasQuery
          ? strings.filteredEmptyBody
          : null,
      action: hasQuery || hasDescriptionFilter
          ? HButton(
              onPressed: onClear,
              icon: Icons.filter_alt_off_rounded,
              label: strings.clearFilters,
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
