import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../l10n/app_localizations.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/printing_manufacturers_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_list_enums.dart';
import 'widgets/printing_manufacturer_form_dialog.dart';

/// Flat list of filament/printer manufacturers. CRUD via the
/// [PrintingManufacturerFormDialog] (create on FAB, edit on tap, delete on
/// menu).
class PrintingManufacturersScreen extends ConsumerStatefulWidget {
  const PrintingManufacturersScreen({super.key});

  @override
  ConsumerState<PrintingManufacturersScreen> createState() =>
      _PrintingManufacturersScreenState();
}

class _PrintingManufacturersScreenState
    extends ConsumerState<PrintingManufacturersScreen> {
  PrintingViewMode _viewMode = PrintingViewMode.list;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    _loadUiPrefs();
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.trim().toLowerCase();
    });
  }

  Future<void> _loadUiPrefs() async {
    final prefs = ref.read(serverPreferencesStoreProvider);
    final mode = await prefs.getString(Env.keyPrintingManufacturersViewMode);
    if (!mounted) return;
    setState(() {
      if (mode != null) {
        final loaded = PrintingViewMode.values.firstWhere(
          (e) => e.name == mode,
          orElse: () => PrintingViewMode.list,
        );
        _viewMode = loaded == PrintingViewMode.table
            ? PrintingViewMode.list
            : loaded;
      }
    });
  }

  Future<void> _setViewMode(PrintingViewMode v) async {
    setState(() => _viewMode = v);
    ref
        .read(serverPreferencesStoreProvider)
        .setString(Env.keyPrintingManufacturersViewMode, v.name);
  }

  void _showCreate() {
    showDialog<void>(
      context: context,
      builder: (_) => const PrintingManufacturerFormDialog(),
    );
  }

  void _showEdit(ManufacturerOut m) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingManufacturerFormDialog(existing: m),
    );
  }

  Future<void> _confirmDelete(ManufacturerOut m) async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.printingManufacturersDeleteTitle),
        content: Text(l10n.printingManufacturersDeleteConfirm(m.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.printingManufacturersDialogDismiss),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: colors.danger),
            child: Text(l10n.printingManufacturersDelete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    if (!mounted) return;

    final notifier = ref.read(printingManufacturersControllerProvider.notifier);
    try {
      await notifier.deleteManufacturer(m.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.printingManufacturersDeleteSuccess(m.name)),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      final message = error is ManufacturerHasFilamentsException
          ? l10n.printingManufacturersDeleteErrorLinked
          : l10n.printingManufacturersDeleteErrorGeneric;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingManufacturersControllerProvider);
    final notifier = ref.read(printingManufacturersControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;
    final all = state.manufacturers;
    final loading =
        state.status == PrintingManufacturersStatus.loading && all.isEmpty;
    final failed =
        state.status == PrintingManufacturersStatus.failure && all.isEmpty;

    final filteredList = all.where((m) {
      if (_searchQuery.isEmpty) return true;
      return m.name.toLowerCase().contains(_searchQuery) ||
          m.comment.toLowerCase().contains(_searchQuery);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      // The empty state carries its own add button.
      floatingActionButton: all.isEmpty
          ? null
          : HFab(
              label: l10n.printingManufacturersAddTooltip,
              onPressed: _showCreate,
            ),
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: notifier.load,
        children: [
          BigTitle(
            title: l10n.printingManufacturersTitle,
            subtitle: all.isEmpty
                ? null
                : l10n.printingManufacturersCount(all.length),
            module: HoomiModule.printing,
          ),
          if (loading)
            SizedBox(
              height: 320,
              child: LoadingView(message: l10n.printingManufacturersLoading),
            )
          else if (failed)
            ErrorView(
              message: l10n.printingManufacturersLoadError,
              retryLabel: l10n.retry,
              onRetry: notifier.load,
            )
          else if (all.isEmpty)
            EmptyStateView(
              icon: Icons.business_outlined,
              title: l10n.printingManufacturersEmptyStateTitle,
              subtitle: l10n.printingManufacturersEmptyStateSubtitle,
              actionLabel: l10n.printingManufacturersAddBtn,
              actionIcon: Icons.add_rounded,
              onAction: _showCreate,
            )
          else ...[
            HField(
              controller: _searchController,
              hint: l10n.printingManufacturersSearchHint,
              icon: Icons.search_rounded,
            ),
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: HoomiViewToggle<PrintingViewMode>(
                showLabels: false,
                selected: _viewMode,
                onChanged: _setViewMode,
                options: [
                  HoomiViewOption(
                    value: PrintingViewMode.list,
                    icon: Icons.view_list,
                    label: l10n.printingManufacturersViewList,
                  ),
                  HoomiViewOption(
                    value: PrintingViewMode.grid,
                    icon: Icons.grid_view,
                    label: l10n.printingManufacturersViewGrid,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (filteredList.isEmpty)
              EmptyStateView(
                icon: Icons.search_off,
                title: l10n.printingManufacturersEmptySearchTitle,
                subtitle: l10n.printingManufacturersEmptySearchSubtitle(
                  _searchQuery,
                ),
              )
            else if (_viewMode == PrintingViewMode.grid)
              _buildGrid(filteredList, density)
            else
              GlassList(
                children: [
                  for (final m in filteredList)
                    _ManufacturerListRow(
                      manufacturer: m,
                      onEdit: () => _showEdit(m),
                      onDelete: () => _confirmDelete(m),
                    ),
                ],
              ),
            // Keeps the last row clear of the FAB.
            const SizedBox(height: 72),
          ],
        ],
      ),
    );
  }

  Widget _buildGrid(List<ManufacturerOut> manufacturers, HoomiDensity density) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: density.gap,
            mainAxisSpacing: density.gap,
            // Height follows text scale so large fonts don't overflow.
            mainAxisExtent: 100 + MediaQuery.textScalerOf(context).scale(76),
          ),
          itemCount: manufacturers.length,
          itemBuilder: (context, index) {
            final m = manufacturers[index];
            return _ManufacturerGridCard(
              manufacturer: m,
              onEdit: () => _showEdit(m),
              onDelete: () => _confirmDelete(m),
            );
          },
        );
      },
    );
  }
}

