import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/routing/adaptive_shell.dart' show shellLeading;
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/shimmer_box.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_create_list_sheet.dart';
import 'widgets/shopping_list_card.dart';

class ShoppingListsScreen extends ConsumerStatefulWidget {
  const ShoppingListsScreen({
    super.key,
    this.showCreateSheet = false,
    required this.showAppBar,
  });

  final bool showCreateSheet;

  /// The manifest gives `/shopping` shell chrome (show_drawer), so the router
  /// passes `false`; `true` is only for hosting the screen outside the shell.
  final bool showAppBar;

  @override
  ConsumerState<ShoppingListsScreen> createState() =>
      _ShoppingListsScreenState();
}

class _ShoppingListsScreenState extends ConsumerState<ShoppingListsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _search = '';
  bool _createSheetOpen = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    if (widget.showCreateSheet) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _showCreateSheet();
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _showCreateSheet() async {
    if (_createSheetOpen) return;
    _createSheetOpen = true;
    final created = await showModalBottomSheet<ShoppingListOut>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const ShoppingCreateListSheet(),
    );
    _createSheetOpen = false;
    if (!mounted || created == null) return;
    // New lists are active; land the user in the list so they can add items.
    _tabController.animateTo(0);
    context.push(Routes.shoppingListDetail_(id: created.id));
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _search = '');
  }

  void _onCardAction(ShoppingListOut list, ShoppingListCardAction action) {
    switch (action) {
      case ShoppingListCardAction.archive:
        _archiveWithUndo(list);
      case ShoppingListCardAction.restore:
        _unarchive(
          ProviderScope.containerOf(context, listen: false),
          AppLocalizations.of(context)!,
          ScaffoldMessenger.of(context),
          list.id,
        );
      case ShoppingListCardAction.delete:
        _confirmDelete(list);
    }
  }

  /// Archives right away; Undo unarchives. The controller moves the list to
  /// the Archived tab before the request returns and back if it fails.
  Future<void> _archiveWithUndo(ShoppingListOut list) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    // Undo can outlive this screen, so it must not use `context` or `ref`.
    final container = ProviderScope.containerOf(context, listen: false);
    final ok = await container
        .read(shoppingListsControllerProvider.notifier)
        .archive(list.id);
    if (!messenger.mounted) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok ? l10n.shoppingListArchived : l10n.shoppingListArchiveFailure,
          ),
          action: ok
              ? SnackBarAction(
                  label: l10n.shoppingUndo,
                  onPressed: () =>
                      _unarchive(container, l10n, messenger, list.id),
                )
              : null,
        ),
      );
  }

  static Future<void> _unarchive(
    ProviderContainer container,
    AppLocalizations l10n,
    ScaffoldMessengerState messenger,
    String id,
  ) async {
    final ok = await container
        .read(shoppingListsControllerProvider.notifier)
        .unarchive(id);
    if (!messenger.mounted) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok ? l10n.shoppingListRestored : l10n.shoppingListRestoreFailure,
          ),
        ),
      );
  }

  Future<void> _confirmDelete(ShoppingListOut list) async {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shoppingListDeleteConfirmTitle(list.name)),
        content: Text(l10n.shoppingListDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.shoppingCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.shoppingDelete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    await controller.deleteList(list.id);
    if (!mounted) return;
    final succeeded =
        ref.read(shoppingListsControllerProvider).deleteStatus ==
        ShoppingMutationStatus.success;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            succeeded
                ? l10n.shoppingListDeleted
                : l10n.shoppingListDeleteFailure,
          ),
        ),
      );
  }

  bool _matchesSearch(ShoppingListOut list) {
    if (_search.isEmpty) return true;
    final needle = _search.toLowerCase();
    return list.name.toLowerCase().contains(needle) ||
        list.description.toLowerCase().contains(needle);
  }

  /// Newest first: the backend returns oldest first, which buries a list the
  /// user just created at the bottom.
  List<ShoppingListOut> _listsFor(
    List<ShoppingListOut> all,
    ShoppingListStatus status,
  ) {
    DateTime sortKey(ShoppingListOut list) =>
        (status == ShoppingListStatus.completed ? list.completedAt : null) ??
        list.updatedAt ??
        list.createdAt ??
        DateTime.fromMillisecondsSinceEpoch(0);

    return all
        .where(
          (list) => list.status == status && _matchesSearch(list),
        )
        .toList(growable: false)
      ..sort((a, b) => sortKey(b).compareTo(sortKey(a)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final lists = state.items
        .where((list) => !list.isTemplate)
        .toList(growable: false);
    final hasTemplates = state.items.any((list) => list.isTemplate);
    final active = _listsFor(lists, ShoppingListStatus.active);
    final completed = _listsFor(lists, ShoppingListStatus.completed);
    final archived = _listsFor(lists, ShoppingListStatus.archived);
    final activeCount = lists
        .where((list) => list.status == ShoppingListStatus.active)
        .length;

    final tabArgs = _ListsTabArgs(
      state: state,
      search: _search,
      onRetry: controller.retry,
      onRefresh: controller.refresh,
      onClearSearch: _clearSearch,
      onAction: _onCardAction,
    );

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              leading: shellLeading(context),
              title: Text(l10n.shoppingListsTitle),
            )
          : null,
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final widthClass = _ShoppingWindowClass.fromWidth(
                constraints.maxWidth,
              );
              final isCompact = widthClass == _ShoppingWindowClass.compact;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ListsHeader(activeCount: activeCount, isCompact: isCompact),
                  if (lists.isNotEmpty)
                    Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        HoomiOneUi.minimumSideMargin,
                        HoomiSpacing.xs,
                        HoomiOneUi.minimumSideMargin,
                        HoomiSpacing.xs,
                      ),
                      child: _SearchField(
                        controller: _searchController,
                        onChanged: (value) =>
                            setState(() => _search = value.trim()),
                        onClear: _clearSearch,
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      HoomiOneUi.minimumSideMargin,
                      HoomiSpacing.xs,
                      HoomiOneUi.minimumSideMargin,
                      HoomiSpacing.sm,
                    ),
                    child: Material(
                      color: Theme.of(context).colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: TabBar(
                        controller: _tabController,
                        isScrollable: isCompact,
                        tabAlignment: isCompact
                            ? TabAlignment.start
                            : TabAlignment.fill,
                        dividerColor: Colors.transparent,
                        tabs: [
                          Tab(text: l10n.shoppingListTabActive),
                          Tab(text: l10n.shoppingListTabCompleted),
                          Tab(text: l10n.shoppingListTabArchived),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _ListsTab(
                          args: tabArgs,
                          items: active,
                          widthClass: widthClass,
                          emptyIcon: Icons.shopping_cart_outlined,
                          emptyHeading: l10n.shoppingNoActiveListsTitle,
                          emptyBody: l10n.shoppingNoActiveListsSubtitle,
                          emptyAction: _ActiveEmptyActions(
                            onCreate: _showCreateSheet,
                            onBrowseTemplates: hasTemplates
                                ? () => context.push(Routes.shoppingTemplates_)
                                : null,
                          ),
                        ),
                        _ListsTab(
                          args: tabArgs,
                          items: completed,
                          widthClass: widthClass,
                          emptyIcon: Icons.task_alt_outlined,
                          emptyHeading: l10n.shoppingNoCompletedListsTitle,
                          emptyBody: l10n.shoppingNoCompletedListsSubtitle,
                        ),
                        _ListsTab(
                          args: tabArgs,
                          items: archived,
                          widthClass: widthClass,
                          emptyIcon: Icons.inventory_2_outlined,
                          emptyHeading: l10n.shoppingNoArchivedListsTitle,
                          emptyBody: l10n.shoppingNoArchivedListsSubtitle,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        tooltip: l10n.shoppingCreateListTooltip,
        onPressed: _showCreateSheet,
        icon: const Icon(Icons.add),
        label: Text(l10n.shoppingListNew),
      ),
    );
  }
}

class _ListsHeader extends StatelessWidget {
  const _ListsHeader({required this.activeCount, required this.isCompact});

  final int activeCount;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiOneUi.minimumSideMargin,
        HoomiSpacing.lg,
        HoomiSpacing.sm,
        HoomiSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.shoppingListsTitle,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.shoppingActiveListsSummary(activeCount),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          _ShoppingDestinationsMenu(isCompact: isCompact),
        ],
      ),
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
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: l10n.shoppingSearchListsHint,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) => value.text.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  tooltip: l10n.shoppingClearSearch,
                  icon: const Icon(Icons.close),
                  onPressed: onClear,
                ),
        ),
        isDense: true,
      ),
    );
  }
}

