import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/taxonomy_controller.dart';
import '../models/location_models.dart';
import 'widgets/catalog_chips.dart';
import 'widgets/location_form_sheet.dart';
import 'widgets/location_permissions.dart';
import 'widgets/location_tree_section.dart';

enum _LocationMenuAction { expandAll, collapseAll, openTags }

/// Content never stretches wider than this on tablets/desktop.
const double _kMaxContentWidth = 960;

class LocationsScreen extends ConsumerStatefulWidget {
  const LocationsScreen({super.key, this.openCreate = false});

  /// Opens the create-location sheet on first frame (quick-create entry,
  /// `/locations?create=1`).
  final bool openCreate;

  @override
  ConsumerState<LocationsScreen> createState() => _LocationsScreenState();
}

class _LocationsScreenState extends ConsumerState<LocationsScreen> {
  List<String> _itemTypes = const <String>[];
  List<String> _assignedModules = const <String>[];
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    if (widget.openCreate) _openCreateFromLink();
  }

  @override
  void didUpdateWidget(covariant LocationsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The shell keeps this branch alive, so a later `?create=1` arrives as a
    // widget update rather than a fresh initState.
    if (widget.openCreate && !oldWidget.openCreate) _openCreateFromLink();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCreateFromLink() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await LocationFormSheet.show(context);
      if (!mounted || !widget.openCreate) return;
      // Drop `?create=1` so the next quick-create link opens the sheet again.
      GoRouter.maybeOf(context)?.go(Routes.locations_);
    });
  }

  void _clearFilters() => setState(() {
    _itemTypes = const <String>[];
    _assignedModules = const <String>[];
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(taxonomyControllerProvider.notifier);
    final canCreate = canLocationAction(ref, LocationPerms.create);
    final title = Text(
      l10n.locationsModule,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w800,
        color: colors.ink,
      ),
    );

    if (state.locationsStatus == TaxonomyLoadStatus.loading &&
        state.locationTree.isEmpty) {
      return Scaffold(
        backgroundColor: colors.surface,
        appBar: AppBar(leading: shellLeading(context), title: title),
        body: SafeArea(
          child: LoadingView(
            message: l10n.locationsLoading,
            semanticsLabel: l10n.locationsLoading,
          ),
        ),
      );
    }

    if (state.locationsStatus == TaxonomyLoadStatus.failure &&
        state.locationTree.isEmpty) {
      return Scaffold(
        backgroundColor: colors.surface,
        appBar: AppBar(leading: shellLeading(context), title: title),
        body: SafeArea(
          child: ErrorView(
            message: l10n.locationsLoadErrorFull,
            retryLabel: l10n.locationsReload,
            onRetry: controller.load,
          ),
        ),
      );
    }

    final isFiltering = _itemTypes.isNotEmpty || _assignedModules.isNotEmpty;
    final filteredTree = isFiltering
        ? filterLocationTree(
            state.locationTree,
            itemTypes: _itemTypes,
            assignedModules: _assignedModules,
          )
        : null;
    final hasTree = state.locationTree.isNotEmpty;

    return Scaffold(
      backgroundColor: colors.surface,
      floatingActionButton: canCreate && hasTree
          ? FloatingActionButton(
              heroTag: null,
              onPressed: () => LocationFormSheet.show(context),
              tooltip: l10n.locationsAddTooltip,
              child: const Icon(Icons.add),
            )
          : null,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding = switch (constraints.breakpoint) {
                LayoutBreakpoint.compact => HoomiSpacing.md,
                LayoutBreakpoint.medium => HoomiSpacing.lg,
                LayoutBreakpoint.expanded => HoomiSpacing.xl,
              };

              return CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    leading: shellLeading(context),
                    backgroundColor: colors.surface,
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    title: title,
                    actions: [
                      PopupMenuButton<_LocationMenuAction>(
                        icon: const Icon(Icons.more_vert),
                        tooltip: l10n.locationsMoreOptions,
                        onSelected: (action) {
                          switch (action) {
                            case _LocationMenuAction.expandAll:
                              controller.expandAll();
                            case _LocationMenuAction.collapseAll:
                              controller.collapseAll();
                            case _LocationMenuAction.openTags:
                              context.push(Routes.locationsTags_);
                          }
                        },
                        itemBuilder: (_) => [
                          if (hasTree) ...[
                            _menuItem(
                              _LocationMenuAction.expandAll,
                              Icons.unfold_more,
                              l10n.locationsExpandAll,
                            ),
                            _menuItem(
                              _LocationMenuAction.collapseAll,
                              Icons.unfold_less,
                              l10n.locationsCollapseAll,
                            ),
                            const PopupMenuDivider(),
                          ],
                          _menuItem(
                            _LocationMenuAction.openTags,
                            Icons.sell_outlined,
                            l10n.navTags,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SliverToBoxAdapter(
                    child: Align(
                      alignment: AlignmentDirectional.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: _kMaxContentWidth,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: horizontalPadding,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Animated so the refresh bar doesn't jump the
                              // layout.
                              AnimatedSize(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                child: state.isRefreshing
                                    ? const Padding(
                                        padding: EdgeInsets.only(
                                          bottom: HoomiSpacing.md,
                                        ),
                                        child: LinearProgressIndicator(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(4),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                              const SizedBox(height: HoomiSpacing.sm),
                              if (hasTree) ...[
                                _SearchField(
                                  controller: _searchController,
                                  onChanged: (value) =>
                                      setState(() => _query = value),
                                  onClear: () {
                                    _searchController.clear();
                                    setState(() => _query = '');
                                  },
                                ),
                                const SizedBox(height: HoomiSpacing.md),
                                CatalogChips(
                                  itemTypes: _itemTypes,
                                  assignedModules: _assignedModules,
                                  onItemTypesChanged: (v) =>
                                      setState(() => _itemTypes = v),
                                  onAssignedModulesChanged: (v) =>
                                      setState(() => _assignedModules = v),
                                ),
                                const SizedBox(height: HoomiSpacing.md),
                              ],
                              LocationTreeSection(
                                state: state,
                                filteredTree: filteredTree,
                                searchQuery: _query,
                                onRefresh: controller.refresh,
                                onClearFilters: isFiltering
                                    ? _clearFilters
                                    : null,
                                onCreateLocation: canCreate
                                    ? () => LocationFormSheet.show(context)
                                    : null,
                              ),
                              // Keeps the last row clear of the FAB.
                              const SizedBox(height: 96),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  PopupMenuItem<_LocationMenuAction> _menuItem(
    _LocationMenuAction value,
    IconData icon,
    String label,
  ) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: HoomiSpacing.md),
          Flexible(child: Text(label)),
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
      key: const Key('locationsSearchField'),
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: l10n.locationsUiSearchHint,
        prefixIcon: const Icon(Icons.search),
        // Parent rebuilds on every change, so this stays in sync.
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: l10n.locationsUiClearSearch,
                icon: const Icon(Icons.close),
                onPressed: onClear,
              ),
      ),
    );
  }
}
