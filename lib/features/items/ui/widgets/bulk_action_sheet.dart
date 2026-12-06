import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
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
    // int.tryParse also takes "0x10" and "-0"; the backend wants digits.
    final quantityValid = RegExp(r'^\d+$').hasMatch(quantityText);
    // Apply stays disabled until the action has a value; the backend
    // rejects an empty value with a 4xx the user never saw explained.
    final hasValue = switch (_action) {
      BulkEditAction.setField => quantityValid,
      BulkEditAction.setArchived || BulkEditAction.delete => true,
      _ => _selectedIds.isNotEmpty,
    };

    final g = context.glass;
    final result = state.lastBulkEditResult;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, viewInsets.bottom + 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.itemsBulkActionTitle,
              style: hText(context, 22, weight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.itemsSelectedCount(state.selectedItemIds.length),
              style: hText(context, 14.5, color: g.inkSoft),
            ),
            SecTitle(title: l10n.itemsBulkChooseAction),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (value, label) in [
                  (BulkEditAction.setLocation, l10n.itemsBulkSetLocation),
                  (BulkEditAction.addTags, l10n.itemsBulkAddTags),
                  (BulkEditAction.removeTags, l10n.itemsBulkRemoveTags),
                  (BulkEditAction.setField, l10n.itemsBulkSetField),
                  (BulkEditAction.setArchived, l10n.itemsBulkSetArchived),
                ])
                  HChip(
                    label: label,
                    selected: _action == value,
                    onTap: isSubmitting
                        ? null
                        : () => setState(() {
                            _action = value;
                            _selectedIds = const <String>[];
                            _quantityController.clear();
                          }),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            if (_action == BulkEditAction.setArchived)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.itemsBulkArchivedSwitch,
                      style: hText(context, 15.5),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // HToggle has no disabled state: dim and lock it while
                  // the bulk edit runs.
                  Opacity(
                    opacity: isSubmitting ? 0.4 : 1,
                    child: IgnorePointer(
                      ignoring: isSubmitting,
                      child: HToggle(
                        value: _archived,
                        semanticLabel: l10n.itemsBulkArchivedSwitch,
                        onChanged: (value) {
                          if (!isSubmitting) setState(() => _archived = value);
                        },
                      ),
                    ),
                  ),
                ],
              )
            else if (_action == BulkEditAction.setField) ...[
              // Whole numbers only: the backend scans "%d", so "2.5" was
              // silently stored as 2; anything else shows the error below.
              // HField's hint goes away once typed; keep the name for a11y.
              Semantics(
                label: l10n.itemsQuantityFieldLabel,
                child: HField(
                  controller: _quantityController,
                  hint: l10n.itemsQuantityFieldLabel,
                  keyboardType: TextInputType.number,
                  onChanged: (_) => setState(() {}),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 16, 0),
                child: Text(
                  quantityText.isEmpty || quantityValid
                      ? l10n.itemsListQuantityHelper
                      : l10n.itemsListQuantityInvalid,
                  style: hText(
                    context,
                    13,
                    color: quantityText.isEmpty || quantityValid
                        ? g.inkSoft
                        : g.danger.fg,
                  ),
                ),
              ),
            ] else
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
            if (result != null) ...[
              const SizedBox(height: 16),
              Text(
                result.errors.isEmpty
                    ? l10n.itemsBulkSuccess(result.updated)
                    : l10n.itemsBulkPartialSuccess(result.updated),
                style: hText(context, 14.5),
              ),
              if (result.errors.isNotEmpty)
                Text(
                  l10n.itemsListBulkEditErrors(result.errors.length),
                  style: hText(context, 14.5, color: g.danger.fg),
                ),
            ],
            if (state.bulkEditError != null) ...[
              const SizedBox(height: 16),
              Text(
                l10n.itemsBulkFailure,
                style: hText(context, 14.5, color: g.danger.fg),
              ),
            ],
            const SizedBox(height: 24),
            HButton(
              full: true,
              label: isSubmitting
                  ? l10n.itemsBulkSubmitting
                  : l10n.itemsBulkApply,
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
            ),
            if (widget.onExport != null) ...[
              const SizedBox(height: 8),
              HButton.glass(
                full: true,
                icon: Icons.download_rounded,
                label: l10n.itemsBulkExportSelected,
                onPressed: () {
                  Navigator.of(context).pop();
                  widget.onExport?.call();
                },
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
