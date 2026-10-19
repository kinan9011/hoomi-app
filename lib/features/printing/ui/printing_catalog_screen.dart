import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_catalog_controller.dart';
import '../data/printing_filaments_controller.dart';
import '../data/printing_manufacturers_controller.dart';
import '../data/printing_repository.dart';
import '../data/printing_settings_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_catalog_bulk_result_dialog.dart';
import 'widgets/printing_catalog_filter_sheet.dart';
import 'widgets/printing_catalog_import_sheet.dart';
import 'widgets/printing_catalog_json_preview_sheet.dart';
import 'widgets/printing_filament_form_dialog.dart';
import 'widgets/printing_list_enums.dart';
import 'widgets/printing_number_input.dart';

class PrintingCatalogScreen extends ConsumerStatefulWidget {
  const PrintingCatalogScreen({super.key});

  @override
  ConsumerState<PrintingCatalogScreen> createState() =>
      _PrintingCatalogScreenState();
}

class _PrintingCatalogScreenState extends ConsumerState<PrintingCatalogScreen> {
  late final TextEditingController _searchController;
  final _searchFocusNode = FocusNode();
  PrintingViewMode _viewMode = PrintingViewMode.grid;
  bool _bulkImporting = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(printingCatalogControllerProvider).query,
    );
    _searchFocusNode.addListener(_onSearchFocusChanged);
    _loadUiPrefs();
  }

  void _onSearchFocusChanged() {
    setState(() {});
  }

  Future<void> _loadUiPrefs() async {
    final prefs = ref.read(serverPreferencesStoreProvider);
    final mode = await prefs.getString(Env.keyPrintingCatalogViewMode);
    if (!mounted) return;
    if (mode != null) {
      setState(() {
        _viewMode = PrintingViewMode.values.firstWhere(
          (e) => e.name == mode,
          orElse: () => PrintingViewMode.grid,
        );
      });
    }
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onSearchFocusChanged);
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<ExternalFilament> _getPreviewItems(PrintingCatalogState state) {
    var list = state.previewItems;
    final term = _searchController.text.trim().toLowerCase();
    if (term.isNotEmpty) {
      list = list
          .where(
            (i) =>
                i.name.toLowerCase().contains(term) ||
                i.material.toLowerCase().contains(term) ||
                i.manufacturer.toLowerCase().contains(term),
          )
          .toList();
    }
    if (state.filterMaterial != null && state.filterMaterial!.isNotEmpty) {
      list = list
          .where(
            (i) =>
                i.material.toLowerCase() == state.filterMaterial!.toLowerCase(),
          )
          .toList();
    }
    if (state.filterManufacturer != null &&
        state.filterManufacturer!.isNotEmpty) {
      list = list
          .where(
            (i) => i.manufacturer.toLowerCase().contains(
              state.filterManufacturer!.toLowerCase(),
            ),
          )
          .toList();
    }
    if (state.filterDiameter != null) {
      list = list.where((i) => i.diameter == state.filterDiameter).toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingCatalogControllerProvider);
    final controller = ref.read(printingCatalogControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final isDesktop = MediaQuery.of(context).size.width > 800;
    final contentMaxWidth = 1200.0;

    final items = state.isPreviewActive ? _getPreviewItems(state) : state.items;

    int activeFilterCount = 0;
    if (state.filterMaterial != null && state.filterMaterial!.isNotEmpty) {
      activeFilterCount++;
    }
    if (state.filterManufacturer != null &&
        state.filterManufacturer!.isNotEmpty) {
      activeFilterCount++;
    }
    if (state.filterDiameter != null) {
      activeFilterCount++;
    }

    final showFooter = state.totalPages > 1 || state.selectedCount > 0;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: state.isPreviewActive
            ? () => Future<void>.value()
            : controller.refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              floating: true,
              pinned: true,
              // Opaque: the theme app bar is transparent and list rows scroll
              // under this pinned bar.
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              titleSpacing: HoomiSpacing.md,
              title: Row(
                children: [
                  if (state.selectedCount > 0)
                    Flexible(
                      child: Text(
                        '${l10n.printingCatalogTitle} (${state.selectedCount})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  else ...[
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        focusNode: _searchFocusNode,
                        enabled: !state.isPreviewActive,
                        decoration: InputDecoration(
                          hintText: state.isPreviewActive
                              ? l10n.printingCatalogJsonPreviewSource
                              : l10n.printingCatalogSearchHint,
                          prefixIcon: const Icon(Icons.search_outlined),
                          suffixIcon:
                              _searchFocusNode.hasFocus ||
                                  _searchController.text.isNotEmpty
                              ? IconButton(
                                  tooltip: l10n.printingCatalogSearchClear,
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    if (_searchController.text.isNotEmpty) {
                                      _searchController.clear();
                                      controller.setSearchQuery('');
                                    } else {
                                      _searchFocusNode.unfocus();
                                    }
                                    setState(() {});
                                  },
                                )
                              : null,
                          filled: true,
                          fillColor: colors.surfaceAlt,
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusMd,
                            ),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: controller.setSearchQuery,
                      ),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOutCubic,
                      child: _searchFocusNode.hasFocus
                          ? const SizedBox(width: 0)
                          : SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const NeverScrollableScrollPhysics(),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(width: HoomiSpacing.xs),
                                  IconButton(
                                    icon: Badge(
                                      isLabelVisible: activeFilterCount > 0,
                                      label: Text('$activeFilterCount'),
                                      backgroundColor: colors.accent,
                                      textColor: colors.accentInk,
                                      child: const Icon(Icons.tune_outlined),
                                    ),
                                    tooltip: l10n.printingCatalogFilterTitle,
                                    onPressed: () => _showFilterSheet(context),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ],
                ],
              ),
              actions: [
                IconButton(
                  tooltip: l10n.printingCatalogJsonPreview,
                  icon: const Icon(Icons.cloud_download_outlined),
                  onPressed: () => _openJsonPreviewSheet(context),
                ),
                const SizedBox(width: HoomiSpacing.xs),
              ],
            ),
            if (state.isPreviewActive)
              SliverToBoxAdapter(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: contentMaxWidth),
                    child: _PreviewSourceBanner(
                      l10n: l10n,
                      sourceFormat: state.previewSourceFormat,
                      onBack: controller.resetPreview,
                    ),
                  ),
                ),
              ),
            // Controls row (view toggles, select all / clear)
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: contentMaxWidth),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      HoomiSpacing.md,
                      HoomiSpacing.sm,
                      HoomiSpacing.md,
                      0,
                    ),
                    child: Row(
                      children: [
                        SegmentedButton<PrintingViewMode>(
                          segments: [
                            ButtonSegment(
                              value: PrintingViewMode.list,
                              icon: const Icon(Icons.format_list_bulleted),
                              label: isDesktop
                                  ? Text(l10n.printingCatalogViewList)
                                  : null,
                            ),
                            ButtonSegment(
                              value: PrintingViewMode.grid,
                              icon: const Icon(Icons.grid_view_outlined),
                              label: isDesktop
                                  ? Text(l10n.printingCatalogViewGrid)
                                  : null,
                            ),
                            ButtonSegment(
                              value: PrintingViewMode.table,
                              icon: const Icon(Icons.table_chart_outlined),
                              label: isDesktop
                                  ? Text(l10n.printingCatalogViewTable)
                                  : null,
                            ),
                          ],
                          selected: {_viewMode},
                          onSelectionChanged: (s) {
                            setState(() => _viewMode = s.first);
                            ref
                                .read(serverPreferencesStoreProvider)
                                .setString(
                                  Env.keyPrintingCatalogViewMode,
                                  s.first.name,
                                );
                          },
                          showSelectedIcon: false,
                          style: const ButtonStyle(
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        // Flexible + ellipsis: next to the view toggle the
                        // German/Arabic label used to overflow the row.
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: state.selectedCount > 0
                                ? TextButton.icon(
                                    key: const ValueKey(
                                      'catalogClearSelection',
                                    ),
                                    onPressed: controller.clearSelection,
                                    icon: const Icon(Icons.clear_all, size: 18),
                                    label: Text(
                                      l10n.printingCatalogClearSelection,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  )
                                : TextButton.icon(
                                    key: const ValueKey('catalogSelectAll'),
                                    onPressed:
                                        controller.toggleVisibleSelection,
                                    icon: const Icon(
                                      Icons.select_all,
                                      size: 18,
                                    ),
                                    label: Text(
                                      l10n.printingCatalogSelectAll,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Active filters row
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: contentMaxWidth),
                  child: _buildActiveFiltersRow(
                    context,
                    l10n,
                    state,
                    controller,
                  ),
                ),
              ),
            ),
            // Body Content
            _buildCatalogBody(
              context,
              l10n,
              state,
              controller,
              items,
              isDesktop,
              contentMaxWidth,
            ),
            // Bottom Padding
            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        ),
      ),
      bottomNavigationBar: showFooter
          ? _PaginationFooter(
              state: state,
              controller: controller,
              l10n: l10n,
              importing: _bulkImporting,
              onBulkImport: () => _bulkImport(controller),
            )
          : null,
    );
  }

  Widget _buildActiveFiltersRow(
    BuildContext context,
    AppLocalizations l10n,
    PrintingCatalogState state,
    PrintingCatalogController controller,
  ) {
    final chips = <Widget>[];

    if (state.filterMaterial != null && state.filterMaterial!.isNotEmpty) {
      chips.add(
        InputChip(
          label: Text(
            '${l10n.printingCatalogFilterMaterial}: ${state.filterMaterial}',
          ),
          onDeleted: () => controller.setFilters(clearMaterial: true),
        ),
      );
    }
    if (state.filterManufacturer != null &&
        state.filterManufacturer!.isNotEmpty) {
      chips.add(
        InputChip(
          label: Text(
            '${l10n.printingCatalogFilterManufacturer}: ${state.filterManufacturer}',
          ),
          onDeleted: () => controller.setFilters(clearManufacturer: true),
        ),
      );
    }
    if (state.filterDiameter != null) {
      chips.add(
        InputChip(
          label: Text(
            '${l10n.printingCatalogFilterDiameter}: ${printingNum(context, state.filterDiameter!)}',
          ),
          onDeleted: () => controller.setFilters(clearDiameter: true),
        ),
      );
    }

    if (chips.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.md,
        0,
      ),
      child: Wrap(
        spacing: HoomiSpacing.xs,
        runSpacing: HoomiSpacing.xs,
        children: chips,
      ),
    );
  }

  Widget _buildCatalogBody(
    BuildContext context,
    AppLocalizations l10n,
    PrintingCatalogState state,
    PrintingCatalogController controller,
    List<ExternalFilament> items,
    bool isDesktop,
    double contentMaxWidth,
  ) {
    final settings = ref.watch(printingSettingsControllerProvider).settings;
    final externalEnabled = settings?.externalCatalogEnabled ?? false;

    if (!externalEnabled && !state.isPreviewActive) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentMaxWidth),
            child: Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.xl2),
              child: EmptyStateView(
                icon: Icons.cloud_off_outlined,
                title: l10n.printingCatalogDisabledTitle,
                subtitle: l10n.printingCatalogDisabledBody,
                action: FilledButton.icon(
                  key: const ValueKey('catalogEnableInSettings'),
                  icon: const Icon(Icons.settings_outlined),
                  label: Text(l10n.printingCatalogDisabledEnable),
                  onPressed: () => context.push(Routes.printingSettings_),
                ),
              ),
            ),
          ),
        ),
      );
    }

    if (state.status == PrintingCatalogStatus.loading && items.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentMaxWidth),
            child: Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.xl2),
              child: LoadingView(message: l10n.printingCatalogLoading),
            ),
          ),
        ),
      );
    }

    if (state.status == PrintingCatalogStatus.failure && items.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentMaxWidth),
            child: Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.xl2),
              child: ErrorView(
                // Raw exception text is not user-facing; the message already
                // tells the user what to do.
                message: l10n.printingCatalogError,
                retryLabel: l10n.retry,
                onRetry: controller.refresh,
              ),
            ),
          ),
        ),
      );
    }

    if (items.isEmpty) {
      // Filters alone used to show the "catalog is empty" copy with a
      // refresh button that could never help; offer to clear them instead.
      final hasFilters =
          (state.filterMaterial?.isNotEmpty ?? false) ||
          (state.filterManufacturer?.isNotEmpty ?? false) ||
          state.filterDiameter != null;
      final filtered = state.query.isNotEmpty || hasFilters;
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentMaxWidth),
            child: Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.xl2),
              child: EmptyStateView(
                icon: Icons.inventory_2_outlined,
                title: filtered
                    ? l10n.printingCatalogEmptyFilterTitle
                    : l10n.printingCatalogEmptyInitialTitle,
                subtitle: state.query.isNotEmpty
                    ? l10n.printingCatalogEmptyFilterBody(state.query)
                    : hasFilters
                    ? l10n.printingCatalogEmptyFiltersBody
                    : l10n.printingCatalogEmptyInitialBody,
                action: hasFilters
                    ? FilledButton.icon(
                        onPressed: () => controller.setFilters(
                          clearMaterial: true,
                          clearManufacturer: true,
                          clearDiameter: true,
                        ),
                        icon: const Icon(Icons.filter_alt_off_outlined),
                        label: Text(l10n.printingCatalogFilterClear),
                      )
                    : FilledButton.icon(
                        onPressed: controller.refresh,
                        icon: const Icon(Icons.refresh),
                        label: Text(l10n.printingCatalogRefreshSemantic),
                      ),
              ),
            ),
          ),
        ),
      );
    }

    return _buildViews(
      context,
      l10n,
      items,
      state,
      controller,
      isDesktop,
      contentMaxWidth,
    );
  }

  Widget _buildViews(
    BuildContext context,
    AppLocalizations l10n,
    List<ExternalFilament> items,
    PrintingCatalogState state,
    PrintingCatalogController controller,
    bool isDesktop,
    double contentMaxWidth,
  ) {
    if (_viewMode == PrintingViewMode.table) {
      return SliverToBoxAdapter(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentMaxWidth),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: _CatalogTableView(
                items: items,
                selectedIds: state.selected.keys.toSet(),
                onToggleSelected: (item) => controller.toggleSelection(item),
                onTap: (item) => _openImport(context, item),
              ),
            ),
          ),
        ),
      );
    }

    if (_viewMode == PrintingViewMode.grid) {
      final crossAxisCount = isDesktop ? 4 : 2;
      return SliverPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.md,
        ),
        sliver: SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            // Height follows text scale so large fonts don't overflow.
            mainAxisExtent: 64 + MediaQuery.textScalerOf(context).scale(116),
            crossAxisSpacing: HoomiSpacing.sm,
            mainAxisSpacing: HoomiSpacing.sm,
          ),
          delegate: SliverChildBuilderDelegate(
            (_, i) => _CatalogGridCard(
              item: items[i],
              selected: state.isSelected(items[i].id),
              onSelected: () => controller.toggleSelection(items[i]),
              onTap: () => _openImport(context, items[i]),
            ),
            childCount: items.length,
          ),
        ),
      );
    }

    // Default: List view
    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.md,
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (_, i) => Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: _CatalogListRow(
              item: items[i],
              selected: state.isSelected(items[i].id),
              onSelected: () => controller.toggleSelection(items[i]),
              onTap: () => _openImport(context, items[i]),
            ),
          ),
          childCount: items.length,
        ),
      ),
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(printingCatalogControllerProvider);
    final controller = ref.read(printingCatalogControllerProvider.notifier);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingCatalogFilterSheet(
        initialMaterial: state.filterMaterial,
        initialManufacturer: state.filterManufacturer,
        initialDiameter: state.filterDiameter,
        onApply: ({material, manufacturer, diameter}) {
          controller.setFilters(
            filterMaterial: material,
            clearMaterial: material == null,
            filterManufacturer: manufacturer,
            clearManufacturer: manufacturer == null,
            filterDiameter: diameter,
            clearDiameter: diameter == null,
          );
        },
      ),
    );
  }

  Future<void> _openJsonPreviewSheet(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(printingCatalogControllerProvider.notifier);
    final repo = ref.read(printingRepositoryProvider);
    bool busy = false;
    Object? lastError;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheet) => PrintingCatalogJsonPreviewSheet(
          isSubmitting: busy,
          error: lastError,
          onSubmit: (url) async {
            // The user can close the sheet mid-request; never setState on a
            // disposed StatefulBuilder.
            void update(VoidCallback fn) {
              if (sheetContext.mounted) setSheet(fn);
            }

            update(() {
              busy = true;
              lastError = null;
            });
            try {
              final preview = await repo.previewExternalJson(url);
              final mapped = preview.items
                  .map(
                    (c) => ExternalFilament(
                      id: c.externalId,
                      name: c.name,
                      manufacturer: c.manufacturerName,
                      material: c.material,
                      density: c.density,
                      diameter: c.diameter,
                      colors: c.colors,
                    ),
                  )
                  .toList();

              controller.setPreviewItems(
                mapped,
                sourceFormat: preview.sourceFormat,
              );
              // The preview banner on the screen confirms the switch.
              if (sheetContext.mounted) Navigator.of(sheetContext).pop();
            } on AppException catch (e) {
              update(() {
                busy = false;
                lastError = e.message;
              });
            } catch (_) {
              update(() {
                busy = false;
                lastError = l10n.commonActionFailed;
              });
            }
          },
        ),
      ),
    );
  }

  Future<void> _bulkImport(PrintingCatalogController controller) async {
    final l10n = AppLocalizations.of(context)!;
    final selected = controller.current.selected.values.toList();
    if (_bulkImporting || selected.isEmpty || selected.length > 100) return;
    setState(() => _bulkImporting = true);
    try {
      final result = await ref
          .read(printingRepositoryProvider)
          .bulkImportCatalog(
            selected
                .map(
                  (item) => CatalogCandidate(
                    // Same key the single import uses (upstream SKU), so the
                    // backend's "already imported" check matches either path.
                    externalId: (item.externalId?.isNotEmpty ?? false)
                        ? item.externalId!
                        : item.id,
                    manufacturerExternalId: item.manufacturer,
                    manufacturerName: item.manufacturer,
                    name: item.name,
                    material: item.material,
                    density: item.density ?? 1.24,
                    diameter: item.diameter ?? 1.75,
                    colorName: item.name,
                    colors: item.colors.isEmpty
                        ? (item.colorHex == null ? const [] : [item.colorHex!])
                        : item.colors,
                    sourceId: item.sourceId,
                  ),
                )
                .toList(),
          );

      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (_) => PrintingCatalogBulkResultDialog(result: result),
      );

      final importedIds = result.imported.map((e) => e.externalId).toList();
      if (importedIds.isNotEmpty) {
        controller.pruneSelection(importedIds);
      } else {
        controller.clearSelection();
      }

      await ref.read(printingFilamentsControllerProvider.notifier).refresh();
      await ref
          .read(printingManufacturersControllerProvider.notifier)
          .refresh();
      if (controller.current.isPreviewActive) {
        controller.resetPreview();
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.printingCatalogBulkImportFailed(
              error is AppException ? error.message : l10n.commonActionFailed,
            ),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _bulkImporting = false);
    }
  }

  Future<void> _openImport(BuildContext context, ExternalFilament item) async {
    final result = await showPrintingCatalogImportSheet(context, item);
    if (result == null || !mounted) return;

    await ref.read(printingFilamentsControllerProvider.notifier).refresh();
    if (!mounted) return;

    final l10n = AppLocalizations.of(this.context)!;
    final messenger = ScaffoldMessenger.of(this.context);
    // go() disposes this screen, so `mounted` is false by the next frame and
    // the edit dialog never opened. Host it on the root navigator instead.
    final rootNavigator = Navigator.of(this.context, rootNavigator: true);
    this.context.go(Routes.printingMaterials_);

    if (result.imported) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            l10n.printingImportSuccessSnackbar(result.filament.name),
          ),
        ),
      );
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!rootNavigator.mounted) return;
      showDialog<void>(
        context: rootNavigator.context,
        builder: (_) => PrintingFilamentFormDialog(existing: result.filament),
      );
    });
  }
}

