import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/wallet_detail_controller.dart';
import '../data/wallet_form_controller.dart';
import '../models/expenses_models.dart';

/// S3 — Wallet create / edit form.
class ExpensesWalletFormScreen extends ConsumerStatefulWidget {
  const ExpensesWalletFormScreen({super.key, this.walletId});

  final String? walletId;

  @override
  ConsumerState<ExpensesWalletFormScreen> createState() =>
      _ExpensesWalletFormScreenState();
}

class _ExpensesWalletFormScreenState
    extends ConsumerState<ExpensesWalletFormScreen> {
  final _nameController = TextEditingController();
  final _currencyController = TextEditingController();
  final _notesController = TextEditingController();

  bool _submitting = false;
  String? _nameError;
  String? _currencyError;

  bool get _isEdit => widget.walletId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  Future<void> _prefill() async {
    final asyncWallet = ref.read(
      walletDetailControllerProvider(widget.walletId!),
    );
    asyncWallet.whenData((wallet) {
      if (!mounted) return;
      setState(() {
        _nameController.text = wallet.name;
        _currencyController.text = wallet.currency;
        _notesController.text = wallet.notes;
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _currencyController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? nameErr;
    String? currencyErr;

    if (_nameController.text.trim().isEmpty) {
      nameErr = l10n.expensesWalletNameRequired;
    }
    if (!RegExp(r'^[A-Z]{3}$').hasMatch(_currencyController.text.trim())) {
      currencyErr = l10n.expensesWalletCurrencyInvalid;
    }

    setState(() {
      _nameError = nameErr;
      _currencyError = currencyErr;
    });

    return nameErr == null && currencyErr == null;
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _submitting = true;
      _nameError = null;
      _currencyError = null;
    });

    try {
      final controller = ref.read(
        walletFormControllerProvider(widget.walletId).notifier,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.walletId!,
          WalletUpdate(
            name: _nameController.text.trim(),
            currency: _currencyController.text.trim(),
            notes: _notesController.text.trim(),
          ),
        );
      } else {
        await controller.saveCreate(
          WalletCreate(
            name: _nameController.text.trim(),
            currency: _currencyController.text.trim(),
            notes: _notesController.text.trim(),
          ),
        );
      }

      if (!mounted) return;
      setState(() => _submitting = false);
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesWalletSaveError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? l10n.expensesEditWalletTitle : l10n.expensesAddWalletTitle,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
            ).copyWith(top: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Name
                TextFormField(
                  controller: _nameController,
                  autofocus: true,
                  textCapitalization: TextCapitalization.words,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesWalletNameLabel,
                    hintText: l10n.expensesWalletNameHint,
                    errorText: _nameError,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Currency
                TextFormField(
                  controller: _currencyController,
                  textCapitalization: TextCapitalization.characters,
                  maxLength: 3,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesWalletCurrencyLabel,
                    hintText: l10n.expensesWalletCurrencyHint,
                    counterText: '',
                    errorText: _currencyError,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Notes (optional)
                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  enabled: !_submitting,
                  decoration: InputDecoration(
                    labelText: l10n.expensesWalletNotesLabel,
                    hintText: l10n.expensesWalletNotesHint,
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xl),
                // Save button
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
                      : Text(
                          _isEdit
                              ? l10n.expensesWalletSaveChanges
                              : l10n.expensesWalletSave,
                        ),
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
