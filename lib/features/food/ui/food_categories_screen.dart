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
import 'package:hoomi_app/core/widgets/one_ui.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../data/food_categories_controller.dart';
import '../models/food_models.dart';
import 'widgets/food_category_row.dart';

enum _CategoryViewMode { list, grid, table }

enum _CategoryDescriptionFilter { all, withDescription, withoutDescription }

class FoodCategoriesScreen extends ConsumerStatefulWidget {
  const FoodCategoriesScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  ConsumerState<FoodCategoriesScreen> createState() =>
      _FoodCategoriesScreenState();
}

class _FoodCategoriesScreenState extends ConsumerState<FoodCategoriesScreen> {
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
    final initialState = ref.read(foodCategoriesControllerProvider);
    _searchController = TextEditingController(text: initialState.searchQuery);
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
    final state = ref.watch(foodCategoriesControllerProvider);
    final controller = ref.read(foodCategoriesControllerProvider.notifier);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final showDesktopAddButton = screenWidth >= _desktopBreakpoint;

    final visibleCategories = _applyDescriptionFilter(
      state.visibleCategories,
      _descriptionFilter,
    );

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context, l10n) : null,
      floatingActionButton: showDesktopAddButton
          ? null
          : FloatingActionButton(
              tooltip: l10n.addCategory,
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

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return AppBar(
      leading: const BackButton(),
      title: Text(
        l10n.foodCategoriesTitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildBody({
    required BuildContext context,
    required AppLocalizations l10n,
    required FoodCategoriesState state,
    required Future<void> Function() onLoad,
    required ValueChanged<String> onSetSearch,
    required VoidCallback onToggleNameSort,
    required List<FoodCategoryOut> visibleCategories,
    required bool showDesktopAddButton,
  }) {
    if (state.status == FoodCategoriesStatus.loading &&
        state.categories.isEmpty) {
      return LoadingView(
        message: l10n.foodCategoriesLoading,
        semanticsLabel: l10n.foodCategoriesLoading,
      );
    }

    if (state.status == FoodCategoriesStatus.failure &&
        state.categories.isEmpty) {
      return ErrorView(
        message: l10n.foodCategoriesError,
        retryLabel: l10n.retry,
        onRetry: onLoad,
      );
    }

    if (state.categories.isEmpty) {
      return EmptyStateView(
        icon: Icons.category_outlined,
        title: l10n.foodCategoriesEmpty,
        subtitle: l10n.foodCategoriesEmptyBody,
        action: FilledButton.icon(
          onPressed: () => _showCreateForm(context, l10n),
          icon: const Icon(Icons.add),
          label: Text(l10n.addCategory),
        ),
      );
    }

    return Column(
      children: [
        if (state.status == FoodCategoriesStatus.loading)
          const LinearProgressIndicator(minHeight: 2),
        if (state.status == FoodCategoriesStatus.failure)
          HoomiInlineErrorBanner(
            message: l10n.foodCategoriesError,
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
                    key: const ValueKey('category-filtered-empty'),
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

  List<FoodCategoryOut> _applyDescriptionFilter(
    List<FoodCategoryOut> categories,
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
    ref.read(foodCategoriesControllerProvider.notifier).setSearch('');
  }

  void _clearSearchAndFilters() {
    _clearSearch();
    setState(() {
      _descriptionFilter = _CategoryDescriptionFilter.all;
    });
  }

  Future<void> _showCreateForm(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final saved = await _showCategoryForm(
      context: context,
      title: l10n.addCategory,
      onSubmit: (name, description) async {
        await ref
            .read(foodCategoriesControllerProvider.notifier)
            .createCategory(
              FoodCategoryCreate(name: name, description: description),
            );
        return _takeMutationError(l10n);
      },
    );

    if (saved == true && context.mounted) {
      _showSnackBar(context, l10n.foodCategoryCreateSuccess);
    }
  }

  Future<void> _showEditForm(
    BuildContext context,
    AppLocalizations l10n,
    FoodCategoryOut category,
  ) async {
    final saved = await _showCategoryForm(
      context: context,
      title: l10n.foodCategoryEdit,
      exceptId: category.id,
      initialName: category.name,
      initialDescription: category.description,
      onSubmit: (name, description) async {
        await ref
            .read(foodCategoriesControllerProvider.notifier)
            .updateCategory(
              category.id,
              FoodCategoryUpdate(name: name, description: description),
            );
        return _takeMutationError(l10n);
      },
    );

    if (saved == true && context.mounted) {
      _showSnackBar(context, l10n.foodCategoryUpdateSuccess);
    }
  }

  /// Null on success, otherwise the message to show inside the form.
  String? _takeMutationError(AppLocalizations l10n) {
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

  Future<bool?> _showCategoryForm({
    required BuildContext context,
    required String title,
    required Future<String?> Function(String name, String description) onSubmit,
    String initialName = '',
    String initialDescription = '',
    String? exceptId,
  }) {
    final isWide = MediaQuery.sizeOf(context).width >= _desktopBreakpoint;
    final l10n = AppLocalizations.of(context)!;
    final form = _CategoryForm(
      title: title,
      // Caught here first; a server 409 maps to the same message.
      nameValidator: (name) =>
          ref
              .read(foodCategoriesControllerProvider)
              .isDuplicateName(name, exceptId: exceptId)
          ? l10n.foodCategoryNameDuplicate
          : null,
      initialName: initialName,
      initialDescription: initialDescription,
      isDialog: isWide,
      onSubmit: onSubmit,
    );

    if (isWide) {
      return showDialog<bool>(
        context: context,
        builder: (dialogContext) => Dialog(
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
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => form,
    );
  }

  Future<void> _showDeleteSheet(
    BuildContext context,
    AppLocalizations l10n,
    FoodCategoryOut category,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.category_outlined,
        title: l10n.foodCategoryDeleteTitle,
        description: category.itemCount > 0
            ? '${l10n.foodCategoryDeleteDescription(category.name)}\n\n'
                  '${l10n.foodCategoryDeleteInUse(category.itemCount)}'
            : l10n.foodCategoryDeleteDescription(category.name),
        destructiveLabel: l10n.delete,
        keepLabel: l10n.foodCategoryDeleteCancel,
        onConfirm: () async {
          await ref
              .read(foodCategoriesControllerProvider.notifier)
              .deleteCategory(category.id);
          final latestState = ref.read(foodCategoriesControllerProvider);

          if (!context.mounted) return;
          if (latestState.mutationStatus ==
              FoodCategoryMutationStatus.failure) {
            _showSnackBar(context, l10n.foodCategoryDeleteError);
          } else {
            _showSnackBar(context, l10n.foodCategoryDeleteSuccess);
          }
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

  final FoodCategoriesState state;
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
        final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
        final isCompact = constraints.maxWidth < 760 * scale;
        final showExpandedControls = constraints.maxWidth >= 1040 * scale;

        return Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.md,
            HoomiSpacing.md,
            HoomiSpacing.sm,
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
                      tooltip: state.nameSort == FoodCategoryNameSort.asc
                          ? l10n.foodCategoriesSortDescending
                          : l10n.foodCategoriesSortAscending,
                      onPressed: onToggleSort,
                      icon: Icon(
                        state.nameSort == FoodCategoryNameSort.asc
                            ? Icons.sort_by_alpha_outlined
                            : Icons.sort_by_alpha,
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.foodCategoriesRefresh,
                      onPressed: state.status == FoodCategoriesStatus.loading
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
                        label: Text(l10n.addCategory),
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
                      l10n.foodCategoriesCount(resultCount),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.inkSoft,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (descriptionFilter != _CategoryDescriptionFilter.all)
                    if (isCompact)
                      IconButton(
                        tooltip: l10n.foodClearFilters,
                        onPressed: () => onDescriptionFilterChanged(
                          _CategoryDescriptionFilter.all,
                        ),
                        icon: const Icon(Icons.filter_alt_off_outlined),
                      )
                    else
                      TextButton.icon(
                        onPressed: () => onDescriptionFilterChanged(
                          _CategoryDescriptionFilter.all,
                        ),
                        icon: const Icon(
                          Icons.filter_alt_off_outlined,
                          size: 18,
                        ),
                        label: Text(l10n.foodClearFilters),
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
            hintText: l10n.foodCategoriesSearchHint,
            hintStyle: TextStyle(color: colors.inkMuted),
            prefixIcon: const Icon(Icons.search_outlined),
            suffixIcon: value.text.isEmpty
                ? null
                : IconButton(
                    tooltip: l10n.foodCategoriesClearSearch,
                    onPressed: onClear,
                    icon: const Icon(Icons.close),
                  ),
            filled: true,
            fillColor: colors.surfaceAlt,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
              borderSide: BorderSide(color: colors.hairlineSoft),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
              borderSide: BorderSide(color: colors.hairlineSoft),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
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

  final FoodCategoriesState state;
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
            tooltip: state.nameSort == FoodCategoryNameSort.asc
                ? l10n.foodCategoriesSortDescending
                : l10n.foodCategoriesSortAscending,
            onPressed: onToggleSort,
            icon: Icon(
              state.nameSort == FoodCategoryNameSort.asc
                  ? Icons.arrow_downward
                  : Icons.arrow_upward,
            ),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          _ViewModeMenu(value: viewMode, onChanged: onViewModeChanged),
          const SizedBox(width: HoomiSpacing.xs),
          IconButton(
            tooltip: l10n.foodCategoriesRefresh,
            onPressed: state.status == FoodCategoriesStatus.loading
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
      tooltip: l10n.foodCategoriesFiltersTooltip,
      initialValue: value,
      onSelected: onChanged,
      itemBuilder: (context) => [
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
        label: l10n.foodCategoriesFiltersTooltip,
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
      tooltip: l10n.foodCategoriesViewTooltip,
      initialValue: value,
      onSelected: onChanged,
      icon: Icon(_viewModeIcon(value)),
      itemBuilder: (context) => [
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
      label: l10n.foodCategoriesViewTooltip,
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

  final List<FoodCategoryOut> categories;
  final _CategoryViewMode viewMode;
  final FoodCategoryNameSort nameSort;
  final Future<void> Function() onRefresh;
  final ValueChanged<FoodCategoryOut> onEdit;
  final ValueChanged<FoodCategoryOut> onDelete;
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

  final List<FoodCategoryOut> categories;
  final Future<void> Function() onRefresh;
  final ValueChanged<FoodCategoryOut> onEdit;
  final ValueChanged<FoodCategoryOut> onDelete;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        key: const PageStorageKey('food-category-list'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          0,
          HoomiSpacing.xs,
          0,
          HoomiSpacing.lg,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return RepaintBoundary(
            child: FoodCategoryRow(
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

  final List<FoodCategoryOut> categories;
  final Future<void> Function() onRefresh;
  final ValueChanged<FoodCategoryOut> onEdit;
  final ValueChanged<FoodCategoryOut> onDelete;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: GridView.builder(
        key: const PageStorageKey('food-category-grid'),
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.xs,
          HoomiSpacing.md,
          HoomiSpacing.lg,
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

  final FoodCategoryOut category;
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
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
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
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    hasDescription
                        ? category.description
                        : l10n.foodCategoryNoDescription,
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

  final List<FoodCategoryOut> categories;
  final FoodCategoryNameSort nameSort;
  final Future<void> Function() onRefresh;
  final ValueChanged<FoodCategoryOut> onEdit;
  final ValueChanged<FoodCategoryOut> onDelete;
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
            key: const PageStorageKey('food-category-table-vertical'),
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.xs,
              HoomiSpacing.md,
              HoomiSpacing.lg,
            ),
            child: SingleChildScrollView(
              key: const PageStorageKey('food-category-table-horizontal'),
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: minimumWidth),
                child: Card(
                  margin: EdgeInsets.zero,
                  elevation: 0,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                    side: BorderSide(color: colorScheme.outlineVariant),
                  ),
                  child: DataTable(
                    sortColumnIndex: 0,
                    sortAscending: nameSort == FoodCategoryNameSort.asc,
                    showCheckboxColumn: false,
                    headingRowColor: WidgetStateProperty.all(colors.surfaceAlt),
                    columns: [
                      DataColumn(
                        label: Text(
                          l10n.name,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onSort: (_, _) => onToggleSort(),
                      ),
                      DataColumn(
                        label: Text(
                          l10n.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurface,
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
                              color: colorScheme.onSurface,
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
                                      ? l10n.foodCategoryNoDescription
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
                                    tooltip: l10n.foodCategoryEdit,
                                    onPressed: () => onEdit(category),
                                    icon: const Icon(Icons.edit_outlined),
                                  ),
                                  IconButton(
                                    tooltip: l10n.foodCategoryDelete,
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
          case _CategoryAction.delete:
            onDelete();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _CategoryAction.edit,
          child: Row(
            children: [
              const Icon(Icons.edit_outlined, size: 20),
              const SizedBox(width: HoomiSpacing.sm),
              Text(l10n.foodCategoryEdit),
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
                l10n.foodCategoryDelete,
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
          ? l10n.foodCategoriesFilteredEmpty
          : l10n.foodCategoriesNoResults(query),
      subtitle: hasDescriptionFilter || !hasQuery
          ? l10n.foodCategoriesFilteredEmptyBody
          : null,
      action: hasQuery || hasDescriptionFilter
          ? FilledButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.filter_alt_off_outlined),
              label: Text(l10n.foodClearFilters),
            )
          : null,
    );
  }
}

class _CategoryForm extends StatefulWidget {
  const _CategoryForm({
    required this.title,
    required this.onSubmit,
    required this.isDialog,
    this.nameValidator,
    this.initialName = '',
    this.initialDescription = '',
  });

  final String title;
  final String initialName;
  final String initialDescription;
  final bool isDialog;
  final String? Function(String name)? nameValidator;

  /// Returns null on success, otherwise an error shown inside the form.
  final Future<String?> Function(String name, String description) onSubmit;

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

    String? error;
    try {
      error = await widget.onSubmit(
        _nameController.text.trim(),
        _descriptionController.text.trim(),
      );
    } catch (_) {
      if (mounted) error = AppLocalizations.of(context)!.foodCategorySaveError;
    }

    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop(true);
      return;
    }
    // Inline: a snackbar would be hidden behind this sheet/dialog.
    setState(() {
      _isSubmitting = false;
      _submitError = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.lg,
          HoomiSpacing.md,
          HoomiSpacing.lg,
          HoomiSpacing.lg,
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
                validator: (value) => value == null || value.trim().isEmpty
                    ? l10n.foodCategoryNameRequired
                    : widget.nameValidator?.call(value.trim()),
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
                Semantics(
                  liveRegion: true,
                  child: Text(
                    _submitError!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: HoomiSpacing.lg),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stackButtons =
                      constraints.maxWidth <
                      380 *
                          MediaQuery.textScalerOf(
                            context,
                          ).scale(1).clamp(1.0, 2.0);
                  final cancelButton = OutlinedButton(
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
    _CategoryDescriptionFilter.all => l10n.foodCategoriesFilterAll,
    _CategoryDescriptionFilter.withDescription =>
      l10n.foodCategoriesFilterWithDescription,
    _CategoryDescriptionFilter.withoutDescription =>
      l10n.foodCategoriesFilterWithoutDescription,
  };
}

String _viewModeLabel(AppLocalizations l10n, _CategoryViewMode mode) {
  return switch (mode) {
    _CategoryViewMode.list => l10n.foodViewList,
    _CategoryViewMode.grid => l10n.foodViewGrid,
    _CategoryViewMode.table => l10n.foodViewTable,
  };
}

IconData _viewModeIcon(_CategoryViewMode mode) {
  return switch (mode) {
    _CategoryViewMode.list => Icons.view_agenda_outlined,
    _CategoryViewMode.grid => Icons.grid_view_outlined,
    _CategoryViewMode.table => Icons.table_rows_outlined,
  };
}
