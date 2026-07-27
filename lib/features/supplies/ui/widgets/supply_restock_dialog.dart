import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'supplies_formatters.dart';

/// Returns the restock quantity chosen by the user, or null if cancelled.
class SupplyRestockDialog extends StatefulWidget {
  const SupplyRestockDialog({super.key, required this.itemName});

  final String itemName;

  static Future<num?> show(BuildContext context, {required String itemName}) {
    return showDialog<num>(
      context: context,
      builder: (_) => SupplyRestockDialog(itemName: itemName),
    );
  }

  @override
  State<SupplyRestockDialog> createState() => _SupplyRestockDialogState();
}

class _SupplyRestockDialogState extends State<SupplyRestockDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController(text: '1');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final quantity = parseSupplyQuantity(context, _controller.text);
    if (quantity == null) return;
    Navigator.of(context).pop(quantity);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      insetPadding: const EdgeInsets.all(HoomiSpacing.md),
      scrollable: true,
      title: Text(l10n.pantrySuppliesRestockDialogTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.itemName,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _controller,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: l10n.pantryBatchQtyLabel,
                ),
                validator: (value) {
                  final quantity = parseSupplyQuantity(
                    context,
                    value ?? '',
                  );
                  if (quantity == null || quantity <= 0) {
                    return l10n.pantryBatchQtyMustBePositive;
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.suppliesRestockAction),
        ),
      ],
    );
  }
}