class _ShoppingDestinationsMenu extends StatelessWidget {
  const _ShoppingDestinationsMenu({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final destinations = [
      (
        _ShoppingDestination.stores,
        Icons.store_outlined,
        l10n.shoppingStoresTitle,
      ),
      (
        _ShoppingDestination.templates,
        Icons.dashboard_customize_outlined,
        l10n.shoppingTemplatesTitle,
      ),
      (
        _ShoppingDestination.analytics,
        Icons.analytics_outlined,
        l10n.shoppingAnalyticsTitle,
      ),
    ];

    if (isCompact) {
      return PopupMenuButton<_ShoppingDestination>(
        tooltip: l10n.shoppingMoreActions,
        icon: const Icon(Icons.more_vert),
        onSelected: (destination) => _open(context, destination),
        itemBuilder: (_) => [
          for (final (destination, icon, label) in destinations)
            PopupMenuItem(
              value: destination,
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(icon),
                title: Text(label),
              ),
            ),
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (destination, icon, label) in destinations)
          IconButton(
            icon: Icon(icon),
            tooltip: label,
            onPressed: () => _open(context, destination),
          ),
      ],
    );
  }

  void _open(BuildContext context, _ShoppingDestination destination) {
    context.push(switch (destination) {
      _ShoppingDestination.stores => Routes.shoppingStores_,
      _ShoppingDestination.templates => Routes.shoppingTemplates_,
      _ShoppingDestination.analytics => Routes.shoppingAnalytics_,
    });
  }
}

