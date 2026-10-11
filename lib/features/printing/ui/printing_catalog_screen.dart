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
              titleSpacing: HoomiSpacing.md,
              title: Row(
                children: [
                  if (state.selectedCount > 0)
                    Text(
                      '${l10n.printingCatalogTitle} (${state.selectedCount})',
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
                                  Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.tune_outlined),
                                        tooltip:
                                            l10n.printingCatalogFilterTitle,
                                        onPressed: () =>
                                            _showFilterSheet(context),
                                      ),
                                      if (activeFilterCount > 0)
                                        Positioned(
                                          top: 4,
                                          right: 4,
                                          child: Container(
                                            width: 16,
                                            height: 16,
                                            decoration: BoxDecoration(
                                              color: colors.accent,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: Text(
                                                '$activeFilterCount',
                                                style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w700,
                                                  color: colors.accentInk,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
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
                        const Spacer(),
                        if (state.selectedCount > 0) ...[
                          TextButton.icon(
                            key: const ValueKey('catalogClearSelection'),
                            onPressed: controller.clearSelection,
                            icon: const Icon(Icons.clear_all, size: 18),
                            label: Text(l10n.printingCatalogClearSelection),
                          ),
                        ] else ...[
                          TextButton.icon(
                            key: const ValueKey('catalogSelectAll'),
                            onPressed: controller.toggleVisibleSelection,
                            icon: const Icon(Icons.select_all, size: 18),
                            label: Text(l10n.printingCatalogSelectAll),
                          ),
                        ],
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
              onBulkImport: () => _bulkImport(controller),
              isDesktop: isDesktop,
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
            '${l10n.printingCatalogFilterDiameter}: ${state.filterDiameter} mm',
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
                message: "${l10n.printingCatalogError}: ${state.error}",
                retryLabel: l10n.retry,
                onRetry: controller.refresh,
              ),
            ),
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: contentMaxWidth),
            child: Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.xl2),
              child: EmptyStateView(
                icon: Icons.inventory_2_outlined,
                title: state.query.isEmpty
                    ? l10n.printingCatalogEmptyInitialTitle
                    : l10n.printingCatalogEmptyFilterTitle,
                subtitle: state.query.isEmpty
                    ? l10n.printingCatalogEmptyInitialBody
                    : l10n.printingCatalogEmptyFilterBody(state.query),
                action: FilledButton.icon(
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
            mainAxisExtent: 170,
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
            setSheet(() {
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
              if (sheetContext.mounted) Navigator.of(sheetContext).pop();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.printingCatalogJsonPreviewSource),
                  ),
                );
              }
            } on AppException catch (e) {
              setSheet(() {
                busy = false;
                lastError = e.message;
              });
            } catch (e) {
              setSheet(() {
                busy = false;
                lastError = e.toString();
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
    if (selected.isEmpty || selected.length > 100) return;
    try {
      final result = await ref
          .read(printingRepositoryProvider)
          .bulkImportCatalog(
            selected
                .map(
                  (item) => CatalogCandidate(
                    externalId: item.id,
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
          content: Text(l10n.printingCatalogBulkImportFailed(error.toString())),
        ),
      );
    }
  }

  Future<void> _openImport(BuildContext context, ExternalFilament item) async {
    final result = await showPrintingCatalogImportSheet(context, item);
    if (result == null || !mounted) return;

    await ref.read(printingFilamentsControllerProvider.notifier).refresh();
    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;
    context.go(Routes.printingMaterials_);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.printingImportSuccessSnackbar(result.name))),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        showDialog<void>(
          context: context,
          builder: (_) => PrintingFilamentFormDialog(existing: result),
        );
      }
    });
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
      child: Row(
        children: [
          Icon(Icons.cloud_outlined, size: 18, color: colors.inkMuted),
          const SizedBox(width: HoomiSpacing.xs),
          Expanded(
            child: Text(
              '${l10n.printingCatalogJsonPreviewSource}'
              '${sourceFormat.isNotEmpty ? ' · $sourceFormat' : ''}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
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
    final density = item.density == null
        ? '—'
        : '${item.density!.toStringAsFixed(2)} g/cm³';
    final diameter = item.diameter == null
        ? '—'
        : '${item.diameter!.toStringAsFixed(2)} mm';

    final filamentColor =
        _parseHex(
          item.colorHex ??
              (item.colors.isNotEmpty == true ? item.colors.first : null),
        ) ??
        colors.surfaceAlt;

    return HoomiCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          Checkbox(value: selected, onChanged: (_) => onSelected()),
          const SizedBox(width: HoomiSpacing.xs),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: filamentColor,
              shape: BoxShape.circle,
              border: Border.all(color: colors.hairline, width: 1.5),
            ),
          ),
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
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Row(
                    children: [
                      Icon(
                        Icons.scale_outlined,
                        size: 12,
                        color: colors.inkMuted,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        density,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.md),
                      Icon(
                        Icons.straighten_outlined,
                        size: 12,
                        color: colors.inkMuted,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        diameter,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.chevron_right, color: colors.inkMuted),
            onPressed: onTap,
          ),
        ],
      ),
    );
  }

  Color? _parseHex(String? hexStr) {
    if (hexStr == null || hexStr.isEmpty) return null;
    final buffer = StringBuffer();
    if (hexStr.length == 6 || hexStr.length == 7) {
      buffer.write('ff');
    }
    buffer.write(hexStr.replaceFirst('#', ''));
    try {
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return null;
    }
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
    final density = item.density == null
        ? '—'
        : '${item.density!.toStringAsFixed(2)} g/cm³';
    final diameter = item.diameter == null
        ? '—'
        : '${item.diameter!.toStringAsFixed(2)} mm';

    final filamentColor =
        _parseHex(
          item.colorHex ??
              (item.colors.isNotEmpty == true ? item.colors.first : null),
        ) ??
        colors.surfaceAlt;

    return HoomiCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: filamentColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.hairline, width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Text(
                        item.material,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.inkMuted,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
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
                Row(
                  children: [
                    Icon(
                      Icons.scale_outlined,
                      size: 12,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      density,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                        fontSize: 10,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.straighten_outlined,
                      size: 12,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      diameter,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: Checkbox(
              value: selected,
              onChanged: (_) => onSelected(),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
    );
  }

  Color? _parseHex(String? hexStr) {
    if (hexStr == null || hexStr.isEmpty) return null;
    final buffer = StringBuffer();
    if (hexStr.length == 6 || hexStr.length == 7) {
      buffer.write('ff');
    }
    buffer.write(hexStr.replaceFirst('#', ''));
    try {
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return null;
    }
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
            label: Row(
              children: [
                const SizedBox(width: HoomiSpacing.md),
                Text(l10n.printingFilamentName),
              ],
            ),
          ),
          DataColumn(label: Text(l10n.printingFilamentMaterial)),
          const DataColumn(label: Text('Manufacturer')),
          const DataColumn(label: Text('Density')),
          const DataColumn(label: Text('Diameter')),
        ],
        rows: items.map((item) {
          final isSelected = selectedIds.contains(item.id);
          final density = item.density == null
              ? '—'
              : '${item.density!.toStringAsFixed(2)} g/cm³';
          final diameter = item.diameter == null
              ? '—'
              : '${item.diameter!.toStringAsFixed(2)} mm';

          return DataRow(
            selected: isSelected,
            onSelectChanged: (_) => onToggleSelected(item),
            cells: [
              DataCell(
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: isSelected,
                      onChanged: (_) => onToggleSelected(item),
                    ),
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color:
                            _parseHex(
                              item.colorHex ??
                                  (item.colors.isNotEmpty == true
                                      ? item.colors.first
                                      : null),
                            ) ??
                            colors.surfaceAlt,
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.hairline),
                      ),
                    ),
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
              DataCell(Text(density)),
              DataCell(Text(diameter)),
            ],
          );
        }).toList(),
      ),
    );
  }

  Color? _parseHex(String? hexStr) {
    if (hexStr == null || hexStr.isEmpty) return null;
    final buffer = StringBuffer();
    if (hexStr.length == 6 || hexStr.length == 7) {
      buffer.write('ff');
    }
    buffer.write(hexStr.replaceFirst('#', ''));
    try {
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return null;
    }
  }
}

