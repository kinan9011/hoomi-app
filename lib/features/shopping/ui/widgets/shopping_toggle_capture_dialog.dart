import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_detail_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingToggleCaptureDialog extends ConsumerStatefulWidget {
  const ShoppingToggleCaptureDialog({
    super.key,
    required this.listId,
    required this.item,
  });

  final String listId;
  final ShoppingItemOut item;

  @override
  ConsumerState<ShoppingToggleCaptureDialog> createState() =>
      _ShoppingToggleCaptureDialogState();
}

class _ShoppingToggleCaptureDialogState
    extends ConsumerState<ShoppingToggleCaptureDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _qtyController;
  late final TextEditingController _priceController;
  late final FocusNode _priceFocus;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _qtyController = TextEditingController(
      text: (widget.item.actualQuantity ?? widget.item.quantity).toString(),
    );
    _priceController = TextEditingController(
      text: widget.item.actualPrice > 0
          ? (widget.item.actualPrice / 100).toStringAsFixed(2)
          : widget.item.estimatedPrice > 0
          ? (widget.item.estimatedPrice / 100).toStringAsFixed(2)
          : '',
    );
    _priceFocus = FocusNode();
  }

  @override
  void dispose() {
    _qtyController.dispose();
    _priceController.dispose();
    _priceFocus.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_submitting || !(_formKey.currentState?.validate() ?? false)) return;

    final l10n = AppLocalizations.of(context)!;
    final qtyRaw = _qtyController.text.trim();
    final priceRaw = _priceController.text.trim();
    final quantity = qtyRaw.isEmpty ? null : parseShoppingQuantity(qtyRaw);
    final price = priceRaw.isEmpty
        ? null
        : parseShoppingMajorAmountToMinorUnits(
            priceRaw,
            Localizations.localeOf(context),
          );

    setState(() => _submitting = true);
    // Checks the item and stores the actuals; for an item that is already
    // checked the controller saves the actuals without toggling it back.
    final ok = await ref
        .read(shoppingDetailControllerProvider(widget.listId).notifier)
        .toggleItemChecked(
          widget.item.id,
          ShoppingItemStatus.checked,
          actualQuantity: quantity,
          actualPrice: price,
        );
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() => _submitting = false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.shoppingCaptureActualsFailure)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.shoppingCaptureActualsTitle),
      content: Form(
        key: _formKey,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _qtyController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) => _priceFocus.requestFocus(),
                  decoration: InputDecoration(
                    labelText: l10n.shoppingActualQuantity,
                    helperText: l10n.shoppingActualUnitLabel(
                      shoppingUnitLabel(l10n, widget.item.unit),
                    ),
                  ),
                  validator: (value) {
                    final raw = value?.trim() ?? '';
                    if (raw.isEmpty) return null;
                    final parsed = parseShoppingQuantity(raw);
                    if (parsed == null) return l10n.shoppingQuantityInvalid;
                    if (parsed < 0) return l10n.shoppingQuantityNonNegative;
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _priceController,
                  focusNode: _priceFocus,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _save(),
                  decoration: InputDecoration(
                    labelText: l10n.shoppingActualPrice,
                    helperText: l10n.shoppingMoneyInputHelper,
                  ),
                  validator: (value) {
                    final raw = value?.trim() ?? '';
                    if (raw.isEmpty) return null;
                    final parsed = parseShoppingMajorAmountToMinorUnits(
                      raw,
                      Localizations.localeOf(context),
                    );
                    if (parsed == null) return l10n.shoppingPriceInvalid;
                    if (parsed < 0) return l10n.shoppingPriceNonNegative;
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting
              ? null
              : () => Navigator.of(context).pop(false),
          child: Text(l10n.shoppingActionCancel),
        ),
        FilledButton.icon(
          onPressed: _submitting ? null : _save,
          icon: _submitting
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.check),
          label: Text(l10n.shoppingCaptureSave),
        ),
      ],
    );
  }
}
