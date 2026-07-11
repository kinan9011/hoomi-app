import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// Modal dialog that lets the user set a manual override rate for a currency
/// pair. Returns the resulting [SetExchangeRateRequest] on save, or `null` on
/// cancel.
Future<SetExchangeRateRequest?> showExpensesExchangeRateSetDialog(
  BuildContext context, {
  String initialFrom = '',
  String initialTo = '',
}) {
  return showDialog<SetExchangeRateRequest>(
    context: context,
    builder: (ctx) => ExpensesExchangeRateSetDialog(
      initialFrom: initialFrom,
      initialTo: initialTo,
    ),
  );
}

class ExpensesExchangeRateSetDialog extends StatefulWidget {
  const ExpensesExchangeRateSetDialog({
    super.key,
    this.initialFrom = '',
    this.initialTo = '',
  });

  final String initialFrom;
  final String initialTo;

  @override
  State<ExpensesExchangeRateSetDialog> createState() =>
      _ExpensesExchangeRateSetDialogState();
}

class _ExpensesExchangeRateSetDialogState
    extends State<ExpensesExchangeRateSetDialog> {
  late final TextEditingController _from;
  late final TextEditingController _to;
  late final TextEditingController _rate;

  @override
  void initState() {
    super.initState();
    _from = TextEditingController(text: widget.initialFrom);
    _to = TextEditingController(text: widget.initialTo);
    _rate = TextEditingController();
  }

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    _rate.dispose();
    super.dispose();
  }

  void _onSave() {
    final from = _from.text.trim().toUpperCase();
    final to = _to.text.trim().toUpperCase();
    final parsed = double.tryParse(_rate.text.trim());

    if (from.isEmpty || to.isEmpty || parsed == null || parsed <= 0) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesExchangeRateSetRequired)),
      );
      return;
    }

    // Backend stores as Int64String × 1e8 (per OpenAPI doc on ExchangeRateOut.rate).
    final intValue = (parsed * 1e8).round();
    Navigator.of(context).pop(
      SetExchangeRateRequest(rate: intValue.toString()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.expensesExchangeRateSetDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _from,
              maxLength: 3,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                labelText: l10n.expensesExchangeRateSetFromLabel,
              ),
            ),
            TextField(
              controller: _to,
              maxLength: 3,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(
                labelText: l10n.expensesExchangeRateSetToLabel,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _rate,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*\.?\d{0,8}'),
                ),
              ],
              decoration: InputDecoration(
                labelText: l10n.expensesExchangeRateSetRateLabel,
                hintText: l10n.expensesExchangeRateSetRateHint,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.expensesExchangeRateSetCancel),
        ),
        FilledButton(onPressed: _onSave, child: Text(l10n.expensesExchangeRateSetSave)),
      ],
    );
  }
}
