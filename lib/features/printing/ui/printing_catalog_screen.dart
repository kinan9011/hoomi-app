import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_catalog_controller.dart';
import '../data/printing_repository.dart';
import '../data/printing_filaments_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_catalog_import_sheet.dart';
import 'widgets/printing_filament_form_dialog.dart';

class PrintingCatalogScreen extends ConsumerStatefulWidget {
  const PrintingCatalogScreen({super.key});

  @override
  ConsumerState<PrintingCatalogScreen> createState() =>
      _PrintingCatalogScreenState();
}

class _PrintingCatalogScreenState extends ConsumerState<PrintingCatalogScreen> {
  final _searchController = TextEditingController();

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
    return Scaffold(
      appBar: AppBar(
        title: Text(
          state.selectedCount == 0
              ? l10n.printingCatalogTitle
              : '${l10n.printingCatalogTitle} (${state.selectedCount})',
        ),
        actions: [
          IconButton(
            tooltip: l10n.printingCatalogRefreshSemantic,
            icon: const Icon(Icons.refresh),
            onPressed: controller.refresh,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              0,
              HoomiSpacing.md,
              HoomiSpacing.sm,
            ),
            child: TextField(
              controller: _searchController,
              onChanged: controller.setSearchQuery,
              decoration: InputDecoration(
                hintText: l10n.printingCatalogSearchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l10n.printingCatalogSearchClear,
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          controller.setSearchQuery('');
                          setState(() {});
                        },
                      ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: _body(context, l10n, state, controller),
      ),
      bottomNavigationBar: state.totalPages > 1
          ? _PaginationFooter(
              state: state,
              controller: controller,
              l10n: l10n,
              onBulkImport: () => _bulkImport(controller),
            )
          : null,
    );
  }

  Widget _body(
    BuildContext context,
    AppLocalizations l10n,
    PrintingCatalogState state,
    PrintingCatalogController controller,
  ) {
    if (state.status == PrintingCatalogStatus.loading && state.items.isEmpty) {
      return LoadingView(message: l10n.printingCatalogLoading);
    }
    if (state.status == PrintingCatalogStatus.failure && state.items.isEmpty) {
      return ErrorView(
        message: l10n.printingCatalogError,
        retryLabel: l10n.retry,
        onRetry: controller.refresh,
      );
    }
    if (state.status == PrintingCatalogStatus.empty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          EmptyStateView(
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
        ],
      );
    }
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: state.items.length,
      separatorBuilder: (_, __) => const SizedBox(height: HoomiSpacing.sm),
      itemBuilder: (context, index) => _CatalogRow(
        item: state.items[index],
        selected: state.isSelected(state.items[index].id),
        onSelected: () => controller.toggleSelection(state.items[index]),
        onTap: () => _openImport(context, state.items[index]),
      ),
    );
  }

  Future<void> _bulkImport(PrintingCatalogController controller) async {
    final selected = controller.state.selected.values.toList();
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
                  ),
                )
                .toList(),
          );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Bulk import results'),
          content: Text(
            'Imported: ${result.imported.length}\n'
            'Skipped: ${result.skipped.length}\n'
            'Errors: ${result.errors.length}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      );
      controller.clearSelection();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Bulk import failed: $error')));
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
      child: Row(
        children: [
          Checkbox(value: selected, onChanged: (_) => onSelected()),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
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
                Text(
                  density,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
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
  });
  final PrintingCatalogState state;
  final PrintingCatalogController controller;
  final AppLocalizations l10n;
  final VoidCallback onBulkImport;

  @override
  Widget build(BuildContext context) => BottomAppBar(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Selected: ${state.selectedCount}'),
        const SizedBox(width: HoomiSpacing.sm),
        FilledButton(
          onPressed: state.selectedCount == 0 || state.selectedCount > 100
              ? null
              : onBulkImport,
          child: const Text('Import selected'),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        IconButton(
          tooltip: l10n.printingCatalogPaginationPrev,
          onPressed: state.page <= 1
              ? null
              : () => controller.goToPage(state.page - 1),
          icon: const Icon(Icons.chevron_left),
        ),
        Text(l10n.printingCatalogPageIndicator(state.page, state.totalPages)),
        IconButton(
          tooltip: l10n.printingCatalogPaginationNext,
          onPressed: state.page >= state.totalPages
              ? null
              : () => controller.goToPage(state.page + 1),
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    ),
  );
}
