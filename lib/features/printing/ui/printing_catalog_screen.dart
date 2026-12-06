import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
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
  PrintingViewMode _viewMode = PrintingViewMode.grid;
  bool _bulkImporting = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(printingCatalogControllerProvider).query,
    );
    _loadUiPrefs();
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

    final isDesktop = MediaQuery.of(context).size.width > 800;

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
    final externalEnabled =
        ref
            .watch(printingSettingsControllerProvider)
            .settings
            ?.externalCatalogEnabled ??
        false;
    final browsing = externalEnabled || state.isPreviewActive;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(
          context,
          title: state.selectedCount > 0
              ? '${l10n.printingCatalogTitle} (${state.selectedCount})'
              : null,
          actions: [
            HIconButton(
              icon: Icons.tune_rounded,
              label: l10n.printingCatalogFilterTitle,
              badgeCount: activeFilterCount,
              onPressed: () => _showFilterSheet(context),
            ),
            HIconButton(
              icon: Icons.cloud_download_outlined,
              label: l10n.printingCatalogJsonPreview,
              onPressed: () => _openJsonPreviewSheet(context),
            ),
          ],
        ),
        onRefresh: state.isPreviewActive
            ? () => Future<void>.value()
            : controller.refresh,
        children: [
          BigTitle(
            title: l10n.printingCatalogTitle,
            subtitle: browsing && !state.isPreviewActive && items.isNotEmpty
                ? l10n.printingCatalogCount(state.total)
                : null,
            module: HoomiModule.printing,
          ),
          if (browsing) ...[
            // The preview filters locally; the official catalog is searched
            // on the server, so the field stays off while previewing.
            IgnorePointer(
              ignoring: state.isPreviewActive,
              child: Opacity(
                opacity: state.isPreviewActive ? 0.55 : 1,
                child: HField(
                  controller: _searchController,
                  hint: state.isPreviewActive
                      ? l10n.printingCatalogJsonPreviewSource
                      : l10n.printingCatalogSearchHint,
                  icon: Icons.search_rounded,
                  onChanged: controller.setSearchQuery,
                ),
              ),
            ),
            if (state.isPreviewActive)
              _PreviewSourceBanner(
                l10n: l10n,
                sourceFormat: state.previewSourceFormat,
                onBack: controller.resetPreview,
              ),
            _buildControlsRow(l10n, state, controller, isDesktop),
            _buildActiveFiltersRow(context, l10n, state, controller),
          ],
          ..._buildCatalogBody(
            context,
            l10n,
            state,
            controller,
            items,
            isDesktop,
          ),
        ],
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

  /// View toggle and select all / clear selection.
  Widget _buildControlsRow(
    AppLocalizations l10n,
    PrintingCatalogState state,
    PrintingCatalogController controller,
    bool isDesktop,
  ) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 12, bottom: 8),
      child: Row(
        children: [
          HoomiViewToggle<PrintingViewMode>(
            showLabels: isDesktop,
            selected: _viewMode,
            onChanged: (mode) {
              setState(() => _viewMode = mode);
              ref
                  .read(serverPreferencesStoreProvider)
                  .setString(Env.keyPrintingCatalogViewMode, mode.name);
            },
            options: [
              HoomiViewOption(
                value: PrintingViewMode.list,
                icon: Icons.format_list_bulleted,
                label: l10n.printingCatalogViewList,
              ),
              HoomiViewOption(
                value: PrintingViewMode.grid,
                icon: Icons.grid_view_outlined,
                label: l10n.printingCatalogViewGrid,
              ),
              HoomiViewOption(
                value: PrintingViewMode.table,
                icon: Icons.table_chart_outlined,
                label: l10n.printingCatalogViewTable,
              ),
            ],
          ),
          const SizedBox(width: HoomiSpacing.sm),
          // Flexible + ellipsis: next to the view toggle the German/Arabic
          // label used to overflow the row.
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: state.selectedCount > 0
                  ? HButton.ghost(
                      key: const ValueKey('catalogClearSelection'),
                      small: true,
                      icon: Icons.clear_all,
                      label: l10n.printingCatalogClearSelection,
                      onPressed: controller.clearSelection,
                    )
                  : HButton.ghost(
                      key: const ValueKey('catalogSelectAll'),
                      small: true,
                      icon: Icons.select_all,
                      label: l10n.printingCatalogSelectAll,
                      onPressed: controller.toggleVisibleSelection,
                    ),
            ),
          ),
        ],
      ),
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
        HChip(
          label:
              '${l10n.printingCatalogFilterMaterial}: ${state.filterMaterial}',
          icon: Icons.close_rounded,
          selected: true,
          onTap: () => controller.setFilters(clearMaterial: true),
        ),
      );
    }
    if (state.filterManufacturer != null &&
        state.filterManufacturer!.isNotEmpty) {
      chips.add(
        HChip(
          label:
              '${l10n.printingCatalogFilterManufacturer}: ${state.filterManufacturer}',
          icon: Icons.close_rounded,
          selected: true,
          onTap: () => controller.setFilters(clearManufacturer: true),
        ),
      );
    }
    if (state.filterDiameter != null) {
      chips.add(
        HChip(
          label:
              '${l10n.printingCatalogFilterDiameter}: ${printingNum(context, state.filterDiameter!)}',
          icon: Icons.close_rounded,
          selected: true,
          onTap: () => controller.setFilters(clearDiameter: true),
        ),
      );
    }

    if (chips.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: Wrap(spacing: 8, runSpacing: 8, children: chips),
    );
  }

  List<Widget> _buildCatalogBody(
    BuildContext context,
    AppLocalizations l10n,
    PrintingCatalogState state,
    PrintingCatalogController controller,
    List<ExternalFilament> items,
    bool isDesktop,
  ) {
    final settings = ref.watch(printingSettingsControllerProvider).settings;
    final externalEnabled = settings?.externalCatalogEnabled ?? false;

    if (!externalEnabled && !state.isPreviewActive) {
      return [
        EmptyStateView(
          icon: Icons.cloud_off_outlined,
          title: l10n.printingCatalogDisabledTitle,
          subtitle: l10n.printingCatalogDisabledBody,
          action: HButton(
            key: const ValueKey('catalogEnableInSettings'),
            icon: Icons.settings_outlined,
            label: l10n.printingCatalogDisabledEnable,
            onPressed: () => context.push(Routes.printingSettings_),
          ),
        ),
      ];
    }

    if (state.status == PrintingCatalogStatus.loading && items.isEmpty) {
      return [
        SizedBox(
          height: 320,
          child: LoadingView(message: l10n.printingCatalogLoading),
        ),
      ];
    }

    if (state.status == PrintingCatalogStatus.failure && items.isEmpty) {
      return [
        ErrorView(
          // Raw exception text is not user-facing; the message already
          // tells the user what to do.
          message: l10n.printingCatalogError,
          retryLabel: l10n.retry,
          onRetry: controller.refresh,
        ),
      ];
    }

    if (items.isEmpty) {
      // Filters alone used to show the "catalog is empty" copy with a
      // refresh button that could never help; offer to clear them instead.
      final hasFilters =
          (state.filterMaterial?.isNotEmpty ?? false) ||
          (state.filterManufacturer?.isNotEmpty ?? false) ||
          state.filterDiameter != null;
      final filtered = state.query.isNotEmpty || hasFilters;
      return [
        EmptyStateView(
          icon: Icons.inventory_2_outlined,
          title: filtered
              ? l10n.printingCatalogEmptyFilterTitle
              : l10n.printingCatalogEmptyInitialTitle,
          subtitle: state.query.isNotEmpty
              ? l10n.printingCatalogEmptyFilterBody(state.query)
              : hasFilters
              ? l10n.printingCatalogEmptyFiltersBody
              : l10n.printingCatalogEmptyInitialBody,
          actionLabel: hasFilters
              ? l10n.printingCatalogFilterClear
              : l10n.printingCatalogRefreshSemantic,
          actionIcon: hasFilters
              ? Icons.filter_alt_off_outlined
              : Icons.refresh,
          onAction: hasFilters
              ? () => controller.setFilters(
                  clearMaterial: true,
                  clearManufacturer: true,
                  clearDiameter: true,
                )
              : controller.refresh,
        ),
      ];
    }

    return [_buildViews(context, items, state, controller, isDesktop)];
  }

  Widget _buildViews(
    BuildContext context,
    List<ExternalFilament> items,
    PrintingCatalogState state,
    PrintingCatalogController controller,
    bool isDesktop,
  ) {
    if (_viewMode == PrintingViewMode.table) {
      return GlassCard(
        padding: EdgeInsets.zero,
        child: _CatalogTableView(
          items: items,
          selectedIds: state.selected.keys.toSet(),
          onToggleSelected: (item) => controller.toggleSelection(item),
          onTap: (item) => _openImport(context, item),
        ),
      );
    }

    if (_viewMode == PrintingViewMode.grid) {
      final crossAxisCount = isDesktop ? 4 : 2;
      return GlassBlurBudget(
        itemCount: items.length,
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            // Height follows text scale so large fonts don't overflow.
            mainAxisExtent: 64 + MediaQuery.textScalerOf(context).scale(116),
            crossAxisSpacing: HoomiSpacing.sm,
            mainAxisSpacing: HoomiSpacing.sm,
          ),
          itemCount: items.length,
          itemBuilder: (_, i) => _CatalogGridCard(
            item: items[i],
            selected: state.isSelected(items[i].id),
            onSelected: () => controller.toggleSelection(items[i]),
            onTap: () => _openImport(context, items[i]),
          ),
        ),
      );
    }

    // Default: List view
    return GlassList(
      children: [
        for (final item in items)
          _CatalogListRow(
            item: item,
            selected: state.isSelected(item.id),
            onSelected: () => controller.toggleSelection(item),
            onTap: () => _openImport(context, item),
          ),
      ],
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(printingCatalogControllerProvider);
    final controller = ref.read(printingCatalogControllerProvider.notifier);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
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
    final g = context.glass;
    final style = hText(context, 12, color: g.inkMuted);
    Widget spec(IconData icon, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: g.inkMuted),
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
    final g = context.glass;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _catalogColor(item) ?? g.field,
        shape: BoxShape.circle,
        border: Border.all(color: g.hair, width: 1.5),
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
    final g = context.glass;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        // Wrap: the long "back" label drops to its own line on phones
        // instead of squeezing the source text to a few letters per line.
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.cloud_outlined, size: 20, color: g.inkMuted),
                const SizedBox(width: HoomiSpacing.xs),
                Flexible(
                  child: Text(
                    '${l10n.printingCatalogJsonPreviewSource}'
                    '${sourceFormat.isNotEmpty ? ' · $sourceFormat' : ''}',
                    style: hText(context, 14, weight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            HButton.glass(
              key: const ValueKey('catalogPreviewBack'),
              small: true,
              icon: Icons.arrow_back,
              label: l10n.printingCatalogJsonPreviewBack,
              onPressed: onBack,
            ),
          ],
        ),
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
    final g = context.glass;
    return HRow(
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(value: selected, onChanged: (_) => onSelected()),
          _CatalogSwatch(item: item, size: 32),
        ],
      ),
      title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${item.manufacturer} · ${item.material}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          _CatalogSpecs(item: item),
        ],
      ),
      trailing: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
      onTap: onTap,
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
    final g = context.glass;

    return GlassCard(
      onTap: onTap,
      tintHue: selected ? HoomiModule.printing.hue : null,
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
                  style: hText(
                    context,
                    13,
                    weight: FontWeight.w800,
                    color: g.inkMuted,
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
                      style: hText(
                        context,
                        16,
                        weight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                  ),
                  Text(
                    item.manufacturer,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 13, color: g.inkMuted),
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        showCheckboxColumn: false,
        headingRowColor: WidgetStateProperty.all(g.field),
        headingTextStyle: hText(context, 14, weight: FontWeight.w800),
        dataTextStyle: hText(context, 14),
        dataRowColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return g.modTone(HoomiModule.printing.hue).bg;
          }
          return Colors.transparent;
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
    final g = context.glass;
    final selection = state.selectedCount > 0
        ? Wrap(
            spacing: HoomiSpacing.md,
            runSpacing: HoomiSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                l10n.printingCatalogSelectedCount(state.selectedCount),
                style: hText(context, 15, weight: FontWeight.w700),
              ),
              HButton(
                small: true,
                icon: Icons.download,
                label: l10n.printingCatalogBulkImport,
                loading: importing,
                onPressed: state.isOverSelectionCap || importing
                    ? null
                    : onBulkImport,
              ),
              // The disabled button used to give no reason.
              if (state.isOverSelectionCap)
                Text(
                  l10n.printingCatalogSelectionCapHint(100),
                  style: hText(context, 13, color: g.danger.fg),
                ),
            ],
          )
        : null;
    final pagination = state.totalPages > 1
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              HIconButton(
                icon: Icons.chevron_left,
                label: l10n.printingCatalogPaginationPrev,
                onPressed: state.page <= 1
                    ? null
                    : () => controller.goToPage(state.page - 1),
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    l10n.printingCatalogPageIndicator(
                      state.page,
                      state.totalPages,
                    ),
                    textAlign: TextAlign.center,
                    style: hText(context, 14, weight: FontWeight.w600),
                  ),
                ),
              ),
              HIconButton(
                icon: Icons.chevron_right,
                label: l10n.printingCatalogPaginationNext,
                onPressed: state.page >= state.totalPages
                    ? null
                    : () => controller.goToPage(state.page + 1),
              ),
            ],
          )
        : null;

    // Wrap instead of a fixed-height Row: selection and pagination used to
    // overflow side by side on phones.
    return GlassSurface(
      decoration: g.bar.copyWith(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      blur: g.barBlur,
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
