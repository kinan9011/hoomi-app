import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../locations/data/taxonomy_controller.dart';
import '../../../locations/models/location_models.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../../locations/ui/widgets/taxonomy_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/items_controller.dart';
import '../../models/item_models.dart';

class BulkActionSheet extends ConsumerStatefulWidget {
  const BulkActionSheet({super.key, this.onExport});

  final VoidCallback? onExport;

  @override
  ConsumerState<BulkActionSheet> createState() => _BulkActionSheetState();
}

class _BulkActionSheetState extends ConsumerState<BulkActionSheet> {
  BulkEditAction _action = BulkEditAction.setLocation;
  List<String> _selectedIds = const <String>[];
  bool _archived = true;
  late final TextEditingController _quantityController;

  @override
  void initState() {
    super.initState();
    _quantityController = TextEditingController();
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemsControllerProvider);
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(itemsControllerProvider.notifier);
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final isSubmitting = state.bulkEditStatus == BulkEditStatus.submitting;
    final quantityText = _quantityController.text.trim();
    final quantityValid =
        (int.tryParse(quantityText) ?? -1) >= 0 && quantityText.isNotEmpty;
    // Apply stays disabled until the action has a value; the backend
    // rejects an empty value with a 4xx the user never saw explained.
    final hasValue = switch (_action) {
      BulkEditAction.setField => quantityValid,
      BulkEditAction.setArchived || BulkEditAction.delete => true,
      _ => _selectedIds.isNotEmpty,
    };

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.itemsBulkActionTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.itemsSelectedCount(state.selectedItemIds.length),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<BulkEditAction>(
              initialValue: _action,
              decoration: InputDecoration(
                labelText: l10n.itemsBulkChooseAction,
              ),
              items: [
                DropdownMenuItem(
                  value: BulkEditAction.setLocation,
                  child: Text(l10n.itemsBulkSetLocation),
                ),
                DropdownMenuItem(
                  value: BulkEditAction.addTags,
                  child: Text(l10n.itemsBulkAddTags),
                ),
                DropdownMenuItem(
                  value: BulkEditAction.removeTags,
                  child: Text(l10n.itemsBulkRemoveTags),
                ),
                DropdownMenuItem(
                  value: BulkEditAction.setField,
                  child: Text(l10n.itemsBulkSetField),
                ),
                DropdownMenuItem(
                  value: BulkEditAction.setArchived,
                  child: Text(l10n.itemsBulkSetArchived),
                ),
              ],
              onChanged: isSubmitting
                  ? null
                  : (value) {
                      if (value != null) {
                        setState(() {
                          _action = value;
                          _selectedIds = const <String>[];
                          _quantityController.clear();
                        });
                      }
                    },
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (_action == BulkEditAction.setArchived)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.itemsBulkArchivedSwitch),
                value: _archived,
                onChanged: isSubmitting
                    ? null
                    : (value) => setState(() => _archived = value),
              )
            else if (_action == BulkEditAction.setField)
              TextField(
                controller: _quantityController,
                // Whole numbers only: the backend scans "%d", so "2.5" was
                // silently stored as 2.
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: l10n.itemsQuantityFieldLabel,
                  helperText: l10n.itemsListQuantityHelper,
                  helperMaxLines: 2,
                  errorText: quantityText.isEmpty || quantityValid
                      ? null
                      : l10n.itemsListQuantityInvalid,
                ),
              )
            else
              TaxonomyPickerField(
                label: _action == BulkEditAction.setLocation
                    ? l10n.itemsLocationIdsLabel
                    : l10n.itemsTagIdsLabel,
                emptyLabel: _action == BulkEditAction.setLocation
                    ? l10n.itemsNoLocations
                    : l10n.itemsNoTags,
                selectedItems: _selectedItems(taxonomyState),
                onOpenPicker: () => _showPicker(context, l10n),
                onRemove: (id) => setState(() {
                  _selectedIds = _selectedIds
                      .where((value) => value != id)
                      .toList(growable: false);
                }),
              ),
            if (state.lastBulkEditResult != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                state.lastBulkEditResult!.errors.isEmpty
                    ? l10n.itemsBulkSuccess(state.lastBulkEditResult!.updated)
                    : l10n.itemsBulkPartialSuccess(
                        state.lastBulkEditResult!.updated,
                      ),
              ),
              if (state.lastBulkEditResult!.errors.isNotEmpty)
                Text(
                  l10n.itemsListBulkEditErrors(
                    state.lastBulkEditResult!.errors.length,
                  ),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
            if (state.bulkEditError != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.itemsBulkFailure,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: HoomiSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: isSubmitting || !hasValue
                    ? null
                    : () async {
                        final value = switch (_action) {
                          BulkEditAction.setLocation =>
                            _selectedIds.isEmpty ? '' : _selectedIds.first,
                          BulkEditAction.addTags ||
                          BulkEditAction.removeTags => _selectedIds.join(','),
                          BulkEditAction.setField =>
                            'quantity:${_quantityController.text.trim()}',
                          BulkEditAction.setArchived => '$_archived',
                          BulkEditAction.delete => '',
                        };
                        await controller.applyBulkEdit(_action, value);
                        if (context.mounted &&
                            ref.read(itemsControllerProvider).bulkEditStatus !=
                                BulkEditStatus.failure) {
                          Navigator.of(context).pop();
                        }
                      },
                child: Text(
                  isSubmitting ? l10n.itemsBulkSubmitting : l10n.itemsBulkApply,
                ),
              ),
            ),
            if (widget.onExport != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.download_outlined),
                  label: Text(l10n.itemsBulkExportSelected),
                  onPressed: () {
                    Navigator.of(context).pop();
                    widget.onExport?.call();
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<TaxonomyPickerSelection> _selectedItems(TaxonomyState state) {
    final labelsById = switch (_action) {
      BulkEditAction.setLocation => _locationLabels(state),
      BulkEditAction.addTags || BulkEditAction.removeTags => _tagLabels(state),
      BulkEditAction.setField ||
      BulkEditAction.setArchived ||
      BulkEditAction.delete => const <String, String>{},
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
      builder: (context) {
        return switch (_action) {
          BulkEditAction.setLocation => LocationSingleSelectPicker(
            initialSelectedId: _selectedIds.isEmpty ? null : _selectedIds.first,
            title: l10n.itemsBulkSetLocation,
            applyLabel: l10n.itemsBulkApply,
            onApply: (id) => setState(() {
              _selectedIds = id == null ? const <String>[] : <String>[id];
            }),
          ),
          BulkEditAction.addTags ||
          BulkEditAction.removeTags => TagMultiSelectPicker(
            initialSelectedIds: _selectedIds,
            title: _action == BulkEditAction.addTags
                ? l10n.itemsBulkAddTags
                : l10n.itemsBulkRemoveTags,
            applyLabel: l10n.itemsBulkApply,
            onApply: (ids) => setState(() => _selectedIds = ids),
          ),
          BulkEditAction.setField ||
          BulkEditAction.setArchived ||
          BulkEditAction.delete => const SizedBox.shrink(),
        };
      },
    );
  }
}