/// First catalog color, or null when absent/malformed.
Color? _catalogColor(ExternalFilament item) {
  final hex =
      item.colorHex ?? (item.colors.isNotEmpty ? item.colors.first : null);
  if (hex == null || hex.isEmpty) return null;
  final clean = hex.replaceFirst('#', '');
  final value = int.tryParse(clean.length == 6 ? 'ff$clean' : clean, radix: 16);
  return value == null ? null : Color(value);
}

String _density(BuildContext context, ExternalFilament item) =>
    item.density == null ? '—' : '${printingNum(context, item.density!)} g/cm³';

String _diameter(BuildContext context, ExternalFilament item) =>
    item.diameter == null ? '—' : '${printingNum(context, item.diameter!)} mm';

/// Density + diameter, wrapping instead of overflowing on narrow cards.
class _CatalogSpecs extends StatelessWidget {
  const _CatalogSpecs({required this.item});

  final ExternalFilament item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final style = theme.textTheme.bodySmall?.copyWith(
      color: colors.inkMuted,
      fontSize: 11,
    );
    Widget spec(IconData icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: colors.inkMuted),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(
          child: Text(text, style: style, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
    return Wrap(
      spacing: HoomiSpacing.md,
      runSpacing: HoomiSpacing.xs,
      children: [
        spec(Icons.scale_outlined, _density(context, item)),
        spec(Icons.straighten_outlined, _diameter(context, item)),
      ],
    );
  }
}

class _CatalogSwatch extends StatelessWidget {
  const _CatalogSwatch({required this.item, required this.size});

