import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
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
import 'widgets/printing_catalog_import_sheet.dart';
import 'widgets/printing_catalog_json_preview_sheet.dart';
import 'widgets/printing_filament_form_dialog.dart';

class PrintingCatalogScreen extends ConsumerStatefulWidget {
  const PrintingCatalogScreen({super.key});

  @override
  ConsumerState<PrintingCatalogScreen> createState() =>
      _PrintingCatalogScreenState();
}

class _PrintingCatalogScreenState extends ConsumerState<PrintingCatalogScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(printingCatalogControllerProvider).query,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingCatalogControllerProvider);
    final controller = ref.read(printingCatalogControllerProvider.notifier);
    
    final isDesktop = MediaQuery.of(context).size.width > 800;
    final contentMaxWidth = 1000.0;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: state.isPreviewActive
            ? () => Future<void>.value()
            : controller.refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverAppBar(
              title: Text(
                state.selectedCount == 0
                    ? l10n.printingCatalogTitle
                    : '${l10n.printingCatalogTitle} (${state.selectedCount})',
              ),
              floating: true,
              pinned: true,
              actions: [
                IconButton(
                  tooltip: l10n.printingCatalogRefreshSemantic,
                  icon: const Icon(Icons.refresh),
                  onPressed: state.isPreviewActive
                      ? controller.resetPreview
                      : controller.refresh,
                ),
                IconButton(
                  tooltip: l10n.printingCatalogJsonPreview,
                  icon: const Icon(Icons.cloud_download_outlined),
                  onPressed: () => _openJsonPreviewSheet(context),
                ),
                const SizedBox(width: HoomiSpacing.xs),
              ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(64),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: contentMaxWidth),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        HoomiSpacing.md,
                        0,
                        HoomiSpacing.md,
                        HoomiSpacing.sm,
                      ),
                      child: TextField(
                        controller: _searchController,
                        enabled: !state.isPreviewActive,
                        onChanged: controller.setSearchQuery,
                        decoration: InputDecoration(
                          hintText: state.isPreviewActive
                              ? l10n.printingCatalogJsonPreviewSource
                              : l10n.printingCatalogSearchHint,
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: _searchController.text.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: l10n.printingCatalogSearchClear,
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _searchController.clear();
                                    controller.setSearchQuery('');
                                  },
                                ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                          ),
                          filled: true,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: contentMaxWidth),
                  child: _body(context, l10n, state, controller, isDesktop),
                ),
              ),
            ),
            // Padding for the bottom navigation bar
            const SliverToBoxAdapter(
              child: SizedBox(height: 100),
            )
          ],
        ),
      ),
      bottomNavigationBar: (state.totalPages > 1 || state.selectedCount > 0)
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

  Widget _body(
    BuildContext context,
    AppLocalizations l10n,
    PrintingCatalogState state,
    PrintingCatalogController controller,
    bool isDesktop,
  ) {
    final settings = ref.watch(printingSettingsControllerProvider).settings;
    final externalEnabled = settings?.externalCatalogEnabled ?? false;
    
    if (!externalEnabled && !state.isPreviewActive) {
      return Padding(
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
      );
    }
    
    if (state.isPreviewActive) {
      return Column(
        children: [
          _PreviewSourceBanner(
            l10n: l10n,
            sourceFormat: state.previewSourceFormat,
            onBack: controller.resetPreview,
          ),
          _buildList(context, l10n, state.previewItems, state, controller, isDesktop),
        ],
      );
    }
    
    if (state.status == PrintingCatalogStatus.loading && state.items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: HoomiSpacing.xl2),
        child: LoadingView(message: l10n.printingCatalogLoading),
      );
    }
    
    if (state.status == PrintingCatalogStatus.failure && state.items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: HoomiSpacing.xl2),
        child: ErrorView(
          message: "${l10n.printingCatalogError}: ${state.error}",
          retryLabel: l10n.retry,
          onRetry: controller.refresh,
        ),
      );
    }
    
    if (state.status == PrintingCatalogStatus.empty) {
      return Padding(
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
      );
    }
    
    return _buildList(context, l10n, state.items, state, controller, isDesktop);
  }

  Widget _buildList(
    BuildContext context, 
    AppLocalizations l10n, 
    List<ExternalFilament> items, 
    PrintingCatalogState state, 
    PrintingCatalogController controller,
    bool isDesktop,
  ) {
    if (isDesktop) {
      return GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: const EdgeInsets.all(HoomiSpacing.md),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 450,
          mainAxisExtent: 140,
          crossAxisSpacing: HoomiSpacing.sm,
          mainAxisSpacing: HoomiSpacing.sm,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) => _CatalogRow(
          item: items[index],
          selected: state.isSelected(items[index].id),
          onSelected: () => controller.toggleSelection(items[index]),
          onTap: () => _openImport(context, items[index]),
        ),
      );
    }
    
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: HoomiSpacing.sm),
      itemBuilder: (context, index) => _CatalogRow(
        item: items[index],
        selected: state.isSelected(items[index].id),
        onSelected: () => controller.toggleSelection(items[index]),
        onTap: () => _openImport(context, items[index]),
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
              final mapped = preview.items.map((c) => ExternalFilament(
                id: c.externalId,
                name: c.name,
                manufacturer: c.manufacturerName,
                material: c.material,
                density: c.density,
                diameter: c.diameter,
                colors: c.colors,
              )).toList();
              
              controller.setPreviewItems(mapped, sourceFormat: preview.sourceFormat);
              if (sheetContext.mounted) Navigator.of(sheetContext).pop();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.printingCatalogJsonPreviewSource)),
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
            selected.map((item) => CatalogCandidate(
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
            )).toList(),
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
      // ponytail: bulk import may match-or-create manufacturers server-side.
      // Refresh so the materials-screen edit dialog (if opened from any of
      // these rows) sees up-to-date options.
      await ref
          .read(printingManufacturersControllerProvider.notifier)
          .refresh();
      if (controller.current.isPreviewActive) {
        controller.resetPreview();
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.printingCatalogBulkImportFailed(error.toString())))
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

class _CatalogRow extends StatelessWidget {
  const _CatalogRow({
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
        
    return HoomiCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: onSelected,
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(HoomiSpacing.radiusMd)
            ),
            child: Container(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              alignment: Alignment.center,
              child: Checkbox(
                value: selected, 
                onChanged: (_) => onSelected(),
                visualDensity: VisualDensity.compact,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: HoomiSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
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
                      Icon(Icons.scale_outlined, size: 14, color: colors.inkMuted),
                      const SizedBox(width: 4),
                      Text(
                        density,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (item.diameter != null) ...[
                        const SizedBox(width: HoomiSpacing.md),
                        Icon(Icons.straighten_outlined, size: 14, color: colors.inkMuted),
                        const SizedBox(width: 4),
                        Text(
                          '${item.diameter!.toStringAsFixed(2)} mm',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ]
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            alignment: Alignment.center,
            child: Icon(Icons.chevron_right, color: colors.inkMuted),
          ),
        ],
      ),
    );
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
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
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
              
              if (!isDesktop && state.selectedCount > 0) 
                const Spacer(),
                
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
                  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
                  child: Text(
                    l10n.printingCatalogPageIndicator(state.page, state.totalPages),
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
