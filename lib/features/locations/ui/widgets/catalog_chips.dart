import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../data/location_catalog_controller.dart';
import '../../models/location_models.dart';

enum CatalogChipMode { edit, display }

class CatalogChips extends ConsumerStatefulWidget {
  const CatalogChips({
    super.key,
    required this.itemTypes,
    required this.assignedModules,
    required this.onItemTypesChanged,
    required this.onAssignedModulesChanged,
    this.mode = CatalogChipMode.edit,
    this.showHeaders = true,
    this.scroll = false,
  });

  final List<String> itemTypes;
  final List<String> assignedModules;
  final CatalogChipMode mode;
  final bool showHeaders;
  final bool scroll;
  final ValueChanged<List<String>> onItemTypesChanged;
  final ValueChanged<List<String>> onAssignedModulesChanged;

  @override
  ConsumerState<CatalogChips> createState() => _CatalogChipsState();
}

class _CatalogChipsState extends ConsumerState<CatalogChips> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(locationCatalogProvider.notifier).loadIfNeeded();
    });
  }

  List<ItemTypeSpec> _allTypes(LocationCatalog catalog) {
    return [...catalog.core, ...catalog.modules.expand((m) => m.types)];
  }

  List<ItemTypeSpecGroup> _modules(LocationCatalog catalog) => catalog.modules;

  String _labelForType(ItemTypeSpec spec) =>
      catalogTypeLabel(AppLocalizations.of(context)!, spec.key, spec.label);

  String _labelForModule(ItemTypeSpecGroup group) => catalogModuleLabel(
    AppLocalizations.of(context)!,
    group.moduleId,
    group.name,
  );

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(locationCatalogProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    final types = _allTypes(state.catalog);
    final modules = _modules(state.catalog);
    final empty = types.isEmpty && modules.isEmpty;

    // Keep selected values the catalog no longer lists visible, so they can
    // still be seen and deselected.
    final typeItems = [
      for (final t in types)
        _ChipItem(
          key: t.key,
          label: _labelForType(t),
          selected: widget.itemTypes.contains(t.key),
        ),
      for (final key in widget.itemTypes)
        if (!types.any((t) => t.key == key))
          _ChipItem(
            key: key,
            label: catalogTypeLabel(l10n, key, key),
            selected: true,
          ),
    ];
    final moduleItems = [
      for (final m in modules)
        _ChipItem(
          key: m.moduleId,
          label: _labelForModule(m),
          selected: widget.assignedModules.contains(m.moduleId),
        ),
      for (final id in widget.assignedModules)
        if (!modules.any((m) => m.moduleId == id))
          _ChipItem(
            key: id,
            label: catalogModuleLabel(l10n, id, id),
            selected: true,
          ),
    ];

    void toggleType(String key) {
      final next = List<String>.from(widget.itemTypes);
      if (!next.remove(key)) next.add(key);
      widget.onItemTypesChanged(next);
    }

    void toggleModule(String key) {
      final next = List<String>.from(widget.assignedModules);
      if (!next.remove(key)) next.add(key);
      widget.onAssignedModulesChanged(next);
    }

    final children = <Widget>[];
    if (widget.showHeaders) {
      children.addAll([
        _SectionLabel(
          text: l10n.locationsCatalogStoresLabel,
          color: colors.inkSoft,
        ),
        const SizedBox(height: HoomiSpacing.xs),
        _ChipWrap(
          items: typeItems,
          mode: widget.mode,
          emptyHint: state.loaded && empty
              ? l10n.locationsCatalogEmptyHint
              : null,
          onTap: toggleType,
        ),
        if (moduleItems.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.md),
          _SectionLabel(
            text: l10n.locationsCatalogUsedByLabel,
            color: colors.inkSoft,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          _ChipWrap(items: moduleItems, mode: widget.mode, onTap: toggleModule),
        ],
      ]);
    } else {
      children.addAll([
        _ChipWrap(items: typeItems, mode: widget.mode, onTap: toggleType),
        if (typeItems.isNotEmpty && moduleItems.isNotEmpty)
          const SizedBox(height: HoomiSpacing.xs),
        _ChipWrap(items: moduleItems, mode: widget.mode, onTap: toggleModule),
      ]);
    }

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );

    if (widget.scroll) {
      return SingleChildScrollView(child: body);
    }
    return body;
  }
}

