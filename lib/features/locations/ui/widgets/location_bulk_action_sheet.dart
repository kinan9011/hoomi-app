import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/location_detail_controller.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';
import 'location_bulk_duplicate_sheet.dart';
import 'location_bulk_maintenance_sheet.dart';
import 'taxonomy_picker.dart';
import 'taxonomy_picker_field.dart';

enum _LocationBulkAction {
  setLocation,
  addTags,
  removeTags,
  setField,
  createMaintenance,
  duplicate,
  delete,
  exportSelected,
}

class LocationBulkActionSheet extends ConsumerStatefulWidget {
  const LocationBulkActionSheet({
    super.key,
    required this.locationId,
    required this.selectedCount,
    this.onExport,
  });

  final String locationId;
  final int selectedCount;
  final VoidCallback? onExport;

  @override
  ConsumerState<LocationBulkActionSheet> createState() =>
      _LocationBulkActionSheetState();
}

class _LocationBulkActionSheetState
    extends ConsumerState<LocationBulkActionSheet> {
  _LocationBulkAction _action = _LocationBulkAction.setLocation;
  List<String> _selectedIds = const <String>[];
  final _quantity = TextEditingController();

  @override
  void dispose() {
    _quantity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.itemsBulkActionTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(l10n.itemsSelectedCount(widget.selectedCount)),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<_LocationBulkAction>(
              key: const Key('bulkActionDropdown'),
              initialValue: _action,
              decoration: InputDecoration(
                labelText: l10n.itemsBulkChooseAction,
              ),
              items: const [
                DropdownMenuItem(
                  value: _LocationBulkAction.setLocation,
                  child: Text('Move'),
                ),
                DropdownMenuItem(
                  value: _LocationBulkAction.addTags,
                  child: Text('Add tags'),
                ),
                DropdownMenuItem(
                  value: _LocationBulkAction.removeTags,
                  child: Text('Remove tags'),
                ),
                DropdownMenuItem(
                  value: _LocationBulkAction.setField,
                  child: Text('Set field'),
                ),
                DropdownMenuItem(
                  value: _LocationBulkAction.createMaintenance,
                  child: Text('Create maintenance'),
                ),
                DropdownMenuItem(
                  value: _LocationBulkAction.duplicate,
                  child: Text('Duplicate'),
                ),
                DropdownMenuItem(
                  value: _LocationBulkAction.delete,
                  child: Text('Delete'),
                ),
                DropdownMenuItem(
                  value: _LocationBulkAction.exportSelected,
                  child: Text('Export'),
                ),
              ],
              onChanged: (v) {
                if (v != null) {
                  setState(() {
                    _action = v;
                    _selectedIds = const <String>[];
                    _quantity.clear();
                  });
                }
              },
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (_needsBodyPicker(_action))
              TaxonomyPickerField(
                label: _action == _LocationBulkAction.setLocation
                    ? l10n.itemsLocationIdsLabel
                    : l10n.itemsTagIdsLabel,
                emptyLabel: _action == _LocationBulkAction.setLocation
                    ? l10n.itemsNoLocations
                    : l10n.itemsNoTags,
                selectedItems: _selectedItems(taxonomyState),
                onOpenPicker: () => _showPicker(context, l10n),
                onRemove: (id) => setState(() {
                  _selectedIds = _selectedIds
                      .where((value) => value != id)
                      .toList(growable: false);
                }),
              )
            else if (_action == _LocationBulkAction.setField)
              TextField(
                controller: _quantity,
                decoration: InputDecoration(
                  labelText: l10n.itemsQuantityFieldLabel,
                ),
              ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              onPressed: () => _onSubmit(context),
              child: Text(l10n.itemsBulkApply),
            ),
          ],
        ),
      ),
    );
  }

  bool _needsBodyPicker(_LocationBulkAction a) =>
      a == _LocationBulkAction.setLocation ||
      a == _LocationBulkAction.addTags ||
      a == _LocationBulkAction.removeTags;

  Future<void> _onSubmit(BuildContext context) async {
    final controller = ref.read(
      locationDetailControllerProvider(widget.locationId).notifier,
    );

    switch (_action) {
      case _LocationBulkAction.setLocation:
        if (_selectedIds.isEmpty) return;
        await controller.bulkSetLocation(_selectedIds.first);
      case _LocationBulkAction.addTags:
        if (_selectedIds.isEmpty) return;
        await controller.bulkAddTags(_selectedIds);
      case _LocationBulkAction.removeTags:
        if (_selectedIds.isEmpty) return;
        await controller.bulkRemoveTags(_selectedIds);
      case _LocationBulkAction.setField:
        final value = _quantity.text.trim();
        if (value.isEmpty) return;
        await controller.bulkSetField(value);
      case _LocationBulkAction.createMaintenance:
        Navigator.of(context).pop();
        if (!context.mounted) return;
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (sheetContext) => LocationBulkMaintenanceSheet(
            count: widget.selectedCount,
            onSubmit: (body) {
              Navigator.of(sheetContext).pop();
              controller.bulkCreateMaintenance(body);
            },
          ),
        );
        return;
      case _LocationBulkAction.duplicate:
        Navigator.of(context).pop();
        if (!context.mounted) return;
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (sheetContext) => LocationBulkDuplicateSheet(
            count: widget.selectedCount,
            onSubmit: (req) {
              Navigator.of(sheetContext).pop();
              controller.bulkDuplicate(nameSuffix: req.nameSuffix);
            },
          ),
        );
        return;
      case _LocationBulkAction.delete:
        Navigator.of(context).pop();
        await controller.bulkDelete();
        return;
      case _LocationBulkAction.exportSelected:
        Navigator.of(context).pop();
        widget.onExport?.call();
        return;
    }

    if (context.mounted) Navigator.of(context).pop();
  }

  List<TaxonomyPickerSelection> _selectedItems(TaxonomyState state) {
    final labelsById = switch (_action) {
      _LocationBulkAction.setLocation => _locationLabels(state),
      _LocationBulkAction.addTags ||
      _LocationBulkAction.removeTags => _tagLabels(state),
      _ => const <String, String>{},
    };

    return _selectedIds
        .map(
          (id) => TaxonomyPickerSelection(
            id: id,
            label: labelsById[id] ?? id,
            isStale: !labelsById.containsKey(id),
          ),
        )
        .toList(growable: false);
  }

  Map<String, String> _locationLabels(TaxonomyState state) {
    final labels = <String, String>{};
    void visit(List<LocationTreeNode> nodes) {
      for (final node in nodes) {
        labels[node.id] = node.name;
        visit(node.children);
      }
    }

    visit(state.locationTree);
    return labels;
  }

  Map<String, String> _tagLabels(TaxonomyState state) {
    return {for (final tag in state.tags) tag.id: tag.name};
  }

  Future<void> _showPicker(BuildContext context, AppLocalizations l10n) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) {
        return switch (_action) {
          _LocationBulkAction.setLocation => LocationSingleSelectPicker(
            initialSelectedId: _selectedIds.isEmpty ? null : _selectedIds.first,
            title: l10n.itemsBulkSetLocation,
            applyLabel: l10n.itemsBulkApply,
            onApply: (id) => setState(() {
              _selectedIds = id == null ? const <String>[] : <String>[id];
            }),
          ),
          _LocationBulkAction.addTags ||
          _LocationBulkAction.removeTags => TagMultiSelectPicker(
            initialSelectedIds: _selectedIds,
            title: _action == _LocationBulkAction.addTags
                ? l10n.itemsBulkAddTags
                : l10n.itemsBulkRemoveTags,
            applyLabel: l10n.itemsBulkApply,
            onApply: (ids) => setState(() => _selectedIds = ids),
          ),
          _ => const SizedBox.shrink(),
        };
      },
    );
  }
}
