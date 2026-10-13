import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../api/app_exception.dart';
import '../../logging/logs.dart';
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

/// Parses a user-typed quantity/price in any of the app locales.
///
/// `NumberFormat.parse` alone is wrong for this field: in `de` it reads
/// `1.5` (the `.` many numeric keyboards offer, and what `num.toString()`
/// pre-fills on edit) as the grouping separator, silently saving 15.
/// Rules: Arabic-Indic digits and `٫`/`٬` are normalised; the locale's
/// decimal separator is always decimal; a single `.` is also decimal when
/// the locale uses `,`; any other separator is grouping. Shared by every
/// pantry quantity/price field (batch sheet, food create form, stepper).
num? parsePantryNumber(String raw, String locale) {
  var value = raw.trim().replaceAll(RegExp(r'[\s\u00A0\u202F]'), '');
  if (value.isEmpty) return null;
  value = value
      .replaceAllMapped(RegExp('[\u0660-\u0669\u06F0-\u06F9]'), (m) {
        final c = m[0]!.codeUnitAt(0);
        return String.fromCharCode(0x30 + c - (c >= 0x06F0 ? 0x06F0 : 0x0660));
      })
      .replaceAll('\u066B', '.')
      .replaceAll('\u066C', ',');

  String decimalSep;
  try {
    decimalSep = NumberFormat.decimalPattern(locale).symbols.DECIMAL_SEP;
  } catch (_) {
    decimalSep = '.';
  }
  if (decimalSep == ',') {
    if (value.contains(',')) {
      value = value.replaceAll('.', '').replaceAll(',', '.');
    } else if ('.'.allMatches(value).length > 1) {
      value = value.replaceAll('.', '');
    }
  } else {
    value = value.replaceAll(',', '');
  }

  final parsed = num.tryParse(value);
  if (parsed == null || !parsed.isFinite) return null;
  return parsed == parsed.truncateToDouble() ? parsed.toInt() : parsed;
}

num? _parseLocalizedNumber(BuildContext context, String raw) =>
    parsePantryNumber(raw, Localizations.localeOf(context).toString());

