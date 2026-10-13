import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../data/location_detail_controller.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';
import 'location_bulk_duplicate_sheet.dart';
import 'location_bulk_maintenance_sheet.dart';
import 'location_permissions.dart';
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

/// Bulk actions for the items selected on a location's detail screen.
///
/// Step 1 lists the actions (one tap each). Actions that need input switch
/// the sheet to a second step; per-item runs (maintenance, duplicate,
/// delete) close the sheet and the detail screen shows their progress.
class LocationBulkActionSheet extends ConsumerStatefulWidget {
  const LocationBulkActionSheet({
    super.key,
    required this.locationId,
    required this.selectedCount,
    this.onExport,
  });

  final String locationId;
  final int selectedCount;

  /// Export is only offered when a handler is provided.
  final VoidCallback? onExport;

  @override
  ConsumerState<LocationBulkActionSheet> createState() =>
      _LocationBulkActionSheetState();
}

class _LocationBulkActionSheetState
    extends ConsumerState<LocationBulkActionSheet> {
  _LocationBulkAction? _action;
  List<String> _selectedIds = const <String>[];
  final _quantity = TextEditingController();
  String? _quantityError;
  bool _submitting = false;

  @override
  void dispose() {
    _quantity.dispose();
    super.dispose();
  }

  LocationDetailController get _controller =>
      ref.read(locationDetailControllerProvider(widget.locationId).notifier);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.lg,
          HoomiSpacing.md,
          HoomiSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.itemsBulkActionTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(l10n.itemsSelectedCount(widget.selectedCount)),
            const SizedBox(height: HoomiSpacing.md),
            if (_action == null)
              ..._buildActionList(context, l10n)
            else
              ..._buildInputStep(context, l10n, _action!),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActionList(BuildContext context, AppLocalizations l10n) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final canEdit = canLocationAction(ref, LocationPerms.itemsEdit);
    final canCreate = canLocationAction(ref, LocationPerms.itemsCreate);
    final canDelete = canLocationAction(ref, LocationPerms.itemsDelete);
    final canMaintain = canLocationAction(ref, LocationPerms.maintenanceCreate);

    Widget tile(
      _LocationBulkAction action,
      IconData icon,
      String label, {
      Color? color,
    }) {
      return ListTile(
        key: ValueKey('bulkAction-${action.name}'),
        contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
        leading: Icon(icon, color: color),
        title: Text(label, style: TextStyle(color: color)),
        onTap: () => _onActionChosen(context, action),
      );
    }

    return [
      if (canEdit) ...[
        tile(
          _LocationBulkAction.setLocation,
          Icons.drive_file_move_outline,
          l10n.locationsUiBulkMove,
        ),
        tile(
          _LocationBulkAction.addTags,
          Icons.new_label_outlined,
          l10n.itemsBulkAddTags,
        ),
        tile(
          _LocationBulkAction.removeTags,
          Icons.label_off_outlined,
          l10n.itemsBulkRemoveTags,
        ),
        tile(
          _LocationBulkAction.setField,
          Icons.numbers,
          l10n.locationsUiBulkSetQuantity,
        ),
      ],
      if (canMaintain)
        tile(
          _LocationBulkAction.createMaintenance,
          Icons.build_outlined,
          l10n.locationsUiBulkMaintenance,
        ),
      if (canCreate)
        tile(
          _LocationBulkAction.duplicate,
          Icons.copy_all_outlined,
          l10n.locationsUiBulkDuplicate,
        ),
      if (widget.onExport != null)
        tile(
          _LocationBulkAction.exportSelected,
          Icons.ios_share,
          l10n.itemsBulkExportSelected,
        ),
      if (canDelete)
        tile(
          _LocationBulkAction.delete,
          Icons.delete_outline,
          l10n.delete,
          color: colors.danger,
        ),
    ];
  }

  List<Widget> _buildInputStep(
    BuildContext context,
    AppLocalizations l10n,
    _LocationBulkAction action,
  ) {
    final taxonomyState = ref.watch(taxonomyControllerProvider);
    final isMove = action == _LocationBulkAction.setLocation;
    final canApply =
        !_submitting &&
        (action == _LocationBulkAction.setField
            ? _quantity.text.trim().isNotEmpty
            : _selectedIds.isNotEmpty);

    return [
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: _submitting
              ? null
              : () => setState(() {
                  _action = null;
                  _selectedIds = const <String>[];
                  _quantity.clear();
                  _quantityError = null;
                }),
          icon: const BackButtonIcon(),
          label: Text(MaterialLocalizations.of(context).backButtonTooltip),
        ),
      ),
      const SizedBox(height: HoomiSpacing.sm),
      if (action == _LocationBulkAction.setField)
        TextField(
          key: const Key('bulkQuantityField'),
          controller: _quantity,
          autofocus: true,
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() => _quantityError = null),
          decoration: InputDecoration(
            labelText: l10n.itemsQuantityFieldLabel,
            errorText: _quantityError,
            errorMaxLines: 2,
          ),
        )
      else
        TaxonomyPickerField(
          label: isMove ? l10n.locationsUiBulkMove : _tagTitle(l10n, action),
          emptyLabel: isMove ? l10n.itemsNoLocations : l10n.itemsNoTags,
          selectedItems: _selectedItems(taxonomyState, action),
          onOpenPicker: () => _showPicker(context, l10n, action),
          onRemove: (id) => setState(() {
            _selectedIds = _selectedIds
                .where((value) => value != id)
                .toList(growable: false);
          }),
        ),
      const SizedBox(height: HoomiSpacing.lg),
      FilledButton(
        key: const Key('bulkApplyButton'),
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
        onPressed: canApply ? () => _applyEdit(context, action) : null,
        child: _submitting
            ? const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(l10n.itemsBulkApply, textAlign: TextAlign.center),
      ),
    ];
  }

  String _tagTitle(AppLocalizations l10n, _LocationBulkAction action) =>
      action == _LocationBulkAction.addTags
      ? l10n.itemsBulkAddTags
      : l10n.itemsBulkRemoveTags;

  Future<void> _onActionChosen(
    BuildContext context,
    _LocationBulkAction action,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    final controller = _controller;
    switch (action) {
      case _LocationBulkAction.setLocation:
      case _LocationBulkAction.addTags:
      case _LocationBulkAction.removeTags:
        setState(() => _action = action);
        await _showPicker(context, l10n, action);
      case _LocationBulkAction.setField:
        setState(() => _action = action);
      case _LocationBulkAction.createMaintenance:
        final body = await showModalBottomSheet<MaintenanceEntryCreate>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (sheetContext) => LocationBulkMaintenanceSheet(
            count: widget.selectedCount,
            onSubmit: (body) => Navigator.of(sheetContext).pop(body),
          ),
        );
        if (body == null) return;
        navigator.pop();
        _report(messenger, l10n, await controller.bulkCreateMaintenance(body));
      case _LocationBulkAction.duplicate:
        final request = await showModalBottomSheet<ItemDuplicateRequest>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (sheetContext) => LocationBulkDuplicateSheet(
            count: widget.selectedCount,
            onSubmit: (req) => Navigator.of(sheetContext).pop(req),
          ),
        );
        if (request == null) return;
        navigator.pop();
        _report(
          messenger,
          l10n,
          await controller.bulkDuplicate(copyPrefix: request.copyPrefix),
        );
      case _LocationBulkAction.delete:
        if (!await _confirmDelete(context)) return;
        navigator.pop();
        _report(messenger, l10n, await controller.bulkDelete());
      case _LocationBulkAction.exportSelected:
        navigator.pop();
        widget.onExport?.call();
    }
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.locationBulkDeleteConfirm(widget.selectedCount),
        description: l10n.locationBulkDeleteDescription,
        destructiveLabel: l10n.delete,
        onConfirm: () => confirmed = true,
      ),
    );
    return confirmed;
  }

  /// Runs a single bulk-edit request (move / tags / quantity) and reports
  /// the outcome; the sheet stays open when nothing applied.
  Future<void> _applyEdit(
    BuildContext context,
    _LocationBulkAction action,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = _controller;
    if (action == _LocationBulkAction.setField) {
      final value = int.tryParse(_quantity.text.trim());
      if (value == null || value < 0) {
        setState(() => _quantityError = l10n.locationsUiBulkQuantityInvalid);
        return;
      }
    }
    final messenger = ScaffoldMessenger.maybeOf(context);
    final navigator = Navigator.of(context);
    setState(() => _submitting = true);
    final BulkOutcome outcome;
    switch (action) {
      case _LocationBulkAction.setLocation:
        outcome = await controller.bulkSetLocation(_selectedIds.first);
      case _LocationBulkAction.addTags:
        outcome = await controller.bulkAddTags(_selectedIds);
      case _LocationBulkAction.removeTags:
        outcome = await controller.bulkRemoveTags(_selectedIds);
      case _LocationBulkAction.setField:
        outcome = await controller.bulkSetField(_quantity.text.trim());
      default:
        return;
    }
    _report(messenger, l10n, outcome);
    if (outcome.succeeded == 0 && outcome.failed > 0) {
      // Nothing applied: keep the sheet open so the user can retry.
      if (mounted) setState(() => _submitting = false);
      return;
    }
    if (mounted) navigator.pop();
  }

  /// Snackbar summary of a finished bulk run.
  static void _report(
    ScaffoldMessengerState? messenger,
    AppLocalizations l10n,
    BulkOutcome outcome,
  ) {
    if (messenger == null || outcome.attempted == 0) return;
    final message = outcome.succeeded == 0
        ? l10n.locationBulkFailed
        : outcome.hasFailures
        ? l10n.locationBulkPartial(outcome.succeeded, outcome.failed)
        : l10n.locationBulkDone(outcome.succeeded);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(behavior: SnackBarBehavior.floating, content: Text(message)),
      );
  }

  List<TaxonomyPickerSelection> _selectedItems(
    TaxonomyState state,
    _LocationBulkAction action,
  ) {
    final labelsById = action == _LocationBulkAction.setLocation
        ? _locationLabels(state)
        : {for (final tag in state.tags) tag.id: tag.name};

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

  Future<void> _showPicker(
    BuildContext context,
    AppLocalizations l10n,
    _LocationBulkAction action,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (sheetContext) {
        if (action == _LocationBulkAction.setLocation) {
          return LocationSingleSelectPicker(
            initialSelectedId: _selectedIds.isEmpty ? null : _selectedIds.first,
            title: l10n.itemsBulkSetLocation,
            applyLabel: l10n.itemsBulkApply,
            onApply: (id) => setState(() {
              _selectedIds = id == null ? const <String>[] : <String>[id];
            }),
          );
        }
        return TagMultiSelectPicker(
          initialSelectedIds: _selectedIds,
          title: _tagTitle(l10n, action),
          applyLabel: l10n.itemsBulkApply,
          onApply: (ids) => setState(() => _selectedIds = ids),
        );
      },
    );
  }
}
