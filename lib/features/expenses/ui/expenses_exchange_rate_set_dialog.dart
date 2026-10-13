import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../models/expenses_models.dart';

/// What the user confirmed in [ExpensesExchangeRateSetDialog]: the pair they
/// typed (they may have changed it) plus the backend request body.
class ExchangeRateSetResult {
  const ExchangeRateSetResult({
    required this.from,
    required this.to,
    required this.request,
  });

  final String from;
  final String to;
  final SetExchangeRateRequest request;
}

/// Modal dialog that lets the user set a manual override rate for a currency
/// pair. Returns an [ExchangeRateSetResult] on save, or `null` on cancel.
Future<ExchangeRateSetResult?> showExpensesExchangeRateSetDialog(
  BuildContext context, {
  String initialFrom = '',
  String initialTo = '',
  double? initialRate,
}) {
  return showDialog<ExchangeRateSetResult>(
    context: context,
    builder: (ctx) => ExpensesExchangeRateSetDialog(
      initialFrom: initialFrom,
      initialTo: initialTo,
      initialRate: initialRate,
    ),
  );
}

/// Parses a locale-typed positive rate ("1.0850" or "1,0850").
double? parseExchangeRateInput(String raw) {
  final normalized = raw.trim().replaceAll(',', '.');
  final value = double.tryParse(normalized);
  if (value == null || value.isNaN || value.isInfinite || value <= 0) {
    return null;
  }
  return value;
}

class ExpensesExchangeRateSetDialog extends StatefulWidget {
  const ExpensesExchangeRateSetDialog({
    super.key,
    this.initialFrom = '',
    this.initialTo = '',
    this.initialRate,
  });

  final String initialFrom;
  final String initialTo;
  final double? initialRate;

  @override
  State<ExpensesExchangeRateSetDialog> createState() =>
      _ExpensesExchangeRateSetDialogState();
}

class _ExpensesExchangeRateSetDialogState
    extends State<ExpensesExchangeRateSetDialog> {
  static final _currencyPattern = RegExp(r'^[A-Z]{3}$');

  late final TextEditingController _from;
  late final TextEditingController _to;
  late final TextEditingController _rate;
  String? _fromError;
  String? _toError;
  String? _rateError;

  @override
  void initState() {
    super.initState();
    _from = TextEditingController(text: widget.initialFrom);
    _to = TextEditingController(text: widget.initialTo);
    final initialRate = widget.initialRate;
    _rate = TextEditingController(
      text: initialRate == null || initialRate <= 0
          ? ''
          : _trimRate(initialRate),
    );
  }

  static String _trimRate(double v) {
    var s = v.toStringAsFixed(8);
    s = s.replaceFirst(RegExp(r'0+$'), '');
    return s.endsWith('.') ? s.substring(0, s.length - 1) : s;
  }

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    _rate.dispose();
    super.dispose();
  }

  void _onSave() {
    final l10n = AppLocalizations.of(context)!;
    final from = _from.text.trim().toUpperCase();
    final to = _to.text.trim().toUpperCase();
    final parsed = parseExchangeRateInput(_rate.text);

    setState(() {
      _fromError = _currencyPattern.hasMatch(from)
          ? null
          : l10n.expensesWalletCurrencyInvalid;
      _toError = !_currencyPattern.hasMatch(to)
          ? l10n.expensesWalletCurrencyInvalid
          : (to == from ? l10n.expensesExchangeRateSamePair : null);
      _rateError = parsed == null ? l10n.expensesExchangeRateInvalid : null;
    });
    if (_fromError != null || _toError != null || parsed == null) return;

    // Backend stores the rate as Int64String × 1e8 (ExchangeRateOut.rate).
    final intValue = (parsed * 1e8).round();
    Navigator.of(context).pop(
      ExchangeRateSetResult(
        from: from,
        to: to,
        request: SetExchangeRateRequest(rate: intValue.toString()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currencyFormatters = <TextInputFormatter>[
      FilteringTextInputFormatter.allow(RegExp('[A-Za-z]')),
      LengthLimitingTextInputFormatter(3),
    ];

    return AlertDialog(
      title: Text(l10n.expensesExchangeRateSetDialogTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _from,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.next,
              inputFormatters: currencyFormatters,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l10n.expensesExchangeRateSetFromLabel,
                hintText: l10n.expensesWalletCurrencyHint,
                errorText: _fromError,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _to,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.next,
              inputFormatters: currencyFormatters,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l10n.expensesExchangeRateSetToLabel,
                hintText: l10n.expensesWalletCurrencyHint,
                errorText: _toError,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _rate,
              autofocus: widget.initialFrom.isNotEmpty,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _onSave(),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d{0,8}')),
              ],
              decoration: InputDecoration(
                labelText: l10n.expensesExchangeRateSetRateLabel,
                hintText: l10n.expensesExchangeRateSetRateHint,
                helperText: _from.text.isNotEmpty && _to.text.isNotEmpty
                    ? '1 ${_from.text.toUpperCase()} = ? ${_to.text.toUpperCase()}'
                    : null,
                errorText: _rateError,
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
        FilledButton(
          onPressed: _onSave,
          child: Text(l10n.expensesExchangeRateSetSave),
        ),
      ],
    );
  }
}