DateTime _clampDate(DateTime d, DateTime first, DateTime last) =>
    d.isBefore(first) ? first : (d.isAfter(last) ? last : d);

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
    this.wholeQuantity = false,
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
  )
  onBatchSubmit;

  /// Called for [PantryBatchFormMode.restock].
  final Future<void> Function(SupplyRestockRequest)? onRestockSubmit;

  /// Rejects fractional quantities. Supplies quantities are integers on the
  /// backend (food quantities are fractional), so supplies callers set this.
  final bool wholeQuantity;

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
  String? _quantityError;
  String? _priceError;
  String? _submitError;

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
      _expiryDate = initial.expiryDate;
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

  // initialDate is clamped: showDatePicker asserts first <= initial <= last,
  // and a stored date (future purchase via timezone shift, pre-2000 import)
  // would otherwise crash the picker.
  Future<void> _pickPurchaseDate() async {
    final first = DateTime(2000);
    final last = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _clampDate(_purchaseDate ?? last, first, last),
      firstDate: first,
      lastDate: last,
    );
    if (d != null && mounted) setState(() => _purchaseDate = d);
  }

  Future<void> _pickExpiryDate() async {
    final first = DateTime(2000);
    final last = DateTime(2100);
    final d = await showDatePicker(
      context: context,
      initialDate: _clampDate(_expiryDate ?? DateTime.now(), first, last),
      firstDate: first,
      lastDate: last,
    );
    if (d != null && mounted) setState(() => _expiryDate = d);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;

    final rawText = _qtyCtrl.text.trim();
    final qty = _parseLocalizedNumber(context, rawText);
    final quantityError = qty == null || rawText.isEmpty || !qty.isFinite
        ? l10n.pantryBatchQtyRequired
        : qty <= 0
        ? l10n.pantryBatchQtyMustBePositive
        : widget.wholeQuantity && qty != qty.truncate()
        ? l10n.foodQuantityWholeNumber
        : null;
    final notes = _notesCtrl.text.trim();
    final batchNumber = _batchNumberCtrl.text.trim();
    final lotNumber = _lotCtrl.text.trim();
    final manufacturer = _manufacturerCtrl.text.trim();
    final priceText = _priceCtrl.text.trim();
    final price = priceText.isEmpty
        ? null
        : _parseLocalizedNumber(context, priceText);
    final priceError =
        priceText.isNotEmpty && (price == null || !price.isFinite || price < 0)
        ? l10n.pantryBatchPriceInvalid
        : null;
    if (quantityError != null || priceError != null) {
      setState(() {
        _quantityError = quantityError;
        _priceError = priceError;
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _quantityError = null;
      _priceError = null;
      _submitError = null;
    });

    // A throwing callback used to leave _isSubmitting stuck true, disabling
    // both Save and Cancel with no feedback. Callers rethrow the API error;
    // a 409 here is the per-item unique batch number.
    try {
      await _invokeSubmit(
        qty: qty!,
        notes: notes,
        batchNumber: batchNumber,
        lotNumber: lotNumber,
        manufacturer: manufacturer,
        price: price,
      );
    } catch (e, st) {
      printError(e, st, '[PantryBatchFormSheet] submit failed');
      if (mounted) {
        setState(
          () => _submitError = e is ConflictException
              ? l10n.pantryBatchNumberTaken
              : l10n.commonActionFailed,
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
    // Caller is responsible for dismissing the sheet on success.
  }

  Future<void> _invokeSubmit({
    required num qty,
    required String notes,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    required num? price,
  }) async {
    if (widget.mode == PantryBatchFormMode.restock) {
      // The restock endpoint takes a quantity only (it inherits the latest
      // batch's price), so restock mode shows just that field.
      await widget.onRestockSubmit?.call(SupplyRestockRequest(quantity: qty));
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
          expiryDate: _expiryDate,
          batchNumber: batchNumber,
          lotNumber: lotNumber,
          manufacturer: manufacturer,
          purchaseDate: _purchaseDate,
          notes: notes,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    final title = _isFood
        ? widget.mode == PantryBatchFormMode.editBatch
              ? l10n.foodBatchFormEditTitle
              : l10n.foodBatchFormAddTitle
        : switch (widget.mode) {
            PantryBatchFormMode.editBatch => l10n.pantryBatchFormEditTitle,
            PantryBatchFormMode.addBatch => l10n.pantrySuppliesDetailAddBatch,
            PantryBatchFormMode.restock =>
              l10n.pantrySuppliesRestockDialogTitle,
          };
    final locale = Localizations.localeOf(context).toString();

    return SafeArea(
      child: Padding(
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
                keyboardType: TextInputType.numberWithOptions(
                  decimal: !widget.wholeQuantity,
                ),
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.pantryBatchQtyLabel,
                  errorText: _quantityError,
                ),
                onChanged: (_) {
                  if (_quantityError != null) {
                    setState(() => _quantityError = null);
                  }
                },
              ),
              if (_showBatchFields) ...[
                SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _notesCtrl,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: l10n.pantryBatchNotesLabel,
                  ),
                ),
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
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.pantryBatchPriceLabel,
                    errorText: _priceError,
                  ),
                  onChanged: (_) {
                    if (_priceError != null) {
                      setState(() => _priceError = null);
                    }
                  },
                ),
              ],
              if (_showBatchFields) ...[
                SizedBox(height: HoomiSpacing.md),
                ListTile(
                  title: Text(l10n.pantryBatchPurchaseDateLabel),
                  subtitle: Text(
                    _purchaseDate == null
                        ? l10n.pantryBatchPurchaseDateNotSet
                        : DateFormat.yMMMd(locale).format(_purchaseDate!),
                  ),
                  trailing: _DateTrailing(
                    icon: Icons.calendar_month_outlined,
                    onClear: _purchaseDate == null
                        ? null
                        : () => setState(() => _purchaseDate = null),
                  ),
                  onTap: _pickPurchaseDate,
                ),
              ],
              if (_showBatchFields) ...[
                SizedBox(height: HoomiSpacing.md),
                ListTile(
                  title: Text(l10n.pantryBatchExpiryDateLabel),
                  subtitle: Text(
                    _expiryDate == null
                        ? l10n.pantryBatchExpiryDateNotSet
                        : DateFormat.yMMMd(locale).format(_expiryDate!),
                  ),
                  trailing: _DateTrailing(
                    icon: Icons.event_busy_outlined,
                    onClear: _expiryDate == null
                        ? null
                        : () => setState(() => _expiryDate = null),
                  ),
                  onTap: _pickExpiryDate,
                ),
              ],
              if (_submitError != null) ...[
                SizedBox(height: HoomiSpacing.md),
                Text(
                  _submitError!,
                  style: textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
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
      ),
    );
  }
}

/// Calendar icon, or a clear button once a date is set — without it a
/// mistakenly picked date could never be removed again.
class _DateTrailing extends StatelessWidget {
  const _DateTrailing({required this.icon, required this.onClear});

  final IconData icon;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    if (onClear == null) return Icon(icon);
    return IconButton(
      tooltip: AppLocalizations.of(context)!.foodClearDate,
      icon: const Icon(Icons.close),
      onPressed: onClear,
    );
  }
}
