import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_filaments_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_filament_card.dart';
import 'widgets/printing_filament_form_dialog.dart';
import 'widgets/printing_list_enums.dart';

/// Screen displaying the list of filament/material entries with CRUD operations.
/// Supports search, responsive list/grid views, filters, and dynamic specs display.
class PrintingMaterialsScreen extends ConsumerStatefulWidget {
  const PrintingMaterialsScreen({super.key});

  @override
  ConsumerState<PrintingMaterialsScreen> createState() =>
      _PrintingMaterialsScreenState();
}

class _PrintingMaterialsScreenState
    extends ConsumerState<PrintingMaterialsScreen> {
  PrintingViewMode _viewMode = PrintingViewMode.list;
  bool _isSearchExpanded = false;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  String _searchQuery = '';

  // Filter states
  String? _selectedType;
  String? _selectedMaterial;
  String? _selectedManufacturerId;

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
    final mode = await prefs.getString(Env.keyPrintingMaterialsViewMode);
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
        .setString(Env.keyPrintingMaterialsViewMode, v.name);
  }

  void _clearFilters() {
    setState(() {
      _selectedType = null;
      _selectedMaterial = null;
      _selectedManufacturerId = null;
      _searchController.clear();
      _searchQuery = '';
      _isSearchExpanded = false;
    });
  }

  bool get _anyFilterActive =>
      _selectedType != null ||
      _selectedMaterial != null ||
      _selectedManufacturerId != null;

  int get _activeFilterCount {
    int count = 0;
    if (_selectedType != null) count++;
    if (_selectedMaterial != null) count++;
    if (_selectedManufacturerId != null) count++;
    return count;
  }

  void _showCreateDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => const PrintingFilamentFormDialog(),
    );
  }

  void _showEditDialog(BuildContext context, FilamentOut filament) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingFilamentFormDialog(existing: filament),
    );
  }

  Future<void> _showDeleteConfirm(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    PrintingFilamentsController notifier,
    FilamentOut filament,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.printingDeleteFilamentConfirm(filament.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(backgroundColor: colors.danger),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await notifier.deleteFilament(filament.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.printingFilamentDeletedSnackbar)),
        );
      }
    }
  }

  Future<void> _showFilterSheet(
    BuildContext context,
    List<String> uniqueMaterials,
    List<ManufacturerOut> uniqueManufacturers,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _MaterialsFilterSheet(
        uniqueMaterials: uniqueMaterials,
        uniqueManufacturers: uniqueManufacturers,
        initialType: _selectedType,
        initialMaterial: _selectedMaterial,
        initialManufacturerId: _selectedManufacturerId,
        onApply: (type, mat, mfgId) {
          setState(() {
            _selectedType = type;
            _selectedMaterial = mat;
            _selectedManufacturerId = mfgId;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingFilamentsControllerProvider);
    final notifier = ref.read(printingFilamentsControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // Loading guard — show full-screen spinner when no data yet
    if (state.status == PrintingFilamentsStatus.loading &&
        state.filaments.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingMaterialsTitle)),
        body: SafeArea(
          child: LoadingView(message: l10n.printingLoadingMaterials),
        ),
      );
    }

    // Failure guard — show error + retry when no cached data
    if (state.status == PrintingFilamentsStatus.failure &&
        state.filaments.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingMaterialsTitle)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingMaterialsErrorState,
            retryLabel: l10n.retry,
            onRetry: notifier.refresh,
          ),
        ),
      );
    }

    // Extract unique materials & manufacturers for filters
    final uniqueMaterials =
        state.filaments
            .map((f) => f.material)
            .where((m) => m.isNotEmpty)
            .toSet()
            .toList()
          ..sort();

    final uniqueManufacturers =
        state.filaments
            .map((f) => f.manufacturer)
            .whereType<ManufacturerOut>()
            .toSet()
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));

    // Filter filaments list locally
    final filteredFilaments = state.filaments.where((f) {
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final nameMatch = f.name.toLowerCase().contains(query);
        final materialMatch = f.material.toLowerCase().contains(query);
        final colorNameMatch = f.colorName.toLowerCase().contains(query);
        final mfgMatch = (f.manufacturer?.name ?? '').toLowerCase().contains(
          query,
        );
        if (!nameMatch && !materialMatch && !colorNameMatch && !mfgMatch) {
          return false;
        }
      }

      if (_selectedType != null) {
        if (f.type.toLowerCase() != _selectedType!.toLowerCase()) {
          return false;
        }
      }

      if (_selectedMaterial != null) {
        if (f.material.toLowerCase() != _selectedMaterial!.toLowerCase()) {
          return false;
        }
      }

      if (_selectedManufacturerId != null) {
        if (f.manufacturerId != _selectedManufacturerId) {
          return false;
        }
      }

      return true;
    }).toList();

    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: HoomiSpacing.md,
        title: LayoutBuilder(
          builder: (context, constraints) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (!_isSearchExpanded)
                  Expanded(
                    child: Text(
                      l10n.printingMaterialsTitle,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  child: SizedBox(
                    width: _isSearchExpanded ? constraints.maxWidth - 48 : 0,
                    height: 40,
                    child: _isSearchExpanded
                        ? TextField(
                            controller: _searchController,
                            focusNode: _searchFocusNode,
                            decoration: InputDecoration(
                              hintText: l10n.printingMaterialsSearchHint,
                              filled: true,
                              fillColor: colors.surfaceAlt,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  HoomiSpacing.sm,
                                ),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: HoomiSpacing.md,
                              ),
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
          if (!_isSearchExpanded) ...[
            IconButton(
              icon: const Icon(Icons.search),
              tooltip: l10n.search,
              onPressed: () {
                setState(() => _isSearchExpanded = true);
                _searchFocusNode.requestFocus();
              },
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.tune_outlined),
                  tooltip: l10n.printingMaterialsFilterTitle,
                  onPressed: () => _showFilterSheet(
                    context,
                    uniqueMaterials,
                    uniqueManufacturers,
                  ),
                ),
                if (_activeFilterCount > 0)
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
                          '$_activeFilterCount',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: colors.accentInk,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            IconButton(
              icon: Icon(
                _viewMode == PrintingViewMode.list
                    ? Icons.grid_view
                    : Icons.view_list,
              ),
              tooltip: _viewMode == PrintingViewMode.list
                  ? l10n.printingMaterialsViewGrid
                  : l10n.printingMaterialsViewList,
              onPressed: () {
                _setViewMode(
                  _viewMode == PrintingViewMode.list
                      ? PrintingViewMode.grid
                      : PrintingViewMode.list,
                );
              },
            ),
            if (isDesktop) ...[
              IconButton(
                icon: const Icon(Icons.inventory_2_outlined),
                tooltip: l10n.printingCatalogBrowseSemantic,
                onPressed: () => context.push(Routes.printingCatalog_),
              ),
              IconButton(
                icon: const Icon(Icons.business_outlined),
                tooltip: l10n.printingMaterialsManufacturersTooltip,
                onPressed: () => context.push(Routes.printingManufacturers_),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                tooltip: l10n.printingAddMaterialTooltip,
                onPressed: () => _showCreateDialog(context),
              ),
            ] else ...[
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                onSelected: (val) {
                  if (val == 'catalog') {
                    context.push(Routes.printingCatalog_);
                  } else if (val == 'manufacturers') {
                    context.push(Routes.printingManufacturers_);
                  } else if (val == 'add') {
                    _showCreateDialog(context);
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'catalog',
                    child: Row(
                      children: [
                        const Icon(Icons.inventory_2_outlined),
                        const SizedBox(width: HoomiSpacing.sm),
                        Text(l10n.printingCatalogBrowseSemantic),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'manufacturers',
                    child: Row(
                      children: [
                        const Icon(Icons.business_outlined),
                        const SizedBox(width: HoomiSpacing.sm),
                        Text(l10n.printingMaterialsManufacturersTooltip),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'add',
                    child: Row(
                      children: [
                        const Icon(Icons.add),
                        const SizedBox(width: HoomiSpacing.sm),
                        Text(l10n.printingAddMaterialTooltip),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ] else
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                _searchController.clear();
                setState(() => _isSearchExpanded = false);
              },
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.printingAddMaterialFabTooltip,
        onPressed: () => _showCreateDialog(context),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.refresh,
          child: Column(
            children: [
              _buildActiveFiltersChips(uniqueManufacturers),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: state.filaments.isEmpty
                        ? _buildEmptyState(context, l10n)
                        : _buildListOrGrid(
                            context,
                            l10n,
                            filteredFilaments,
                            notifier,
                            density,
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActiveFiltersChips(List<ManufacturerOut> uniqueManufacturers) {
    if (!_anyFilterActive) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final chips = <Widget>[];

    if (_selectedType != null) {
      chips.add(
        Chip(
          label: Text(
            '${l10n.printingMaterialsFilterType}: ${_selectedType == 'filament' ? l10n.printingFilamentTypeFilament : l10n.printingFilamentTypeResin}',
          ),
          deleteIcon: const Icon(Icons.close, size: 16),
          onDeleted: () => setState(() => _selectedType = null),
        ),
      );
    }

    if (_selectedMaterial != null) {
      chips.add(
        Chip(
          label: Text(
            '${l10n.printingMaterialsFilterMaterial}: ${_selectedMaterial!.toUpperCase()}',
          ),
          deleteIcon: const Icon(Icons.close, size: 16),
          onDeleted: () => setState(() => _selectedMaterial = null),
        ),
      );
    }

    if (_selectedManufacturerId != null) {
      final mfg = uniqueManufacturers.firstWhere(
        (m) => m.id == _selectedManufacturerId,
        orElse: () =>
            ManufacturerOut(id: _selectedManufacturerId!, name: 'Unknown'),
      );
      chips.add(
        Chip(
          label: Text(
            '${l10n.printingMaterialsFilterManufacturer}: ${mfg.name}',
          ),
          deleteIcon: const Icon(Icons.close, size: 16),
          onDeleted: () => setState(() => _selectedManufacturerId = null),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: chips
            .map(
              (c) => Padding(
                padding: const EdgeInsets.only(right: HoomiSpacing.xs),
                child: c,
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
        child: Center(
          child: EmptyStateView(
            icon: Icons.science_outlined,
            title: l10n.printingMaterialsEmptyHeading,
            subtitle: l10n.printingMaterialsEmptyBody,
            action: FilledButton(
              onPressed: () => _showCreateDialog(context),
              child: Text(l10n.printingMaterialsEmptyCta),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListOrGrid(
    BuildContext context,
    AppLocalizations l10n,
    List<FilamentOut> filaments,
    PrintingFilamentsController notifier,
    HoomiDensity density,
  ) {
    if (filaments.isEmpty) {
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl2),
          child: Center(
            child: EmptyStateView(
              icon: Icons.search_off_outlined,
              title: l10n.printingMaterialsEmptySearchTitle,
              subtitle: l10n.printingMaterialsEmptySearchSubtitle(
                _searchQuery.isNotEmpty ? _searchQuery : '',
              ),
              action: FilledButton(
                onPressed: _clearFilters,
                child: Text(l10n.printingMaterialsFilterClear),
              ),
            ),
          ),
        ),
      );
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _viewMode == PrintingViewMode.list
          ? _buildList(context, l10n, filaments, notifier, density)
          : _buildGrid(context, l10n, filaments, notifier, density),
    );
  }

  Widget _buildList(
    BuildContext context,
    AppLocalizations l10n,
    List<FilamentOut> filaments,
    PrintingFilamentsController notifier,
    HoomiDensity density,
  ) {
    return ListView.separated(
      key: const ValueKey('materials_list'),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: filaments.length,
      separatorBuilder: (context, index) => SizedBox(height: density.gap),
      itemBuilder: (context, index) {
        final filament = filaments[index];
        return _FilamentCardWithMenu(
          filament: filament,
          onEdit: () => _showEditDialog(context, filament),
          onDelete: () =>
              _showDeleteConfirm(context, ref, l10n, notifier, filament),
        );
      },
    );
  }

  Widget _buildGrid(
    BuildContext context,
    AppLocalizations l10n,
    List<FilamentOut> filaments,
    PrintingFilamentsController notifier,
    HoomiDensity density,
  ) {
    return LayoutBuilder(
      key: const ValueKey('materials_grid'),
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 800
            ? 4
            : (constraints.maxWidth > 550 ? 3 : 2);
        return GridView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: density.gap,
            mainAxisSpacing: density.gap,
            childAspectRatio: 1.15,
          ),
          itemCount: filaments.length,
          itemBuilder: (context, index) {
            final filament = filaments[index];
            return _FilamentGridCard(
              filament: filament,
              onEdit: () => _showEditDialog(context, filament),
              onDelete: () =>
                  _showDeleteConfirm(context, ref, l10n, notifier, filament),
            );
          },
        );
      },
    );
  }
}

// ─── Private card wrapper with popup menu ────────────────────────────────────

class _FilamentCardWithMenu extends StatelessWidget {
  const _FilamentCardWithMenu({
    required this.filament,
    required this.onEdit,
    required this.onDelete,
  });

  final FilamentOut filament;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Stack(
      children: [
        PrintingFilamentCard(filament: filament, onTap: onEdit),
        Positioned(
          top: 4,
          right: 4,
          child: PopupMenuButton<_CardAction>(
            icon: const Icon(Icons.more_vert),
            onSelected: (action) {
              switch (action) {
                case _CardAction.edit:
                  onEdit();
                case _CardAction.delete:
                  onDelete();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _CardAction.edit,
                child: Row(
                  children: [
                    const Icon(Icons.edit_outlined),
                    const SizedBox(width: HoomiSpacing.sm),
                    Text(l10n.edit),
                  ],
                ),
              ),
              PopupMenuItem(
                value: _CardAction.delete,
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, color: colors.danger),
                    const SizedBox(width: HoomiSpacing.sm),
                    Text(l10n.delete, style: TextStyle(color: colors.danger)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FilamentGridCard extends StatelessWidget {
  const _FilamentGridCard({
    required this.filament,
    required this.onEdit,
    required this.onDelete,
  });

  final FilamentOut filament;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    final manufacturerName = filament.manufacturer?.name ?? '';
    final hasManufacturer = manufacturerName.isNotEmpty;

    final specPills = <Widget>[];
    if (filament.diameter != null) {
      specPills.add(_specBadge('${filament.diameter} mm', colors));
    }
    if (filament.wavelength != null) {
      specPills.add(_specBadge('${filament.wavelength} nm', colors));
    }
    if (filament.printTempMin != null || filament.printTempMax != null) {
      final minT = filament.printTempMin ?? 0;
      final maxT = filament.printTempMax ?? 0;
      if (minT > 0 && maxT > 0) {
        specPills.add(_specBadge('$minT-$maxT°C', colors));
      }
    }

    return HoomiCard(
      onTap: onEdit,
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
                    FilamentColorSwatch(
                      colors: filament.colors,
                      infoColor: colors.info,
                      borderColor: colors.hairline,
                      size: 32.0,
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    _typeBadgeGrid(filament.type, colors),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  filament.name,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                        vertical: HoomiSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: colors.accentSoft.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusXs,
                        ),
                      ),
                      child: Text(
                        filament.material.toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: colors.accentDeep,
                        ),
                      ),
                    ),
                    if (hasManufacturer) ...[
                      const SizedBox(width: HoomiSpacing.xs),
                      Expanded(
                        child: Text(
                          manufacturerName,
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.inkMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
                if (specPills.isNotEmpty) ...[
                  const Spacer(),
                  Wrap(
                    spacing: HoomiSpacing.xs,
                    runSpacing: HoomiSpacing.xs,
                    children: specPills,
                  ),
                ],
              ],
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: PopupMenuButton<_CardAction>(
              icon: const Icon(Icons.more_vert),
              onSelected: (action) {
                switch (action) {
                  case _CardAction.edit:
                    onEdit();
                  case _CardAction.delete:
                    onDelete();
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: _CardAction.edit,
                  child: Row(
                    children: [
                      const Icon(Icons.edit_outlined),
                      const SizedBox(width: HoomiSpacing.sm),
                      Text(l10n.edit),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: _CardAction.delete,
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline, color: colors.danger),
                      const SizedBox(width: HoomiSpacing.sm),
                      Text(l10n.delete, style: TextStyle(color: colors.danger)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _typeBadgeGrid(String type, HoomiColors colors) {
  final isResin = type.toLowerCase() == 'resin';
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: HoomiSpacing.sm,
      vertical: HoomiSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: isResin ? colors.info.withValues(alpha: 0.12) : colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
    ),
    child: Text(
      isResin ? 'Resin' : 'Filament',
      style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: isResin ? colors.info : colors.inkSoft,
      ),
    ),
  );
}

Widget _specBadge(String text, HoomiColors colors) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: colors.hairlineSoft, width: 1),
      color: colors.surfaceAlt,
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: colors.inkSoft,
      ),
    ),
  );
}

enum _CardAction { edit, delete }

// ─── Filter Bottom Sheet Widget ──────────────────────────────────────────────

class _MaterialsFilterSheet extends StatefulWidget {
  const _MaterialsFilterSheet({
    required this.uniqueMaterials,
    required this.uniqueManufacturers,
    required this.initialType,
    required this.initialMaterial,
    required this.initialManufacturerId,
    required this.onApply,
  });

  final List<String> uniqueMaterials;
  final List<ManufacturerOut> uniqueManufacturers;
  final String? initialType;
  final String? initialMaterial;
  final String? initialManufacturerId;
  final Function(String? type, String? material, String? manufacturerId)
  onApply;

  @override
  State<_MaterialsFilterSheet> createState() => _MaterialsFilterSheetState();
}

class _MaterialsFilterSheetState extends State<_MaterialsFilterSheet> {
  String? _selectedType;
  String? _selectedMaterial;
  String? _selectedManufacturerId;

  @override
  void initState() {
    super.initState();
    _selectedType = widget.initialType;
    _selectedMaterial = widget.initialMaterial;
    _selectedManufacturerId = widget.initialManufacturerId;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Container(
      padding: EdgeInsets.only(
        left: HoomiSpacing.md,
        right: HoomiSpacing.md,
        top: HoomiSpacing.md,
        bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.printingMaterialsFilterTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedType = null;
                    _selectedMaterial = null;
                    _selectedManufacturerId = null;
                  });
                },
                child: Text(l10n.printingMaterialsFilterClear),
              ),
            ],
          ),
          const Divider(),
          const SizedBox(height: HoomiSpacing.sm),

          // Section 1: Type (Filament vs Resin)
          Text(
            l10n.printingMaterialsFilterType,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.inkSoft,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          SegmentedButton<String?>(
            segments: [
              ButtonSegment<String?>(value: null, label: Text(l10n.all)),
              ButtonSegment<String?>(
                value: 'filament',
                label: Text(l10n.printingFilamentTypeFilament),
              ),
              ButtonSegment<String?>(
                value: 'resin',
                label: Text(l10n.printingFilamentTypeResin),
              ),
            ],
            selected: {_selectedType},
            onSelectionChanged: (val) {
              setState(() => _selectedType = val.first);
            },
            showSelectedIcon: false,
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Section 2: Material Polymer
          if (widget.uniqueMaterials.isNotEmpty) ...[
            Text(
              l10n.printingMaterialsFilterMaterial,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ChoiceChip(
                    label: Text(l10n.all),
                    selected: _selectedMaterial == null,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _selectedMaterial = null);
                      }
                    },
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  ...widget.uniqueMaterials.map((mat) {
                    return Padding(
                      padding: const EdgeInsets.only(right: HoomiSpacing.xs),
                      child: ChoiceChip(
                        label: Text(mat.toUpperCase()),
                        selected:
                            _selectedMaterial?.toLowerCase() ==
                            mat.toLowerCase(),
                        onSelected: (selected) {
                          setState(() {
                            _selectedMaterial = selected ? mat : null;
                          });
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],

          // Section 3: Manufacturer
          if (widget.uniqueManufacturers.isNotEmpty) ...[
            Text(
              l10n.printingMaterialsFilterManufacturer,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ChoiceChip(
                    label: Text(l10n.all),
                    selected: _selectedManufacturerId == null,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() => _selectedManufacturerId = null);
                      }
                    },
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  ...widget.uniqueManufacturers.map((mfg) {
                    return Padding(
                      padding: const EdgeInsets.only(right: HoomiSpacing.xs),
                      child: ChoiceChip(
                        label: Text(mfg.name),
                        selected: _selectedManufacturerId == mfg.id,
                        onSelected: (selected) {
                          setState(() {
                            _selectedManufacturerId = selected ? mfg.id : null;
                          });
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],

          ElevatedButton(
            onPressed: () {
              widget.onApply(
                _selectedType,
                _selectedMaterial,
                _selectedManufacturerId,
              );
              Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.accent,
              foregroundColor: colors.accentInk,
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
            ),
            child: Text(l10n.apply),
          ),
        ],
      ),
    );
  }
}
