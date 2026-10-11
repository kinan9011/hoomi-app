import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
import 'widgets/location_tree_section.dart';
import '../../../core/routing/adaptive_shell.dart';

enum _LocationMenuAction { expandAll, collapseAll, openTags }

class LocationsScreen extends ConsumerStatefulWidget {
  const LocationsScreen({super.key, this.openCreate = false});

  /// Opens the create-location sheet on first frame (quick-create entry).
  final bool openCreate;

  @override
  ConsumerState<LocationsScreen> createState() => _LocationsScreenState();
}

class _LocationsScreenState extends ConsumerState<LocationsScreen> {
  List<String> _itemTypes = const <String>[];
  List<String> _assignedModules = const <String>[];

  @override
  void initState() {
    super.initState();
    if (widget.openCreate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showLocationSheet(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(taxonomyControllerProvider.notifier);

    // Listen for background transient errors (when tree is NOT empty but refresh fails)
    ref.listen<TaxonomyState>(taxonomyControllerProvider, (previous, next) {
      if (previous?.locationsStatus != TaxonomyLoadStatus.failure &&
          next.locationsStatus == TaxonomyLoadStatus.failure &&
          next.locationTree.isNotEmpty) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(l10n.locationsRefreshError),
              behavior: SnackBarBehavior.floating,
              action: SnackBarAction(
                label: l10n.commonRetry,
                onPressed: controller.refresh,
              ),
            ),
          );
      }
    });

    final showFullScreenLoading =
        state.locationsStatus == TaxonomyLoadStatus.loading &&
        state.locationTree.isEmpty;

    if (showFullScreenLoading) {
      return Scaffold(
        appBar: AppBar(leading: shellLeading(context)),
        body: SafeArea(
          child: LoadingView(
            message: l10n.locationsLoading,
            semanticsLabel: l10n.locationsLoading,
          ),
        ),
      );
    }

    final showFullScreenError =
        state.locationsStatus == TaxonomyLoadStatus.failure &&
        state.locationTree.isEmpty;

    if (showFullScreenError) {
      return Scaffold(
        appBar: AppBar(leading: shellLeading(context)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.locationsLoadErrorFull,
            retryLabel: l10n.locationsReload,
            onRetry: controller.load,
          ),
        ),
      );
    }

    final filteredTree = filterLocationTree(
      state.locationTree,
      itemTypes: _itemTypes,
      assignedModules: _assignedModules,
    );
    final isFiltering = _itemTypes.isNotEmpty || _assignedModules.isNotEmpty;

    return Scaffold(
      backgroundColor: colors.surface,
      // Added a FAB for better discoverability of the primary action
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: () => _showLocationSheet(context),
        tooltip: l10n.locationsAddTooltip,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final horizontalPadding = switch (breakpoint) {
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
                    title: Text(
                      l10n.locationsModule,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: colors.ink,
                      ),
                    ),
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
                              context.push('/locations/tags');
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: _LocationMenuAction.expandAll,
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.unfold_more),
                              title: Text(l10n.locationsExpandAll),
                            ),
                          ),
                          PopupMenuItem(
                            value: _LocationMenuAction.collapseAll,
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.unfold_less),
                              title: Text(l10n.locationsCollapseAll),
                            ),
                          ),
                          const PopupMenuDivider(),
                          PopupMenuItem(
                            value: _LocationMenuAction.openTags,
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.sell_outlined),
                              title: const Text('Tags'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SliverToBoxAdapter(
                    child: Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Smooth animated transition for the loading bar to prevent layout jumps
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
                          const SizedBox(height: HoomiSpacing.lg),
                          if (state.locationTree.isNotEmpty)
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: horizontalPadding,
                              ),
                              child: CatalogChips(
                                itemTypes: _itemTypes,
                                assignedModules: _assignedModules,
                                onItemTypesChanged: (v) =>
                                    setState(() => _itemTypes = v),
                                onAssignedModulesChanged: (v) =>
                                    setState(() => _assignedModules = v),
                              ),
                            ),
                          if (state.locationTree.isNotEmpty)
                            const SizedBox(height: HoomiSpacing.md),
                          if (isFiltering && filteredTree.isEmpty)
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: horizontalPadding,
                              ),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton.icon(
                                  onPressed: () => setState(() {
                                    _itemTypes = const <String>[];
                                    _assignedModules = const <String>[];
                                  }),
                                  icon: const Icon(Icons.clear, size: 18),
                                  label: Text(l10n.itemsClearAllFilters),
                                ),
                              ),
                            ),
                          LocationTreeSection(
                            state: state,
                            filteredTree: filteredTree,
                            onRefresh: controller.refresh,
                            onCreateLocation: () => _showLocationSheet(context),
                          ),
                        ],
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

  Future<void> _showLocationSheet(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      // IMPORTANT: Prevents the sheet from hiding behind system notches (iOS/Android)
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (context) => const LocationFormSheet(),
    );
  }
}