  final ExternalFilament item;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _catalogColor(item) ?? colors.surfaceAlt,
        shape: BoxShape.circle,
        border: Border.all(color: colors.hairline, width: 1.5),
      ),
    );
  }
}

class _PreviewSourceBanner extends StatelessWidget {
  const _PreviewSourceBanner({
    required this.l10n,
    required this.sourceFormat,
    required this.onBack,
  });

  final AppLocalizations l10n;
  final String sourceFormat;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      margin: const EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.md,
        0,
      ),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      // Wrap: the long "back" label drops to its own line on phones instead
      // of squeezing the source text to a few letters per line.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_outlined, size: 18, color: colors.inkMuted),
              const SizedBox(width: HoomiSpacing.xs),
              Flexible(
                child: Text(
                  '${l10n.printingCatalogJsonPreviewSource}'
                  '${sourceFormat.isNotEmpty ? ' · $sourceFormat' : ''}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
          TextButton.icon(
            key: const ValueKey('catalogPreviewBack'),
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back, size: 16),
            label: Text(l10n.printingCatalogJsonPreviewBack),
          ),
        ],
      ),
    );
  }
}

class _CatalogListRow extends StatelessWidget {
  const _CatalogListRow({
    required this.item,
    required this.selected,
    required this.onSelected,
    required this.onTap,
  });

