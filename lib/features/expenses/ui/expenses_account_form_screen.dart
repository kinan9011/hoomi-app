import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/currencies/currencies_controller.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/account_detail_controller.dart';
import '../data/account_form_controller.dart';
import '../models/expenses_models.dart';

/// S3 — Account create / edit form.
class ExpensesAccountFormScreen extends ConsumerStatefulWidget {
  const ExpensesAccountFormScreen({
    super.key,
    this.accountId,
    this.showAppBar = true,
  });

  final String? accountId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesAccountFormScreen> createState() =>
      _ExpensesAccountFormScreenState();
}

class _ExpensesAccountFormScreenState
    extends ConsumerState<ExpensesAccountFormScreen> {
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();

  bool _submitting = false;
  String? _nameError;
  String _currency = '';

  bool get _isEdit => widget.accountId != null;

  @override
  void initState() {
    super.initState();
    _currency = ref.read(activeGroupNotifierProvider)?.currency ?? '';
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  Future<void> _prefill() async {
    final asyncAccount = ref.read(
      accountDetailControllerProvider(widget.accountId!),
    );
    asyncAccount.whenData((account) {
      if (!mounted) return;
      setState(() {
        _nameController.text = account.name;
        _currency = account.currency;
        _notesController.text = account.comment;
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? nameErr;

    if (_nameController.text.trim().isEmpty) {
      nameErr = l10n.expensesWalletNameRequired;
    }

    setState(() {
      _nameError = nameErr;
    });

    return nameErr == null;
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _submitting = true;
      _nameError = null;
    });

    try {
      final controller = ref.read(
        accountFormControllerProvider(widget.accountId).notifier,
      );

      final effectiveCurrency = _currency.isNotEmpty
          ? _currency
          : (ref.read(activeGroupNotifierProvider)?.currency ?? 'USD');

      if (_isEdit) {
        await controller.saveEdit(
          widget.accountId!,
          AccountUpdate(
            name: _nameController.text.trim(),
            currency: effectiveCurrency,
            comment: _notesController.text.trim(),
          ),
        );
      } else {
        await controller.saveCreate(
          AccountCreate(
            name: _nameController.text.trim(),
            currency: effectiveCurrency,
            comment: _notesController.text.trim(),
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

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(
                _isEdit
                    ? l10n.expensesEditWalletTitle
                    : l10n.expensesAddWalletTitle,
              ),
            )
          : null,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _submitting,
        submitLabel: _isEdit
            ? l10n.expensesWalletSaveChanges
            : l10n.expensesWalletSave,
        cancelLabel: l10n.expensesArchiveWalletCancel, // Assuming we can use this or context.pop
        onCancel: () => context.pop(),
        onSubmit: _submitting ? null : _submit,
      ),
      body: SafeArea(
        child: HoomiOneUiResponsiveContent(
          maxWidth: HoomiOneUi.formMaxContentWidth,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
              ).copyWith(top: HoomiSpacing.lg, bottom: HoomiSpacing.xl2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HoomiOneUiFormSection(
                    title: l10n.expensesWalletNameLabel,
                    description: l10n.expensesWalletNameHint,
                    focus: true,
                    child: TextFormField(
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
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  HoomiOneUiFormSection(
                    title: l10n.expensesWalletCurrencyLabel,
                    description: '', // Currency description might not be present in l10n
                    focus: false,
                    child: Consumer(
                      builder: (context, ref, _) {
                        final currencies = ref.watch(currenciesControllerProvider);
                        return DropdownButtonFormField<String>(
                          initialValue: currencies.any((c) => c.code == _currency)
                              ? _currency
                              : null,
                          decoration: InputDecoration(
                            labelText: l10n.expensesWalletCurrencyLabel,
                          ),
                          items: currencies
                              .map(
                                (c) => DropdownMenuItem<String>(
                                  value: c.code,
                                  child: Text(
                                    '${c.code} — ${c.name} (${c.symbol})',
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: _submitting
                              ? null
                              : (v) {
                                  if (v == null) return;
                                  setState(() => _currency = v);
                                },
                        );
                      },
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