/// Localized name for a catalog item-type key. The backend only sends an
/// English label; unknown (newer) keys fall back to it.
String catalogTypeLabel(AppLocalizations l10n, String key, String fallback) {
  return switch (key) {
    'food' => l10n.locationsCatalogTypeFoodHeader,
    'supplies' => l10n.locationsCatalogTypeSuppliesHeader,
    'other' => l10n.locationsCatalogTypeOtherHeader,
    'filament' => l10n.catalogTypeFilament,
    'resin' => l10n.catalogTypeResin,
    'spool' => l10n.catalogTypeSpool,
    'spare' => l10n.catalogTypeSpare,
    'receipt' => l10n.catalogTypeReceipt,
    'ingredient' => l10n.catalogTypeIngredient,
    'cleaning' => l10n.catalogTypeCleaning,
    'hardware' => l10n.catalogTypeHardware,
    'office' => l10n.catalogTypeOffice,
    'clothing' => l10n.catalogTypeClothing,
    'shoes' => l10n.catalogTypeShoes,
    'accessory' => l10n.catalogTypeAccessory,
    'watch' => l10n.catalogTypeWatch,
    'bag' => l10n.catalogTypeBag,
    'jewelry' => l10n.catalogTypeJewelry,
    'perfume' => l10n.catalogTypePerfume,
    'meter' => l10n.catalogTypeMeter,
    _ => fallback.isNotEmpty ? fallback : key,
  };
}

/// Localized module name for a catalog module id (same ids as
/// [HoomiModule]); falls back to the backend's English name.
String catalogModuleLabel(
  AppLocalizations l10n,
  String moduleId,
  String fallback,
) {
  for (final module in HoomiModule.values) {
    if (module.id == moduleId) return module.shortLabel(l10n);
  }
  return fallback.isNotEmpty ? fallback : moduleId;
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: color),
    );
  }
}

class _ChipItem {
  const _ChipItem({
    required this.key,
    required this.label,
    required this.selected,
  });

  final String key;
  final String label;
  final bool selected;
}

class _ChipWrap extends StatelessWidget {
  const _ChipWrap({
    required this.items,
    required this.mode,
    required this.onTap,
    this.emptyHint,
  });

  final List<_ChipItem> items;
  final CatalogChipMode mode;
  final ValueChanged<String> onTap;
  final String? emptyHint;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      if (emptyHint == null) return const SizedBox.shrink();
      return Text(
        emptyHint!,
        style: TextStyle(
          fontSize: 12,
          color: Theme.of(context).extension<HoomiColors>()!.inkSoft,
        ),
      );
    }

    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.xs,
      children: [
        for (final item in items)
          FilterChip(
            label: Text(item.label),
            selected: item.selected,
            showCheckmark: false,
            onSelected: mode == CatalogChipMode.edit
                ? (_) => onTap(item.key)
                : null,
            visualDensity: VisualDensity.compact,
          ),
      ],
    );
  }
}

/// Read-only badges for selected catalog entries. Used in headers
/// (location detail) and the active filter chip row.
class CatalogBadges extends ConsumerWidget {
  const CatalogBadges({
    super.key,
    required this.itemTypes,
    required this.assignedModules,
  });

  final List<String> itemTypes;
  final List<String> assignedModules;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (itemTypes.isEmpty && assignedModules.isEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context)!;
    final catalog = ref.watch(locationCatalogProvider).catalog;
    final typeByKey = <String, String>{
      for (final t in [
        ...catalog.core,
        ...catalog.modules.expand((m) => m.types),
      ])
        t.key: t.label,
    };
    final moduleById = <String, String>{
      for (final m in catalog.modules) m.moduleId: m.name,
    };

    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.xs,
      children: [
        for (final key in itemTypes)
          Chip(
            label: Text(catalogTypeLabel(l10n, key, typeByKey[key] ?? key)),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        for (final id in assignedModules)
          Chip(
            label: Text(catalogModuleLabel(l10n, id, moduleById[id] ?? id)),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
      ],
    );
  }
}
