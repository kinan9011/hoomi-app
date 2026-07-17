import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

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
    final qty = num.parse(_controller.text.trim());
    Navigator.of(context).pop(qty);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.pantrySuppliesRestockDialogTitle),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.itemName,
              style: Theme.of(context).textTheme.bodyMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextFormField(
              controller: _controller,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              ],
              decoration: InputDecoration(labelText: l10n.pantryBatchQtyLabel),
              validator: (v) {
                final n = num.tryParse((v ?? '').trim());
                if (n == null || n <= 0) {
                  return l10n.pantryBatchQtyMustBePositive;
                }
                return null;
              },
              onFieldSubmitted: (_) => _submit(),
            ),
          ],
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