class _ManufacturerListRow extends StatelessWidget {
  const _ManufacturerListRow({
    required this.manufacturer,
    required this.onEdit,
    required this.onDelete,
  });

  final ManufacturerOut manufacturer;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return HRow(
      leading: HThumb(
        icon: Icons.business_outlined,
        hue: HoomiModule.printing.hue,
        size: 44,
      ),
      title: Text(manufacturer.name.isEmpty ? '—' : manufacturer.name),
      subtitle: manufacturer.comment.isEmpty
          ? null
          : Text(
              manufacturer.comment,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
      trailing: _ManufacturerPopupMenu(onEdit: onEdit, onDelete: onDelete),
      onTap: onEdit,
    );
  }
}

class _ManufacturerGridCard extends StatelessWidget {
  const _ManufacturerGridCard({
    required this.manufacturer,
    required this.onEdit,
    required this.onDelete,
  });

  final ManufacturerOut manufacturer;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      onTap: onEdit,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 4, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              HThumb(
                icon: Icons.business_outlined,
                hue: HoomiModule.printing.hue,
                size: 40,
              ),
              const Spacer(),
              _ManufacturerPopupMenu(onEdit: onEdit, onDelete: onDelete),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 10),
            child: Text(
              manufacturer.name.isEmpty ? '—' : manufacturer.name,
              style: hText(context, 16, weight: FontWeight.w700),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (manufacturer.comment.isNotEmpty)
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 10, top: 2),
                child: Text(
                  manufacturer.comment,
                  style: hText(context, 14, color: g.inkMuted),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ManufacturerPopupMenu extends StatelessWidget {
  const _ManufacturerPopupMenu({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return PopupMenuButton<_RowAction>(
      icon: const Icon(Icons.more_vert),
      onSelected: (action) {
        switch (action) {
          case _RowAction.edit:
            onEdit();
          case _RowAction.delete:
            onDelete();
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _RowAction.edit,
          child: Row(
            children: [
              const Icon(Icons.edit_outlined),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(child: Text(l10n.printingManufacturersEdit)),
            ],
          ),
        ),
        PopupMenuItem(
          value: _RowAction.delete,
          child: Row(
            children: [
              Icon(Icons.delete_outline, color: colors.danger),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(
                child: Text(
                  l10n.printingManufacturersDelete,
                  style: TextStyle(color: colors.danger),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _RowAction { edit, delete }
