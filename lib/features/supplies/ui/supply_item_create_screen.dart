// ─── DIVERGENCE GUARD #4 ────────────────────────────────────────────────────
// SuppliesItemUpdate silently ignores `quantity`, `expiryDate`, `price` on
// PUT /api/v1/supplies/items/{id}. The Go struct in
// backend/repo/repo_supplies_items.go:72-82 only writes metadata fields.
// Aggregate stock is derived from active batches server-side.
//
// To change stock:
//   - ADD stock: PATCH /supplies/items/{id}/restock (creates a new batch)
//   - REMOVE stock: delete a batch via batch sub-routes
//
// This screen MUST NOT send quantity/expiryDate/price in SupplyItemCreate.
// See _doSubmit below for the explicit field whitelist.
// Reference: Hoomi-Test/hoomi/modules/pantry/docs/api/divergences.md (#4)
// ──────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/pantry/pantry_enums.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/supplies_categories_controller.dart';
import '../data/supplies_controller.dart';
import '../data/supplies_detail_controller.dart';
import '../models/supplies_models.dart';
import 'widgets/supplies_category_picker_sheet.dart';

class SupplyItemCreateScreen extends ConsumerStatefulWidget {
  const SupplyItemCreateScreen({super.key, this.initial});

  /// When provided, the screen renders in edit mode and submits via
  /// `SuppliesController.updateItem` instead of `createItem`.
  final SupplyItemOut? initial;

  @override
  ConsumerState<SupplyItemCreateScreen> createState() =>
      _SupplyItemCreateScreenState();
}

