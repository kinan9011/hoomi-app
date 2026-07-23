import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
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
    return [
      ...catalog.core,
      ...catalog.modules.expand((m) => m.types),
    ];
  }

  List<ItemTypeSpecGroup> _modules(LocationCatalog catalog) => catalog.modules;

  String _labelForType(ItemTypeSpec spec) {
    return _localized(spec.key, fallback: spec.label);
  }

  String _labelForModule(ItemTypeSpecGroup group) => group.name;

  String _localized(String key, {required String fallback}) {
    final l10n = AppLocalizations.of(context);
    if (l10n == null) return fallback;
    final localized = _localizedLookup(l10n, 'locationsCatalogType${_pascal(key)}');
    return localized ?? fallback;
  }

  String? _localizedLookup(AppLocalizations l10n, String key) {
    try {
      // ponytail: l10n getters are codegen; we forward to a single helper so
      // unknown keys don't crash the chip row.
      return _lookupL10n(l10n, key);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(locationCatalogProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    final types = _allTypes(state.catalog);
    final modules = _modules(state.catalog);
    final empty = state.catalog.core.isEmpty && state.catalog.modules.isEmpty;

    final chips = <Widget>[
      if (widget.showHeaders) ...[
        _SectionLabel(
          text: l10n.locationsCatalogStoresLabel,
          color: colors.inkSoft,
        ),
        const SizedBox(height: HoomiSpacing.xs),
        _ChipWrap(
          items: [
            for (final t in types)
              _ChipItem(
                key: 't:${t.key}',
                label: _labelForType(t),
                selected: widget.itemTypes.contains(t.key),
              ),
          ],
          mode: widget.mode,
          emptyHint: state.loaded && empty
              ? l10n.locationsCatalogEmptyHint
              : null,
          onTap: (key) {
            final next = List<String>.from(widget.itemTypes);
            if (!next.remove(key)) next.add(key);
            widget.onItemTypesChanged(next);
          },
        ),
        const SizedBox(height: HoomiSpacing.md),
        _SectionLabel(
          text: l10n.locationsCatalogUsedByLabel,
          color: colors.inkSoft,
        ),
        const SizedBox(height: HoomiSpacing.xs),
        _ChipWrap(
          items: [
            for (final m in modules)
              _ChipItem(
                key: 'm:${m.moduleId}',
                label: _labelForModule(m),
                selected: widget.assignedModules.contains(m.moduleId),
              ),
          ],
          mode: widget.mode,
          emptyHint: state.loaded && empty
              ? l10n.locationsCatalogEmptyHint
              : null,
          onTap: (key) {
            final next = List<String>.from(widget.assignedModules);
            if (!next.remove(key)) next.add(key);
            widget.onAssignedModulesChanged(next);
          },
        ),
      ] else ...[
        _ChipWrap(
          items: [
            for (final t in types)
              _ChipItem(
                key: 't:${t.key}',
                label: _labelForType(t),
                selected: widget.itemTypes.contains(t.key),
              ),
          ],
          mode: widget.mode,
          onTap: (key) {
            final next = List<String>.from(widget.itemTypes);
            if (!next.remove(key)) next.add(key);
            widget.onItemTypesChanged(next);
          },
        ),
        _ChipWrap(
          items: [
            for (final m in modules)
              _ChipItem(
                key: 'm:${m.moduleId}',
                label: _labelForModule(m),
                selected: widget.assignedModules.contains(m.moduleId),
              ),
          ],
          mode: widget.mode,
          onTap: (key) {
            final next = List<String>.from(widget.assignedModules);
            if (!next.remove(key)) next.add(key);
            widget.onAssignedModulesChanged(next);
          },
        ),
      ],
    ];

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: chips,
    );

    if (widget.scroll) {
      return SingleChildScrollView(child: body);
    }
    return body;
  }
}

String _pascal(String input) {
  if (input.isEmpty) return input;
  return input[0].toUpperCase() + input.substring(1);
}

String? _lookupL10n(AppLocalizations l10n, String key) {
  // ponytail: codegen l10n has no dynamic getter — fall back to the key when
  // we haven't shipped a per-type translation. The catalog Label is the
  // canonical English name in the meantime.
  switch (key) {
    case 'locationsCatalogTypeFood':
      return l10n.locationsCatalogTypeFoodHeader;
    case 'locationsCatalogTypeSupplies':
      return l10n.locationsCatalogTypeSuppliesHeader;
    case 'locationsCatalogTypeOther':
      return l10n.locationsCatalogTypeOtherHeader;
    default:
      return null;
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: color,
      ),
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
    final catalog = ref.watch(locationCatalogProvider).catalog;
    final typeByKey = <String, String>{
      for (final t in [...catalog.core, ...catalog.modules.expand((m) => m.types)])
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
            label: Text(typeByKey[key] ?? key),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        for (final id in assignedModules)
          Chip(
            label: Text(moduleById[id] ?? id),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
      ],
    );
  }
}
