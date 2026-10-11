import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/currencies/currencies_controller.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/account_detail_controller.dart';
import '../data/account_form_controller.dart';
import '../data/account_list_controller.dart';
import '../models/expenses_models.dart';

const _kBackendCategories = <String>[
  'cash',
  'checking_account',
  'credit_card',
  'virtual',
  'debt',
  'receivables',
  'investment',
  'savings_account',
  'certificate_of_deposit',
];

const _kBackendAccountTypes = <String>['single_account', 'multi_sub_accounts'];

const _kDefaultColor = '#9E9E9E';

String _categoryLabel(String value) => value
    .split('_')
    .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
    .join(' ');

String _statusLabel(AccountStatus status, AppLocalizations l10n) {
  switch (status) {
    case AccountStatus.active:
      return l10n.expensesWalletStatusActive;
    case AccountStatus.archived:
      return l10n.expensesWalletStatusArchived;
    case AccountStatus.closed:
      return l10n.expensesWalletStatusClosed;
  }
}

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
  final _initialBalanceController = TextEditingController();

  bool _submitting = false;
  String? _nameError;
  String _currency = '';
  String _category = 'cash';
  String _accountType = 'single_account';
  AccountStatus _status = AccountStatus.active;
  String _color = _kDefaultColor;
  String? _parentAccountId;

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
        _category = _kBackendCategories.contains(account.category)
            ? account.category
            : 'cash';
        _accountType = _kBackendAccountTypes.contains(account.accountType)
            ? account.accountType
            : 'single_account';
        _status = account.status;
        _color = account.color.isEmpty ? _kDefaultColor : account.color;
        _parentAccountId = account.parentAccountId;
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    _initialBalanceController.dispose();
    super.dispose();
  }

  bool _validate(AppLocalizations l10n) {
    final name = _nameController.text.trim();
    String? nameErr;

    if (name.isEmpty) {
      nameErr = l10n.expensesWalletNameRequired;
    }

    setState(() {
      _nameError = nameErr;
    });

    return nameErr == null;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_validate(l10n)) return;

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

      final commonPayload = (
        name: _nameController.text.trim(),
        currency: effectiveCurrency,
        comment: _notesController.text.trim(),
        category: _category,
        accountType: _accountType,
        color: _color,
        status: _status,
        parentAccountId: _parentAccountId,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.accountId!,
          AccountUpdate(
            name: commonPayload.name,
            currency: commonPayload.currency,
            comment: commonPayload.comment,
            category: commonPayload.category,
            accountType: commonPayload.accountType,
            color: commonPayload.color,
            status: commonPayload.status,
            parentAccountId: commonPayload.parentAccountId,
          ),
        );
      } else {
        await controller.saveCreate(
          AccountCreate(
            name: commonPayload.name,
            currency: commonPayload.currency,
            comment: commonPayload.comment,
            category: commonPayload.category,
            accountType: commonPayload.accountType,
            color: commonPayload.color,
            status: commonPayload.status,
            parentAccountId: commonPayload.parentAccountId,
            initialBalance: _initialBalanceController.text.trim().isEmpty
                ? '0'
                : _initialBalanceController.text.trim(),
          ),
        );
      }

      if (!mounted) return;
      setState(() => _submitting = false);
      unawaited(ref.read(accountListControllerProvider.notifier).load());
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
    final listState = ref.watch(accountListControllerProvider);
    final parentCandidates = listState.accounts
        .where((a) => a.id != widget.accountId)
        .toList(growable: false);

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
        cancelLabel: l10n.expensesArchiveWalletCancel,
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
                    title: l10n.expensesWalletTypeLabel,
                    description: '',
                    child: DropdownButtonFormField<String>(
                      key: const Key('walletCategoryDropdown'),
                      initialValue: _category,
                      decoration: InputDecoration(
                        labelText: l10n.expensesWalletTypeLabel,
                      ),
                      items: _kBackendCategories
                          .map(
                            (c) => DropdownMenuItem<String>(
                              value: c,
                              child: Text(_categoryLabel(c)),
                            ),
                          )
                          .toList(),
                      onChanged: _submitting
                          ? null
                          : (v) {
                              if (v == null) return;
                              setState(() => _category = v);
                            },
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  HoomiOneUiFormSection(
                    title: l10n.expensesWalletParentLabel,
                    description: l10n.expensesWalletParentNone,
                    child: DropdownButtonFormField<String?>(
                      key: const Key('walletParentDropdown'),
                      initialValue: _parentAccountId,
                      decoration: InputDecoration(
                        labelText: l10n.expensesWalletParentLabel,
                      ),
                      items: [
                        DropdownMenuItem<String?>(
                          value: null,
                          child: Text(l10n.expensesWalletParentNone),
                        ),
                        ...parentCandidates.map(
                          (a) => DropdownMenuItem<String?>(
                            value: a.id,
                            child: Text(a.name),
                          ),
                        ),
                      ],
                      onChanged: _submitting
                          ? null
                          : (v) {
                              setState(() {
                                _parentAccountId = v;
                                _accountType = v == null
                                    ? 'single_account'
                                    : 'multi_sub_accounts';
                              });
                            },
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  HoomiOneUiFormSection(
                    title: l10n.expensesWalletCurrencyLabel,
                    description: '',
                    focus: false,
                    child: Consumer(
                      builder: (context, ref, _) {
                        final currencies = ref.watch(
                          currenciesControllerProvider,
                        );
                        return DropdownButtonFormField<String>(
                          key: const Key('walletCurrencyDropdown'),
                          initialValue:
                              currencies.any((c) => c.code == _currency)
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
                  HoomiOneUiFormSection(
                    title: l10n.expensesWalletColorLabel,
                    description: '',
                    child: HoomiColorPickerField(
                      value: _color,
                      onChanged: _submitting
                          ? (_) {}
                          : (c) => setState(() => _color = c),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  if (!_isEdit) ...[
                    HoomiOneUiFormSection(
                      title: l10n.expensesWalletInitialBalanceLabel,
                      description: l10n.expensesWalletInitialBalanceHint,
                      child: TextFormField(
                        key: const Key('walletInitialBalanceField'),
                        controller: _initialBalanceController,
                        enabled: !_submitting,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d{0,2}'),
                          ),
                        ],
                        decoration: InputDecoration(
                          labelText: l10n.expensesWalletInitialBalanceLabel,
                          hintText: l10n.expensesWalletInitialBalanceHint,
                        ),
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                  ],
                  HoomiOneUiFormSection(
                    title: l10n.expensesWalletStatusLabel,
                    description: '',
                    child: DropdownButtonFormField<AccountStatus>(
                      key: const Key('walletStatusDropdown'),
                      initialValue: _status,
                      decoration: InputDecoration(
                        labelText: l10n.expensesWalletStatusLabel,
                      ),
                      items: AccountStatus.values
                          .map(
                            (s) => DropdownMenuItem<AccountStatus>(
                              value: s,
                              child: Text(_statusLabel(s, l10n)),
                            ),
                          )
                          .toList(),
                      onChanged: _submitting
                          ? null
                          : (v) {
                              if (v == null) return;
                              setState(() => _status = v);
                            },
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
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
