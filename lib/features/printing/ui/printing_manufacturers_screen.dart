import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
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
  bool _isSearchExpanded = false;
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
        _viewMode = PrintingViewMode.values.firstWhere(
          (e) => e.name == mode,
          orElse: () => PrintingViewMode.list,
        );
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
        SnackBar(content: Text(l10n.printingManufacturersDeleteSuccess(m.name))),
      );
    } catch (error) {
      if (!mounted) return;
      final message = error.toString().contains('linked')
          ? l10n.printingManufacturersDeleteErrorLinked
          : l10n.printingManufacturersDeleteErrorGeneric;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingManufacturersControllerProvider);
    final notifier = ref.read(printingManufacturersControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;

    if (state.status == PrintingManufacturersStatus.loading &&
        state.manufacturers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingManufacturersTitle)),
        body: SafeArea(
          child: LoadingView(message: l10n.printingManufacturersLoading),
        ),
      );
    }

    if (state.status == PrintingManufacturersStatus.failure &&
        state.manufacturers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingManufacturersTitle)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingManufacturersLoadError,
            retryLabel: 'Retry',
            onRetry: notifier.load,
          ),
        ),
      );
    }

    final filteredList = state.manufacturers.where((m) {
      if (_searchQuery.isEmpty) return true;
      return m.name.toLowerCase().contains(_searchQuery) ||
          m.comment.toLowerCase().contains(_searchQuery);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: LayoutBuilder(
          builder: (context, constraints) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (!_isSearchExpanded)
                  Expanded(
                    child: Text(
                      l10n.printingManufacturersTitle,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  child: SizedBox(
                    width: _isSearchExpanded ? constraints.maxWidth : 0,
                    height: 40,
                    child: _isSearchExpanded
                        ? TextField(
                            controller: _searchController,
                            focusNode: _searchFocusNode,
                            decoration: InputDecoration(
                              hintText: l10n.printingManufacturersSearchHint,
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(HoomiSpacing.sm),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: HoomiSpacing.md),
                            ),
                          )
                        : null,
                  ),
                ),
              ],
            );
          },
        ),
        actions: [
          if (!_isSearchExpanded)
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                setState(() => _isSearchExpanded = true);
                _searchFocusNode.requestFocus();
              },
            )
          else
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                _searchController.clear();
                setState(() => _isSearchExpanded = false);
              },
            ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l10n.printingManufacturersAddTooltip,
            onPressed: _showCreate,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.printingManufacturersAddTooltip,
        onPressed: _showCreate,
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.load,
          child: Column(
            children: [
              if (state.manufacturers.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: SegmentedButton<PrintingViewMode>(
                    segments: [
                      ButtonSegment(
                        value: PrintingViewMode.list,
                        icon: const Icon(Icons.view_list),
                        label: Text(l10n.printingManufacturersViewList),
                      ),
                      ButtonSegment(
                        value: PrintingViewMode.grid,
                        icon: const Icon(Icons.grid_view),
                        label: Text(l10n.printingManufacturersViewGrid),
                      ),
                      ButtonSegment(
                        value: PrintingViewMode.table,
                        icon: const Icon(Icons.table_chart),
                        label: Text(l10n.printingManufacturersViewTable),
                      ),
                    ],
                    selected: {_viewMode},
                    onSelectionChanged: (v) => _setViewMode(v.first),
                  ),
                ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: _buildBody(
                        l10n, filteredList, density, state.manufacturers.isEmpty),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(AppLocalizations l10n, List<ManufacturerOut> filtered,
      HoomiDensity density, bool noManufacturers) {
    if (noManufacturers) {
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
          child: Center(
            child: EmptyStateView(
              icon: Icons.business_outlined,
              title: l10n.printingManufacturersEmptyStateTitle,
              subtitle: l10n.printingManufacturersEmptyStateSubtitle,
              action: FilledButton(
                onPressed: _showCreate,
                child: Text(l10n.printingManufacturersAddBtn),
              ),
            ),
          ),
        ),
      );
    }

    if (filtered.isEmpty) {
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
          child: Center(
            child: EmptyStateView(
              icon: Icons.search_off,
              title: l10n.printingManufacturersEmptySearchTitle,
              subtitle: l10n.printingManufacturersEmptySearchSubtitle(_searchQuery),
            ),
          ),
        ),
      );
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: () {
        switch (_viewMode) {
          case PrintingViewMode.list:
            return _buildList(filtered, density);
          case PrintingViewMode.grid:
            return _buildGrid(filtered, density);
          case PrintingViewMode.table:
            return _buildTable(l10n, filtered);
        }
      }(),
    );
  }

  Widget _buildList(List<ManufacturerOut> manufacturers, HoomiDensity density) {
    return ListView.separated(
      key: const ValueKey('list'),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: manufacturers.length,
      separatorBuilder: (context, index) => SizedBox(height: density.gap),
      itemBuilder: (context, index) {
        final m = manufacturers[index];
        return _ManufacturerListRow(
          manufacturer: m,
          onEdit: () => _showEdit(m),
          onDelete: () => _confirmDelete(m),
        );
      },
    );
  }

  Widget _buildGrid(List<ManufacturerOut> manufacturers, HoomiDensity density) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth > 600;
        final crossAxisCount = isDesktop ? 4 : 2;
        return GridView.builder(
          key: const ValueKey('grid'),
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: density.gap,
            mainAxisSpacing: density.gap,
            childAspectRatio: isDesktop ? 1.5 : 1.2,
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

  Widget _buildTable(
      AppLocalizations l10n, List<ManufacturerOut> manufacturers) {
    return SingleChildScrollView(
      key: const ValueKey('table'),
      physics: const AlwaysScrollableScrollPhysics(),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: [
            DataColumn(label: Text(l10n.printingManufacturersHeaderName)),
            DataColumn(label: Text(l10n.printingManufacturersHeaderComment)),
            DataColumn(label: Text(l10n.printingManufacturersHeaderActions)),
          ],
          rows: manufacturers.map((m) {
            return DataRow(
              cells: [
                DataCell(Text(m.name.isEmpty ? '—' : m.name)),
                DataCell(Text(m.comment.isEmpty ? '—' : m.comment)),
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () => _showEdit(m),
                        tooltip: l10n.printingManufacturersEdit,
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _confirmDelete(m),
                        tooltip: l10n.printingManufacturersDelete,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.accent.withValues(alpha: 0.15),
          child: Icon(Icons.business_outlined, color: colors.accent),
        ),
        title: Text(
          manufacturer.name.isEmpty ? '—' : manufacturer.name,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: manufacturer.comment.isEmpty
            ? null
            : Text(
                manufacturer.comment,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
        trailing: _ManufacturerPopupMenu(
          onEdit: onEdit,
          onDelete: onDelete,
        ),
        onTap: onEdit,
      ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onEdit,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: colors.accent.withValues(alpha: 0.15),
                    child: Icon(Icons.business_outlined, color: colors.accent),
                  ),
                  _ManufacturerPopupMenu(
                    onEdit: onEdit,
                    onDelete: onDelete,
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                manufacturer.name.isEmpty ? '—' : manufacturer.name,
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (manufacturer.comment.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    manufacturer.comment,
                    style: textTheme.bodyMedium?.copyWith(
                        color: colors.foreground.withValues(alpha: 0.7)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ManufacturerPopupMenu extends StatelessWidget {
  const _ManufacturerPopupMenu({
    required this.onEdit,
    required this.onDelete,
  });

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
              Text(l10n.printingManufacturersEdit),
            ],
          ),
        ),
        PopupMenuItem(
          value: _RowAction.delete,
          child: Row(
            children: [
              Icon(Icons.delete_outline, color: colors.danger),
              const SizedBox(width: HoomiSpacing.sm),
              Text(l10n.printingManufacturersDelete,
                  style: TextStyle(color: colors.danger)),
            ],
          ),
        ),
      ],
    );
  }
}

enum _RowAction { edit, delete }