class _ActiveEmptyActions extends StatelessWidget {
  const _ActiveEmptyActions({required this.onCreate, this.onBrowseTemplates});

  final VoidCallback onCreate;
  final VoidCallback? onBrowseTemplates;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        FilledButton.icon(
          onPressed: onCreate,
          icon: const Icon(Icons.add),
          label: Text(l10n.shoppingCreateListTooltip),
        ),
        if (onBrowseTemplates != null)
          OutlinedButton.icon(
            onPressed: onBrowseTemplates,
            icon: const Icon(Icons.dashboard_customize_outlined),
            label: Text(l10n.shoppingStartFromTemplate),
          ),
      ],
    );
  }
}

/// Inputs shared by the three tabs.
class _ListsTabArgs {
  const _ListsTabArgs({
    required this.state,
    required this.search,
    required this.onRetry,
    required this.onRefresh,
    required this.onClearSearch,
    required this.onAction,
  });

  final ShoppingListsState state;
  final String search;
  final VoidCallback onRetry;
  final Future<void> Function() onRefresh;
  final VoidCallback onClearSearch;
  final void Function(ShoppingListOut list, ShoppingListCardAction action)
  onAction;
}

class _ListsTab extends ConsumerWidget {
  const _ListsTab({
    required this.args,
    required this.items,
    required this.widthClass,
    required this.emptyIcon,
    required this.emptyHeading,
    required this.emptyBody,
    this.emptyAction,
  });

  final _ListsTabArgs args;
  final List<ShoppingListOut> items;
  final _ShoppingWindowClass widthClass;
  final IconData emptyIcon;
  final String emptyHeading;
  final String emptyBody;
  final Widget? emptyAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = args.state;
    final hasData = state.items.isNotEmpty;

    if (!hasData &&
        (state.status == ShoppingListsStatus.initial ||
            state.status == ShoppingListsStatus.loading)) {
      return _ListsSkeleton(label: l10n.shoppingListsLoading);
    }

    if (!hasData && state.status == ShoppingListsStatus.failure) {
      return ErrorView(
        message: l10n.shoppingListsLoadFailure,
        retryLabel: l10n.shoppingRetry,
        onRetry: args.onRetry,
      );
    }