class _SupplyItemCreateScreenState
    extends ConsumerState<SupplyItemCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _notesCtrl;
  late final TextEditingController _lowStockCtrl;
  late final TextEditingController _batchQtyCtrl;

  PantryUnit _selectedUnit = PantryUnit.piece;
  String? _selectedCategoryId;
  String? _selectedLocationId;
  DateTime? _batchPurchaseDate;
  bool _batchExpanded = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _nameCtrl = TextEditingController(text: initial?.name ?? '');
    _descCtrl = TextEditingController(text: initial?.description ?? '');
    _notesCtrl = TextEditingController(text: initial?.notes ?? '');
    _lowStockCtrl = TextEditingController(
      text: (initial?.lowStockThreshold ?? 0).toString(),
    );
    _batchQtyCtrl = TextEditingController();
    _selectedUnit = initial?.unit ?? PantryUnit.piece;
    _selectedCategoryId = initial?.categoryId;
    _selectedLocationId = initial?.location?.id;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _notesCtrl.dispose();
    _lowStockCtrl.dispose();
    _batchQtyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Category name lookup for display
    final categoryName = _selectedCategoryId == null
        ? l10n.pantrySuppliesTotalCategoryNone
        : (ref
                .watch(suppliesCategoriesControllerProvider)
                .categories
                .where((c) => c.id == _selectedCategoryId)
                .firstOrNull
                ?.name ??
            l10n.pantrySuppliesTotalCategoryNone);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initial == null
              ? l10n.pantrySuppliesCreateTitle
              : l10n.pantrySuppliesEditItemTitle,
        ),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration:
                    InputDecoration(labelText: l10n.pantrySuppliesNameLabel),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.pantrySuppliesNameRequired
                    : null,
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _descCtrl,
                decoration: InputDecoration(
                    labelText: l10n.pantrySuppliesDescriptionLabel),
                maxLines: 2,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Semantics(
                label: l10n.semanticsSelectTag,
                button: true,
                child: InkWell(
                  onTap: _showCategoryPicker,
                  child: InputDecorator(
                    decoration: InputDecoration(
                        labelText: l10n.pantrySuppliesCategoryLabel),
                    child: Text(
                      categoryName,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              // Location field: no picker implemented yet — shown as disabled display.
              // _selectedLocationId remains null; a future plan will wire a real picker.
              InputDecorator(
                decoration: InputDecoration(
                    labelText: l10n.pantrySuppliesLocationLabel),
                child: Text(
                  l10n.pantrySuppliesTotalCategoryNone,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).disabledColor,
                      ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              DropdownButtonFormField<PantryUnit>(
                value: _selectedUnit,
                items: PantryUnit.values
                    .map(
                      (u) => DropdownMenuItem(
                        value: u,
                        child: Text(u.name),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _selectedUnit = v!),
                decoration:
                    InputDecoration(labelText: l10n.pantrySuppliesUnitLabel),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _lowStockCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: l10n.pantrySuppliesLowStockThresholdLabel),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _notesCtrl,
                decoration:
                    InputDecoration(labelText: l10n.pantrySuppliesNotesLabel),
                maxLines: 3,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              ExpansionTile(
                title: Text(l10n.pantrySuppliesCreateBatchSection),
                initiallyExpanded: _batchExpanded,
                onExpansionChanged: (v) =>
                    setState(() => _batchExpanded = v),
                children: [_buildInitialBatchFields(context, l10n)],
              ),
              const SizedBox(height: HoomiSpacing.xl2),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: SizedBox(
          height: 64,
          child: Consumer(
            builder: (context, ref, _) {
              final isSubmitting = ref.watch(
                suppliesControllerProvider.select(
                  (s) =>
                      s.createStatus == SuppliesMutationStatus.submitting,
                ),
              );
              return FilledButton(
                onPressed: isSubmitting ? null : _doSubmit,
                child: isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        widget.initial == null
                            ? l10n.pantrySuppliesCreateCta
                            : l10n.commonSave,
                      ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInitialBatchFields(
      BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _batchQtyCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration:
                InputDecoration(labelText: l10n.pantryBatchQtyLabel),
            validator: (v) {
              if (!_batchExpanded || v == null || v.isEmpty) return null;
              final qty = num.tryParse(v);
              if (qty == null || qty <= 0) {
                return l10n.pantryBatchQtyMustBePositive;
              }
              return null;
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          ListTile(
            title: Text(l10n.pantryBatchPurchaseDateLabel),
            subtitle: Text(
              _batchPurchaseDate == null
                  ? l10n.pantryBatchPurchaseDateNotSet
                  : DateFormat('MMM d, y').format(_batchPurchaseDate!),
            ),
            trailing: const Icon(Icons.calendar_month_outlined),
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime.now(),
              );
              if (d != null) setState(() => _batchPurchaseDate = d);
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
        ],
      ),
    );
  }

  void _showCategoryPicker() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => SuppliesCategoryPickerSheet(
        selectedCategoryId: _selectedCategoryId,
        onSelected: (id) => setState(() => _selectedCategoryId = id),
      ),
    );
  }

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;

    // NOTE: Initial stock expansion tile data is NOT sent in the create request.
// The Supplies backend does not support firstBatch on create (unlike Food).
// Batches are added from the detail screen after item creation.
// The ExpansionTile fields are shown in the UI per UI-SPEC but data is ignored here.
// ponytail: divergence #4 — supplies update ignores stock fields. We only
// send metadata here. Stock changes go through restock / batch endpoints.
    final isEdit = widget.initial != null;
    final ctrl = ref.read(suppliesControllerProvider.notifier);

    final bool ok;
    if (isEdit) {
      final request = SupplyItemUpdate(
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        categoryId: _selectedCategoryId,
        locationId: _selectedLocationId,
        unit: _selectedUnit,
        lowStockThreshold: int.tryParse(_lowStockCtrl.text) ?? 0,
        notes: _notesCtrl.text.trim(),
        icon: widget.initial!.icon,
      );
      ok = await ctrl.updateItem(widget.initial!.id, request);
    } else {
      final request = SupplyItemCreate(
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        categoryId: _selectedCategoryId,
        locationId: _selectedLocationId,
        unit: _selectedUnit,
        lowStockThreshold: int.tryParse(_lowStockCtrl.text) ?? 0,
        notes: _notesCtrl.text.trim(),
        icon: '',
      );
      ok = await ctrl.createItem(request);
    }

    if (!mounted) return;

    if (!ok) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.pantrySuppliesCreateError)),
        );
      return;
    }

    if (!isEdit) {
      // PITFALL-04: refresh list so new item appears
      ctrl.refresh();
    } else {
      ref.invalidate(suppliesDetailControllerProvider(widget.initial!.id));
    }
    ctrl.clearCreateFeedback();
    if (mounted) {
      context.pop();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              isEdit
                  ? l10n.pantrySuppliesCreateSuccess
                  : l10n.pantrySuppliesCreateSuccess,
            ),
          ),
        );
    }
  }
}
