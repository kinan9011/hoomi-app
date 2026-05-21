import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_spacing.dart';
import '../../../features/supplies/models/supplies_models.dart';
import '../../../l10n/app_localizations.dart';

/// Mode enum controlling which callback is invoked on submit.
enum PantryBatchFormMode { restock, addBatch, editBatch }

/// Shared bottom sheet for add/edit batch and restock operations.
/// Mode-driven: restock calls [onRestockSubmit]; addBatch/editBatch calls [onBatchSubmit].
/// Caller is responsible for dismissing the sheet on success.
class PantryBatchFormSheet extends ConsumerStatefulWidget {
  const PantryBatchFormSheet({
    super.key,
    required this.mode,
    this.initialBatch,
    required this.onBatchSubmit,
    required this.onRestockSubmit,
  }) : assert(
          mode != PantryBatchFormMode.editBatch || initialBatch != null,
          'initialBatch must be provided when mode is editBatch',
        );

  final PantryBatchFormMode mode;

  /// Populated only for [PantryBatchFormMode.editBatch]; null otherwise.
  final SupplyItemBatchOut? initialBatch;

  /// Called for [PantryBatchFormMode.addBatch] and [PantryBatchFormMode.editBatch].
  final Future<void> Function(SupplyItemBatchCreate) onBatchSubmit;

  /// Called for [PantryBatchFormMode.restock].
  final Future<void> Function(SupplyRestockRequest) onRestockSubmit;

  @override
  ConsumerState<PantryBatchFormSheet> createState() =>
      _PantryBatchFormSheetState();
}

class _PantryBatchFormSheetState extends ConsumerState<PantryBatchFormSheet> {
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _notesCtrl;
  DateTime? _purchaseDate;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialBatch;
    _qtyCtrl = TextEditingController(
      text: initial != null ? initial.quantity.toString() : '',
    );
    _notesCtrl = TextEditingController(
      text: initial?.notes ?? '',
    );
    _purchaseDate = initial?.purchaseDate;
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickPurchaseDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _purchaseDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (d != null && mounted) setState(() => _purchaseDate = d);
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;

    final rawText = _qtyCtrl.text.trim();
    final qty = num.tryParse(rawText);
    if (qty == null || rawText.isEmpty) {
      _showSnackBar(l10n.pantryBatchQtyRequired);
      return;
    }
    if (qty <= 0) {
      _showSnackBar(l10n.pantryBatchQtyMustBePositive);
      return;
    }

    setState(() => _isSubmitting = true);

    if (widget.mode == PantryBatchFormMode.restock) {
      await widget.onRestockSubmit(
        SupplyRestockRequest(
          quantity: qty,
          notes: _notesCtrl.text.trim(),
          purchaseDate: _purchaseDate,
        ),
      );
    } else {
      await widget.onBatchSubmit(
        SupplyItemBatchCreate(
          quantity: qty,
          notes: _notesCtrl.text.trim(),
          purchaseDate: _purchaseDate,
          batchNumber: '',
          lotNumber: '',
          manufacturer: '',
        ),
      );
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);
    // Caller is responsible for dismissing the sheet on success.
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final title = widget.mode == PantryBatchFormMode.editBatch
        ? l10n.pantryBatchFormEditTitle
        : l10n.pantryBatchFormAddTitle;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: textTheme.titleLarge),
            SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _qtyCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: l10n.pantryBatchQtyLabel,
              ),
            ),
            SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _notesCtrl,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l10n.pantryBatchNotesLabel,
              ),
            ),
            SizedBox(height: HoomiSpacing.md),
            ListTile(
              title: Text(l10n.pantryBatchPurchaseDateLabel),
              subtitle: Text(
                _purchaseDate == null
                    ? l10n.pantryBatchPurchaseDateNotSet
                    : DateFormat('MMM d, y').format(_purchaseDate!),
              ),
              trailing: const Icon(Icons.calendar_month_outlined),
              onTap: _pickPurchaseDate,
            ),
            SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: _isSubmitting ? null : _submit,
                    child: _isSubmitting
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.accentInk,
                            ),
                          )
                        : const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
