import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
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

  // Uses the State's context: the tapped card's context is gone once the
  // deleted row leaves the list, which used to swallow the snackbar.
  Future<void> _showDeleteConfirm(FilamentOut filament) async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final messenger = ScaffoldMessenger.of(context);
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

    if (confirmed != true || !mounted) return;
    String message;
    try {
      await ref
          .read(printingFilamentsControllerProvider.notifier)
          .deleteFilament(filament.id);
      message = l10n.printingFilamentDeletedSnackbar;
    } catch (error) {
      message = error is FilamentHasSpoolsException
          ? l10n.printingFilamentDeleteHasSpools
          : l10n.printingFilamentDeleteFailed;
    }
    if (!mounted) return;
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _showFilterSheet(
    BuildContext context,
    List<String> uniqueMaterials,
    List<ManufacturerOut> uniqueManufacturers,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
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
    final loading =
        state.status == PrintingFilamentsStatus.loading &&
        state.filaments.isEmpty;
    final failed =
        state.status == PrintingFilamentsStatus.failure &&
        state.filaments.isEmpty;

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

    final hasData = state.filaments.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.transparent,
      // The empty state carries its own add button.
      floatingActionButton: hasData
          ? HFab(
              label: l10n.printingAddMaterialFabTooltip,
              onPressed: () => _showCreateDialog(context),
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            if (hasData)
              HIconButton(
                icon: Icons.tune_rounded,
                label: l10n.printingMaterialsFilterTitle,
                badgeCount: _activeFilterCount,
                onPressed: () => _showFilterSheet(
                  context,
                  uniqueMaterials,
                  uniqueManufacturers,
                ),
              ),
            _buildMoreMenu(context, l10n),
          ],
        ),
        onRefresh: notifier.refresh,
        children: [
          BigTitle(
            title: l10n.printingMaterialsTitle,
            subtitle: hasData
                ? l10n.printingMaterialsCount(state.filaments.length)
                : null,
            module: HoomiModule.printing,
          ),
          if (loading)
            SizedBox(
              height: 320,
              child: LoadingView(message: l10n.printingLoadingMaterials),
            )
          else if (failed)
            ErrorView(
              message: l10n.printingMaterialsErrorState,
              retryLabel: l10n.retry,
              onRetry: notifier.refresh,
            )
          else if (!hasData)
            EmptyStateView(
              icon: Icons.science_outlined,
              title: l10n.printingMaterialsEmptyHeading,
              subtitle: l10n.printingMaterialsEmptyBody,
              actionLabel: l10n.printingMaterialsEmptyCta,
              actionIcon: Icons.add_rounded,
              onAction: () => _showCreateDialog(context),
            )
          else ...[
            HField(
              controller: _searchController,
              hint: l10n.printingMaterialsSearchHint,
              icon: Icons.search_rounded,
            ),
            const SizedBox(height: 12),
            _buildActiveFiltersChips(uniqueManufacturers),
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
                    label: l10n.printingMaterialsViewList,
                  ),
                  HoomiViewOption(
                    value: PrintingViewMode.grid,
                    icon: Icons.grid_view,
                    label: l10n.printingMaterialsViewGrid,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (filteredFilaments.isEmpty)
              EmptyStateView(
                icon: Icons.search_off_outlined,
                title: l10n.printingMaterialsEmptySearchTitle,
                subtitle: l10n.printingMaterialsEmptySearchSubtitle(
                  _searchQuery.isNotEmpty ? _searchQuery : '',
                ),
                actionLabel: l10n.printingMaterialsFilterClear,
                onAction: _clearFilters,
              )
            else if (_viewMode == PrintingViewMode.list)
              _buildList(filteredFilaments, density)
            else
              _buildGrid(filteredFilaments, density),
            // Keeps the last card clear of the FAB.
            const SizedBox(height: 72),
          ],
        ],
      ),
    );
  }

  /// Catalog, manufacturers and add: the design's top bar has room for one
  /// round button more, so the rest lives in an overflow menu.
  Widget _buildMoreMenu(BuildContext context, AppLocalizations l10n) {
    final g = context.glass;
    return PopupMenuButton<String>(
      tooltip: l10n.printingMaterialsMoreActions,
      icon: const Icon(Icons.more_horiz_rounded),
      style: IconButton.styleFrom(
        backgroundColor: g.bar.color,
        side: BorderSide(color: g.rim),
        fixedSize: const Size.square(44),
      ),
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
              Flexible(child: Text(l10n.printingCatalogBrowseSemantic)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'manufacturers',
          child: Row(
            children: [
              const Icon(Icons.business_outlined),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(child: Text(l10n.printingMaterialsManufacturersTooltip)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'add',
          child: Row(
            children: [
              const Icon(Icons.add),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(child: Text(l10n.printingAddMaterialTooltip)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActiveFiltersChips(List<ManufacturerOut> uniqueManufacturers) {
    if (!_anyFilterActive) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final chips = <Widget>[];

    if (_selectedType != null) {
      chips.add(
        HChip(
          label:
              '${l10n.printingMaterialsFilterType}: ${filamentTypeLabel(context, _selectedType!)}',
          icon: Icons.close_rounded,
          selected: true,
          onTap: () => setState(() => _selectedType = null),
        ),
      );
    }

    if (_selectedMaterial != null) {
      chips.add(
        HChip(
          label:
              '${l10n.printingMaterialsFilterMaterial}: ${_selectedMaterial!.toUpperCase()}',
          icon: Icons.close_rounded,
          selected: true,
          onTap: () => setState(() => _selectedMaterial = null),
        ),
      );
    }

    if (_selectedManufacturerId != null) {
      final mfg = uniqueManufacturers.firstWhere(
        (m) => m.id == _selectedManufacturerId,
        orElse: () => ManufacturerOut(id: _selectedManufacturerId!, name: '—'),
      );
      chips.add(
        HChip(
          label: '${l10n.printingMaterialsFilterManufacturer}: ${mfg.name}',
          icon: Icons.close_rounded,
          selected: true,
          onTap: () => setState(() => _selectedManufacturerId = null),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: Wrap(spacing: 8, runSpacing: 8, children: chips),
    );
  }

  Widget _buildList(List<FilamentOut> filaments, HoomiDensity density) {
    return Column(
      key: const ValueKey('materials_list'),
      children: [
        for (final filament in filaments)
          Padding(
            padding: EdgeInsetsDirectional.only(bottom: density.gap),
            child: PrintingFilamentCard(
              filament: filament,
              onTap: () => _showEditDialog(context, filament),
              trailing: _FilamentActionsMenu(
                onEdit: () => _showEditDialog(context, filament),
                onDelete: () => _showDeleteConfirm(filament),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGrid(List<FilamentOut> filaments, HoomiDensity density) {
    return LayoutBuilder(
      key: const ValueKey('materials_grid'),
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 800
            ? 4
            : (constraints.maxWidth > 550 ? 3 : 2);
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: density.gap,
            mainAxisSpacing: density.gap,
            // Height follows text scale so large fonts don't overflow.
            mainAxisExtent: 64 + MediaQuery.textScalerOf(context).scale(136),
          ),
          itemCount: filaments.length,
          itemBuilder: (context, index) {
            final filament = filaments[index];
            return _FilamentGridCard(
              filament: filament,
              onEdit: () => _showEditDialog(context, filament),
              onDelete: () => _showDeleteConfirm(filament),
            );
          },
        );
      },
    );
  }
}

// ─── Card wrappers with actions menu ─────────────────────────────────────────

class _FilamentActionsMenu extends StatelessWidget {
  const _FilamentActionsMenu({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return PopupMenuButton<_CardAction>(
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
              Flexible(child: Text(l10n.edit)),
            ],
          ),
        ),
        PopupMenuItem(
          value: _CardAction.delete,
          child: Row(
            children: [
              Icon(Icons.delete_outline, color: colors.danger),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(
                child: Text(
                  l10n.delete,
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
    final g = context.glass;
    final manufacturerName = filament.manufacturer?.name ?? '';
    final specPills = filamentSpecBadges(context, filament);

    return Semantics(
      label: '${filament.name}, ${filamentTypeLabel(context, filament.type)}',
      child: GlassCard(
        onTap: onEdit,
        padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 4, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                FilamentColorSwatch(
                  colors: filament.colors,
                  infoColor: g.info.fg,
                  borderColor: g.hair,
                  size: 32.0,
                ),
                const Spacer(),
                _FilamentActionsMenu(onEdit: onEdit, onDelete: onDelete),
              ],
            ),
            // Fixed-extent grid cell: clip instead of overflowing when large
            // text scales push the content past the cell height.
            Expanded(
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsetsDirectional.only(end: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      filament.name,
                      style: hText(context, 16, weight: FontWeight.w700),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        FilamentTypeBadge(type: filament.type),
                        if (filament.material.isNotEmpty)
                          FilamentMaterialBadge(filament.material),
                      ],
                    ),
                    if (manufacturerName.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        manufacturerName,
                        style: hText(context, 13, color: g.inkMuted),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (specPills.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(spacing: 6, runSpacing: 6, children: specPills),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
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

    return SingleChildScrollView(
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
            children: [
              Expanded(
                child: Text(
                  l10n.printingMaterialsFilterTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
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
                      padding: const EdgeInsetsDirectional.only(
                        end: HoomiSpacing.xs,
                      ),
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
                      padding: const EdgeInsetsDirectional.only(
                        end: HoomiSpacing.xs,
                      ),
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

          HButton(
            full: true,
            label: l10n.apply,
            onPressed: () {
              widget.onApply(
                _selectedType,
                _selectedMaterial,
                _selectedManufacturerId,
              );
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
