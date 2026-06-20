import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/fx_transfer_form_controller.dart';
import '../data/transaction_list_controller.dart';
import '../data/wallet_list_controller.dart';
import '../models/expenses_models.dart';

/// S4 — FX transfer form with dual amount fields, live rate display,
/// and calculator access for both source and destination amounts.
class ExpensesTransactionFxFormScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionFxFormScreen({super.key, this.walletId});

  final String? walletId;

  @override
  ConsumerState<ExpensesTransactionFxFormScreen> createState() =>
      _ExpensesTransactionFxFormScreenState();
}

class _ExpensesTransactionFxFormScreenState
    extends ConsumerState<ExpensesTransactionFxFormScreen> {
  final _sourceAmountController = TextEditingController();
  final _destAmountController = TextEditingController();
  final _fxRateController = TextEditingController();
  final _notesController = TextEditingController();

  String? _selectedSourceWalletId;
  String? _selectedDestWalletId;
  DateTime? _selectedDate;
  bool _submitting = false;

  String? _sourceAmountError;
  String? _destAmountError;
  String? _fxRateError;
  String? _sourceWalletError;
  String? _destWalletError;

  @override
  void initState() {
    super.initState();
    _selectedSourceWalletId = widget.walletId;
    _sourceAmountController.addListener(_autoComputeRate);
    _destAmountController.addListener(_autoComputeRate);
  }

  @override
  void dispose() {
    _sourceAmountController.removeListener(_autoComputeRate);
    _destAmountController.removeListener(_autoComputeRate);
    _sourceAmountController.dispose();
    _destAmountController.dispose();
    _fxRateController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _autoComputeRate() {
    final src = double.tryParse(_sourceAmountController.text.trim());
    final dst = double.tryParse(_destAmountController.text.trim());
    if (src != null && dst != null && src > 0 && dst > 0) {
      final rate = src / dst;
      if (rate.isFinite && rate > 0) {
        final formatted = rate.toStringAsFixed(6);
        if (_fxRateController.text != formatted) {
          _fxRateController.text = formatted;
        }
      }
    }
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;

    String? srcAmtErr;
    String? dstAmtErr;
    String? rateErr;
    String? srcWalletErr;
    String? dstWalletErr;

    final srcAmt = double.tryParse(_sourceAmountController.text.trim());
    if (srcAmt == null || srcAmt <= 0) {
      srcAmtErr = l10n.expensesTransactionAmountInvalid;
    }

    final dstAmt = double.tryParse(_destAmountController.text.trim());
    if (dstAmt == null || dstAmt <= 0) {
      dstAmtErr = l10n.expensesTransactionAmountInvalid;
    }

    final rate = double.tryParse(_fxRateController.text.trim());
    if (rate == null || rate <= 0) {
      rateErr = l10n.expensesTransactionFxRateInvalid;
    }

    if (_selectedSourceWalletId == null || _selectedSourceWalletId!.isEmpty) {
      srcWalletErr = l10n.expensesTransactionWalletRequired;
    }

    if (_selectedDestWalletId == null || _selectedDestWalletId!.isEmpty) {
      dstWalletErr = l10n.expensesTransactionDestWalletRequired;
    } else if (_selectedDestWalletId == _selectedSourceWalletId) {
      dstWalletErr = l10n.expensesTransactionDestWalletRequired;
    }

    setState(() {
      _sourceAmountError = srcAmtErr;
      _destAmountError = dstAmtErr;
      _fxRateError = rateErr;
      _sourceWalletError = srcWalletErr;
      _destWalletError = dstWalletErr;
    });

    return srcAmtErr == null &&
        dstAmtErr == null &&
        rateErr == null &&
        srcWalletErr == null &&
        dstWalletErr == null;
  }

  void _openCalculator(BuildContext context, TextEditingController controller) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => _CalculatorModal(
        initialValue: double.tryParse(controller.text) ?? 0,
        onConfirm: (result) {
          controller.text = result.toStringAsFixed(2);
          Navigator.pop(context);
          _autoComputeRate();
        },
      ),
    );
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    setState(() => _submitting = true);

    try {
      final request = FxTransferCreate(
        sourceWalletId: _selectedSourceWalletId!,
        destWalletId: _selectedDestWalletId!,
        sourceAmount: double.parse(_sourceAmountController.text.trim()),
        destAmount: double.parse(_destAmountController.text.trim()),
        fxRate: double.parse(_fxRateController.text.trim()),
        notes: _notesController.text.trim(),
        date: _selectedDate,
      );

      final controller = ref.read(
        fxTransferFormControllerProvider(null).notifier,
      );
      await controller.save(request);

      ref.invalidate(
        transactionListControllerProvider(_selectedSourceWalletId!),
      );
      ref.invalidate(transactionListControllerProvider(_selectedDestWalletId!));

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.expensesTransactionFxSavedSuccess,
          ),
        ),
      );
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.expensesTransactionFxSaveError,
          ),
        ),
      );
    }
  }

  String _formatSelectedDate(AppLocalizations l10n) {
    if (_selectedDate == null) return l10n.expensesTransactionToday;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final d = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
    );
    if (d == today) return l10n.expensesTransactionToday;
    if (d == yesterday) return l10n.expensesTransactionYesterday;
    return DateFormat.yMMMd().format(_selectedDate!);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final walletState = ref.watch(walletListControllerProvider);
    final wallets = walletState.activeWallets;

    // Resolve currency codes for live rate display
    final srcWallet = wallets
        .where((w) => w.id == _selectedSourceWalletId)
        .firstOrNull;
    final dstWallet = wallets
        .where((w) => w.id == _selectedDestWalletId)
        .firstOrNull;
    final srcCurrency = srcWallet?.currency ?? '?';
    final dstCurrency = dstWallet?.currency ?? '?';
    final rateText = _fxRateController.text.isEmpty
        ? '?'
        : _fxRateController.text;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesTransactionFxAddTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
            ).copyWith(top: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Source wallet dropdown
                DropdownButtonFormField<String>(
                  initialValue: _selectedSourceWalletId,
                  decoration: InputDecoration(
                    labelText: l10n.expensesTransactionWalletLabel,
                    errorText: _sourceWalletError,
                  ),
                  items: wallets
                      .map(
                        (w) => DropdownMenuItem(
                          value: w.id,
                          child: Text('${w.name} (${w.currency})'),
                        ),
                      )
                      .toList(),
                  onChanged: _submitting
                      ? null
                      : (v) => setState(() {
                          _selectedSourceWalletId = v;
                          // Reset dest if same wallet selected
                          if (_selectedDestWalletId == v) {
                            _selectedDestWalletId = null;
                          }
                        }),
                ),
                const SizedBox(height: HoomiSpacing.md),

                // 2. Source amount + calculator
                TextFormField(
                  controller: _sourceAmountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesTransactionFxSourceAmount,
                    errorText: _sourceAmountError,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.calculate_outlined),
                      onPressed: _submitting
                          ? null
                          : () => _openCalculator(
                              context,
                              _sourceAmountController,
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),

                // 3. Dest wallet dropdown (excludes source wallet)
                DropdownButtonFormField<String>(
                  initialValue: _selectedDestWalletId,
                  decoration: InputDecoration(
                    labelText: l10n.expensesTransactionDestWalletLabel,
                    errorText: _destWalletError,
                  ),
                  items: wallets
                      .where((w) => w.id != _selectedSourceWalletId)
                      .map(
                        (w) => DropdownMenuItem(
                          value: w.id,
                          child: Text('${w.name} (${w.currency})'),
                        ),
                      )
                      .toList(),
                  onChanged: _submitting
                      ? null
                      : (v) => setState(() => _selectedDestWalletId = v),
                ),
                const SizedBox(height: HoomiSpacing.md),

                // 4. Dest amount + calculator
                TextFormField(
                  controller: _destAmountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesTransactionFxDestAmount,
                    errorText: _destAmountError,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.calculate_outlined),
                      onPressed: _submitting
                          ? null
                          : () =>
                                _openCalculator(context, _destAmountController),
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),

                // 5. FX rate field (auto-computed, user-overridable)
                TextFormField(
                  controller: _fxRateController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesTransactionFxRateLabel,
                    hintText: l10n.expensesTransactionFxRateHint,
                    errorText: _fxRateError,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),

                // 6. Live rate display
                Text(
                  l10n.expensesTransactionFxRateDisplay(
                    srcCurrency,
                    rateText,
                    dstCurrency,
                  ),
                  style: TextStyle(
                    fontSize: 13,
                    color: colors.inkMuted,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),

                // 7. Notes
                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesTransactionNotesLabel,
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),

                // 8. Date picker
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: Text(l10n.expensesTransactionDateLabel),
                  trailing: Text(
                    _formatSelectedDate(l10n),
                    style: TextStyle(color: colors.accent),
                  ),
                  onTap: _submitting
                      ? null
                      : () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _selectedDate ?? DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (picked != null && mounted) {
                            setState(() => _selectedDate = picked);
                          }
                        },
                ),
                const SizedBox(height: HoomiSpacing.xl),

                // 9. Save button
                FilledButton(
                  onPressed: _submitting ? null : _submit,
                  child: _submitting
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.accentInk,
                          ),
                        )
                      : Text(l10n.expensesTransactionFxSave),
                ),
                const SizedBox(height: HoomiSpacing.xl2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Calculator Modal ─────────────────────────────────────────────────────────

class _CalculatorModal extends StatefulWidget {
  const _CalculatorModal({required this.initialValue, required this.onConfirm});

  final double initialValue;
  final void Function(double) onConfirm;

  @override
  State<_CalculatorModal> createState() => _CalculatorModalState();
}

class _CalculatorModalState extends State<_CalculatorModal> {
  late String _expression;

  static const _operators = {'+', '−', '×', '÷'};

  @override
  void initState() {
    super.initState();
    _expression = widget.initialValue > 0
        ? widget.initialValue.toStringAsFixed(2)
        : '';
  }

  void _onButton(String label) {
    setState(() {
      switch (label) {
        case 'C':
          _expression = '';
        case '⌫':
          if (_expression.isNotEmpty) {
            _expression = _expression.substring(0, _expression.length - 1);
          }
        case '=':
          _expression = _evaluate().toStringAsFixed(2);
        default:
          _expression += label;
      }
    });
  }

  double _evaluate() {
    if (_expression.isEmpty) return 0;
    final expr = _expression
        .replaceAll('−', '-')
        .replaceAll('×', '*')
        .replaceAll('÷', '/');

    final parts = <String>[];
    final ops = <String>[];
    final buf = StringBuffer();

    for (int i = 0; i < expr.length; i++) {
      final ch = expr[i];
      if (ch == '+' || ch == '-' || ch == '*' || ch == '/') {
        if (ch == '-' && (buf.isEmpty && ops.isEmpty)) {
          buf.write(ch);
        } else if (ch == '-' && buf.isEmpty) {
          buf.write(ch);
        } else {
          parts.add(buf.toString());
          buf.clear();
          ops.add(ch);
        }
      } else {
        buf.write(ch);
      }
    }
    parts.add(buf.toString());

    if (parts.isEmpty) return 0;
    double result = double.tryParse(parts.first) ?? 0;

    for (int i = 0; i < ops.length; i++) {
      final operand = double.tryParse(parts[i + 1]) ?? 0;
      switch (ops[i]) {
        case '+':
          result += operand;
        case '-':
          result -= operand;
        case '*':
          result *= operand;
        case '/':
          if (operand != 0) result /= operand;
      }
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final display = _expression.isEmpty ? '0' : _expression;

    const buttons = [
      '7',
      '8',
      '9',
      '÷',
      '4',
      '5',
      '6',
      '×',
      '1',
      '2',
      '3',
      '−',
      'C',
      '.',
      '0',
      '+',
      '⌫',
      '=',
      '',
      '',
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.lg,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Display
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.lg,
              ),
              decoration: BoxDecoration(
                color: colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Text(
                display,
                textAlign: TextAlign.end,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            // Numpad
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: HoomiSpacing.xs,
              crossAxisSpacing: HoomiSpacing.xs,
              childAspectRatio: 1.5,
              children: buttons.map((label) {
                if (label.isEmpty) return const SizedBox.shrink();
                final isOperator = _operators.contains(label);
                final isAction = label == 'C' || label == '⌫' || label == '=';
                return TextButton(
                  onPressed: () => _onButton(label),
                  style: TextButton.styleFrom(
                    backgroundColor: isOperator
                        ? colors.accent.withValues(alpha: 0.15)
                        : isAction
                        ? colors.surfaceAlt
                        : null,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusXs,
                      ),
                    ),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: isOperator ? colors.accent : colors.ink,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: HoomiSpacing.md),
            // Confirm button
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => widget.onConfirm(_evaluate()),
                child: Text(l10n.expensesCalculatorConfirm),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
