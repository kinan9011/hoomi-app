import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_spacing.dart';
import '../../../features/food/models/food_models.dart';
import '../../../features/supplies/models/supplies_models.dart';
import '../../../l10n/app_localizations.dart';

/// Mode enum controlling which callback is invoked on submit.
enum PantryBatchFormMode { restock, addBatch, editBatch }

/// Which domain this sheet edits — controls the create model built on submit
/// and whether the food-only expiry-date field is shown.
enum PantryBatchKind { food, supplies }

/// Shared bottom sheet for add/edit batch and restock operations.
/// Mode-driven: restock calls [onRestockSubmit]; addBatch/editBatch calls [onBatchSubmit].
/// Kind-driven: [onBatchSubmit] receives a populated [FoodItemBatchCreate] (kind == food)
/// or a populated [SupplyItemBatchCreate] (kind == supplies); the other argument is null.
/// Caller is responsible for dismissing the sheet on success.
class PantryBatchFormSheet extends ConsumerStatefulWidget {
  const PantryBatchFormSheet({
    super.key,
    required this.mode,
    this.kind = PantryBatchKind.supplies,
    this.initialBatch,
    this.initialQuantity,
    required this.onBatchSubmit,
    this.onRestockSubmit,
  }) : assert(
          mode != PantryBatchFormMode.editBatch || initialBatch != null,
          'initialBatch must be provided when mode is editBatch',
        );

  final PantryBatchFormMode mode;

  final PantryBatchKind kind;

  /// Populated only for [PantryBatchFormMode.editBatch]; null otherwise.
  /// Must be a [FoodItemBatchOut] when [kind] is food, a [SupplyItemBatchOut]
  /// when [kind] is supplies.
  final Object? initialBatch;

  final num? initialQuantity;

  /// Called for [PantryBatchFormMode.addBatch] and [PantryBatchFormMode.editBatch].
  /// Exactly one of the two arguments is non-null, matching [kind].
  final Future<void> Function(
    FoodItemBatchCreate? food,
    SupplyItemBatchCreate? supplies,
  ) onBatchSubmit;

  /// Called for [PantryBatchFormMode.restock].
  final Future<void> Function(SupplyRestockRequest)? onRestockSubmit;

  @override
  ConsumerState<PantryBatchFormSheet> createState() =>
      _PantryBatchFormSheetState();
}

class _PantryBatchFormSheetState extends ConsumerState<PantryBatchFormSheet> {
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _notesCtrl;
  late final TextEditingController _batchNumberCtrl;
  late final TextEditingController _lotCtrl;
  late final TextEditingController _manufacturerCtrl;
  late final TextEditingController _priceCtrl;
  DateTime? _purchaseDate;
  DateTime? _expiryDate;
  bool _isSubmitting = false;

  bool get _showBatchFields => widget.mode != PantryBatchFormMode.restock;
  bool get _isFood => widget.kind == PantryBatchKind.food;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialBatch;
    num? quantity;
    String? notes;
    String? batchNumber;
    String? lotNumber;
    String? manufacturer;
    num? price;
    if (initial is FoodItemBatchOut) {
      quantity = initial.quantity;
      notes = initial.notes;
      batchNumber = initial.batchNumber;
      lotNumber = initial.lotNumber;
      manufacturer = initial.manufacturer;
      price = initial.price;
      _purchaseDate = initial.purchaseDate;
      _expiryDate = initial.expiryDate;
    } else if (initial is SupplyItemBatchOut) {
      quantity = initial.quantity;
      notes = initial.notes;
      batchNumber = initial.batchNumber;
      lotNumber = initial.lotNumber;
      manufacturer = initial.manufacturer;
      price = initial.price;
      _purchaseDate = initial.purchaseDate;
    }

    _qtyCtrl = TextEditingController(
      text: quantity?.toString() ?? widget.initialQuantity?.toString() ?? '',
    );
    _notesCtrl = TextEditingController(text: notes ?? '');
    _batchNumberCtrl = TextEditingController(text: batchNumber ?? '');
    _lotCtrl = TextEditingController(text: lotNumber ?? '');
    _manufacturerCtrl = TextEditingController(text: manufacturer ?? '');
    _priceCtrl = TextEditingController(text: price?.toString() ?? '');
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _notesCtrl.dispose();
    _batchNumberCtrl.dispose();
    _lotCtrl.dispose();
    _manufacturerCtrl.dispose();
    _priceCtrl.dispose();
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

  Future<void> _pickExpiryDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _expiryDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (d != null && mounted) setState(() => _expiryDate = d);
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

    final notes = _notesCtrl.text.trim();
    final batchNumber = _batchNumberCtrl.text.trim();
    final lotNumber = _lotCtrl.text.trim();
    final manufacturer = _manufacturerCtrl.text.trim();
    final priceText = _priceCtrl.text.trim();
    final price = priceText.isEmpty ? null : num.tryParse(priceText);

    setState(() => _isSubmitting = true);

    if (widget.mode == PantryBatchFormMode.restock) {
      await widget.onRestockSubmit?.call(
        SupplyRestockRequest(
          quantity: qty,
          notes: notes,
          purchaseDate: _purchaseDate,
        ),
      );
    } else if (_isFood) {
      await widget.onBatchSubmit(
        FoodItemBatchCreate(
          quantity: qty,
          expiryDate: _expiryDate,
          price: price,
          batchNumber: batchNumber,
          lotNumber: lotNumber,
          manufacturer: manufacturer,
          purchaseDate: _purchaseDate,
          notes: notes,
        ),
        null,
      );
    } else {
      await widget.onBatchSubmit(
        null,
        SupplyItemBatchCreate(
          quantity: qty,
          price: price,
          batchNumber: batchNumber,
          lotNumber: lotNumber,
          manufacturer: manufacturer,
          purchaseDate: _purchaseDate,
          notes: notes,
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
            if (_showBatchFields) ...[
              SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _batchNumberCtrl,
                decoration: InputDecoration(
                  labelText: l10n.pantryBatchNumberLabel,
                ),
              ),
              SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _lotCtrl,
                decoration: InputDecoration(
                  labelText: l10n.pantryBatchLotLabel,
                ),
              ),
              SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _manufacturerCtrl,
                decoration: InputDecoration(
                  labelText: l10n.pantryBatchManufacturerLabel,
                ),
              ),
              SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _priceCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: l10n.pantryBatchPriceLabel,
                ),
              ),
            ],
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
            if (_showBatchFields && _isFood) ...[
              SizedBox(height: HoomiSpacing.md),
              ListTile(
                title: Text(l10n.pantryBatchExpiryDateLabel),
                subtitle: Text(
                  _expiryDate == null
                      ? l10n.pantryBatchExpiryDateNotSet
                      : DateFormat('MMM d, y').format(_expiryDate!),
                ),
                trailing: const Icon(Icons.event_busy_outlined),
                onTap: _pickExpiryDate,
              ),
            ],
            SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(l10n.commonCancel),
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
                        : Text(l10n.commonSave),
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