class _PaginationFooter extends StatelessWidget {
  const _PaginationFooter({
    required this.state,
    required this.controller,
    required this.l10n,
    required this.onBulkImport,
    required this.isDesktop,
  });

  final PrintingCatalogState state;
  final PrintingCatalogController controller;
  final AppLocalizations l10n;
  final VoidCallback onBulkImport;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Row(
            children: [
              if (state.selectedCount > 0) ...[
                Text(
                  l10n.printingCatalogSelectedCount(state.selectedCount),
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: HoomiSpacing.md),
                FilledButton.icon(
                  onPressed: state.isOverSelectionCap ? null : onBulkImport,
                  icon: const Icon(Icons.download),
                  label: Text(l10n.printingCatalogBulkImport),
                ),
              ] else if (isDesktop) ...[
                const Spacer(),
              ],

              if (!isDesktop && state.selectedCount > 0) const Spacer(),

              if (state.totalPages > 1) ...[
                if (isDesktop && state.selectedCount == 0) const Spacer(),
                if (isDesktop && state.selectedCount > 0) const Spacer(),

                IconButton(
                  tooltip: l10n.printingCatalogPaginationPrev,
                  onPressed: state.page <= 1
                      ? null
                      : () => controller.goToPage(state.page - 1),
                  icon: const Icon(Icons.chevron_left),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.sm,
                  ),
                  child: Text(
                    l10n.printingCatalogPageIndicator(
                      state.page,
                      state.totalPages,
                    ),
                    style: Theme.of(context).textTheme.bodyMedium,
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
            ],
          ),
        ),
      ),
    );
  }
}