    // The controller keeps the previous status when a reload fails with data
    // on screen, so the error itself is the stale-data signal.
    final showStaleBanner = hasData && state.error != null;

    if (items.isEmpty) {
      final searching = args.search.isNotEmpty;
      return RefreshIndicator(
        onRefresh: args.onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            if (showStaleBanner) _staleBanner(l10n),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: searching
                    ? EmptyStateView(
                        icon: Icons.search_off_outlined,
                        title: l10n.shoppingNoMatchingLists,
                        action: TextButton.icon(
                          onPressed: args.onClearSearch,
                          icon: const Icon(Icons.close),
                          label: Text(l10n.shoppingClearSearch),
                        ),
                      )
                    : EmptyStateView(
                        icon: emptyIcon,
                        title: emptyHeading,
                        subtitle: emptyBody,
                        action: emptyAction,
                      ),
              ),
            ),
          ],
        ),
      );
    }

    final density = ref.watch(appearanceNotifierProvider).density;
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
    final horizontalPadding = math.max(
      HoomiOneUi.minimumSideMargin,
      density.cardPad,
    );
    final gridCardHeight = math.max(192.0, 184.0 * scale);

    return RefreshIndicator(
      onRefresh: args.onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          if (showStaleBanner) _staleBanner(l10n),
          SliverPadding(
            // Bottom inset keeps the last card clear of the extended FAB.
            padding: EdgeInsetsDirectional.fromSTEB(
              horizontalPadding,
              HoomiSpacing.sm,
              horizontalPadding,
              104,
            ),
            sliver: widthClass == _ShoppingWindowClass.compact
                ? SliverList.separated(
                    itemCount: items.length,
                    itemBuilder: (context, index) =>
                        _buildCard(context, items[index], fillHeight: false),
                    separatorBuilder: (_, _) => SizedBox(height: density.gap),
                  )
                : SliverGrid.builder(
                    itemCount: items.length,
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 440,
                      mainAxisExtent: gridCardHeight,
                      mainAxisSpacing: density.gap,
                      crossAxisSpacing: density.gap,
                    ),
                    itemBuilder: (context, index) =>
                        _buildCard(context, items[index], fillHeight: true),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _staleBanner(AppLocalizations l10n) {
    return SliverPadding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiOneUi.minimumSideMargin,
        HoomiSpacing.xs,
        HoomiOneUi.minimumSideMargin,
        HoomiSpacing.xs,
      ),
      sliver: SliverToBoxAdapter(
        child: HoomiInlineErrorBanner(
          message: l10n.shoppingListsShowingCachedData,
          retryLabel: l10n.shoppingRetry,
          onRetry: args.onRetry,
          icon: Icons.cloud_off_outlined,
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    ShoppingListOut list, {
    required bool fillHeight,
  }) {
    return ShoppingListCard(
      key: ValueKey(list.id),
      list: list,
      fillHeight: fillHeight,
      onTap: () => context.push(Routes.shoppingListDetail_(id: list.id)),
      onAction: (action) => args.onAction(list, action),
    );
  }
}

class _ListsSkeleton extends StatelessWidget {
  const _ListsSkeleton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Semantics(
      label: label,
      liveRegion: true,
      child: ExcludeSemantics(
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiOneUi.minimumSideMargin,
            HoomiSpacing.sm,
            HoomiOneUi.minimumSideMargin,
            HoomiSpacing.sm,
          ),
          itemCount: 3,
          separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.md),
          itemBuilder: (_, _) => ShimmerBox(
            baseColor: colorScheme.surfaceContainerHighest,
            highlightColor: colorScheme.surfaceContainerLow,
            child: Container(
              height: 132,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _ShoppingDestination { stores, templates, analytics }

enum _ShoppingWindowClass {
  compact,
  medium,
  expanded;

  static _ShoppingWindowClass fromWidth(double width) {
    if (width < 600) return _ShoppingWindowClass.compact;
    if (width < 840) return _ShoppingWindowClass.medium;
    return _ShoppingWindowClass.expanded;
  }
}