  final ExternalFilament item;
  final bool selected;
  final VoidCallback onSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          Checkbox(value: selected, onChanged: (_) => onSelected()),
          const SizedBox(width: HoomiSpacing.xs),
          _CatalogSwatch(item: item, size: 32),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    '${item.manufacturer} · ${item.material}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  _CatalogSpecs(item: item),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
            child: Icon(Icons.chevron_right, color: colors.inkMuted),
          ),
        ],
      ),
    );
  }
}

class _CatalogGridCard extends StatelessWidget {
  const _CatalogGridCard({
    required this.item,
    required this.selected,
    required this.onSelected,
    required this.onTap,
  });

  final ExternalFilament item;
  final bool selected;
  final VoidCallback onSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      onTap: onTap,
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.xs,
        HoomiSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Checkbox lives in the header row (not a Positioned overlay) so
          // it never covers the material label, in LTR or RTL.
          Row(
            children: [
              _CatalogSwatch(item: item, size: 24),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  item.material,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Checkbox(value: selected, onChanged: (_) => onSelected()),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ),
                  Text(
                    item.manufacturer,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  _CatalogSpecs(item: item),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CatalogTableView extends StatelessWidget {
  const _CatalogTableView({
    required this.items,
    required this.selectedIds,
    required this.onToggleSelected,
    required this.onTap,
  });

  final List<ExternalFilament> items;
  final Set<String> selectedIds;
  final void Function(ExternalFilament item) onToggleSelected;
  final void Function(ExternalFilament item) onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        showCheckboxColumn: false,
        headingRowColor: WidgetStateProperty.all(colors.surfaceAlt),
        headingTextStyle: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: colors.ink,
        ),
        dataTextStyle: theme.textTheme.bodyMedium?.copyWith(color: colors.ink),
        dataRowColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.accentSoft.withValues(alpha: 0.15);
          }
          return colors.surface;
        }),
        columns: [
          DataColumn(
            label: Padding(
              padding: const EdgeInsetsDirectional.only(start: HoomiSpacing.md),
              child: Text(l10n.printingFilamentName),
            ),
          ),
          DataColumn(label: Text(l10n.printingFilamentMaterial)),
          DataColumn(label: Text(l10n.printingFilamentManufacturer)),
          DataColumn(label: Text(l10n.printingFilamentDensity), numeric: true),
          DataColumn(label: Text(l10n.printingFilamentDiameter), numeric: true),
        ],
        rows: items.map((item) {
          final isSelected = selectedIds.contains(item.id);
          return DataRow(
            selected: isSelected,
            // Row tap opens the import sheet like list/grid; the checkbox
            // handles selection (the row used to only toggle selection, so
            // a single import was unreachable from the table).
            onSelectChanged: (_) => onTap(item),
            cells: [
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: isSelected,
                      onChanged: (_) => onToggleSelected(item),
                    ),
                    _CatalogSwatch(item: item, size: 16),
                    const SizedBox(width: HoomiSpacing.sm),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 250),
                      child: Text(
                        item.name,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              DataCell(Text(item.material)),
              DataCell(Text(item.manufacturer)),
              DataCell(
                Text(
                  item.density == null
                      ? '—'
                      : printingNum(context, item.density!),
                ),
              ),
              DataCell(
                Text(
                  item.diameter == null
                      ? '—'
                      : printingNum(context, item.diameter!),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _PaginationFooter extends StatelessWidget {
  const _PaginationFooter({
    required this.state,
    required this.controller,
    required this.l10n,
    required this.importing,
    required this.onBulkImport,
  });

  final PrintingCatalogState state;
  final PrintingCatalogController controller;
  final AppLocalizations l10n;
  final bool importing;
  final VoidCallback onBulkImport;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final selection = state.selectedCount > 0
        ? Wrap(
            spacing: HoomiSpacing.md,
            runSpacing: HoomiSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                l10n.printingCatalogSelectedCount(state.selectedCount),
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              FilledButton.icon(
                onPressed: state.isOverSelectionCap || importing
                    ? null
                    : onBulkImport,
                icon: importing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.download),
                label: Text(l10n.printingCatalogBulkImport),
              ),
              // The disabled button used to give no reason.
              if (state.isOverSelectionCap)
                Text(
                  l10n.printingCatalogSelectionCapHint(100),
                  style: textTheme.bodySmall?.copyWith(color: colors.danger),
                ),
            ],
          )
        : null;
    final pagination = state.totalPages > 1
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: l10n.printingCatalogPaginationPrev,
                onPressed: state.page <= 1
                    ? null
                    : () => controller.goToPage(state.page - 1),
                icon: const Icon(Icons.chevron_left),
              ),
              Flexible(
                child: Text(
                  l10n.printingCatalogPageIndicator(
                    state.page,
                    state.totalPages,
                  ),
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium,
                ),
              ),
              IconButton(
                tooltip: l10n.printingCatalogPaginationNext,
                onPressed: state.page >= state.totalPages
                    ? null
                    : () => controller.goToPage(state.page + 1),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          )
        : null;

    // Material + Wrap instead of a fixed-height BottomAppBar Row: selection
    // and pagination used to overflow side by side on phones.
    return Material(
      elevation: 3,
      color: colors.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Center(
            // heightFactor 1: a plain Center would take the whole screen
            // height inside bottomNavigationBar.
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: HoomiSpacing.xs,
                children: [?selection, ?pagination],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
