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
import '../models/expenses_money.dart';
import 'expenses_account_list_screen.dart'
    show kWalletCategories, walletCategoryLabel, walletStatusLabel;

const _kBackendAccountTypes = <String>['single_account', 'multi_sub_accounts'];

const _kDefaultColor = '#9E9E9E';

/// Backend validation limits (repo_expenses.go `AccountCreate`).
const _kNameMaxLength = 64;
const _kCommentMaxLength = 255;

/// Parses a user-typed major-unit amount ("12.50", "12,50", "-1.234,56")
/// into the backend's int64 cents string. Returns null when unparseable.
String? walletAmountToMinorUnits(String raw, {String? decimalSeparator}) {
  if (raw.trim().isEmpty) return '0';
  final value = parseExpensesAmount(raw, decimalSeparator: decimalSeparator);
  return value == null ? null : expensesMajorToMinor(value);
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
  bool _prefilled = false;
  String? _nameError;
  String? _balanceError;
  String _currency = '';
  String _category = 'cash';
  String _accountType = 'single_account';
  AccountStatus _status = AccountStatus.active;
  String _color = _kDefaultColor;
  String? _parentAccountId;
  ProviderSubscription<AsyncValue<AccountOut>>? _detailSub;

  bool get _isEdit => widget.accountId != null;

  @override
  void initState() {
    super.initState();
    _currency = ref.read(activeGroupNotifierProvider)?.currency ?? '';
    if (_isEdit) {
      // Listen (not read) so a deep link that lands here before the wallet
      // has loaded still fills the form once the fetch completes.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _detailSub = ref.listenManual<AsyncValue<AccountOut>>(
          accountDetailControllerProvider(widget.accountId!),
          (_, next) => next.whenData(_prefill),
          fireImmediately: true,
        );
      });
    }
  }

  void _prefill(AccountOut account) {
    if (!mounted || _prefilled) return;
    _prefilled = true;
    setState(() {
      _nameController.text = account.name;
      _currency = account.currency;
      _notesController.text = account.comment;
      _category = kWalletCategories.contains(account.category)
          ? account.category
          : 'cash';
      _accountType = _kBackendAccountTypes.contains(account.accountType)
          ? account.accountType
          : 'single_account';
      _status = account.status;
      _color = account.color.isEmpty ? _kDefaultColor : account.color;
      _parentAccountId = account.parentAccountId;
    });
  }

  @override
  void dispose() {
    _detailSub?.close();
    _nameController.dispose();
    _notesController.dispose();
    _initialBalanceController.dispose();
    super.dispose();
  }

  bool _validate(AppLocalizations l10n) {
    final name = _nameController.text.trim();
    final nameErr = name.isEmpty ? l10n.expensesWalletNameRequired : null;
    final balanceErr =
        !_isEdit &&
            walletAmountToMinorUnits(
                  _initialBalanceController.text,
                  decimalSeparator: expensesDecimalSeparator(context),
                ) ==
                null
        ? l10n.expensesWalletInitialBalanceInvalid
        : null;

    setState(() {
      _nameError = nameErr;
      _balanceError = balanceErr;
    });

    return nameErr == null && balanceErr == null;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (_submitting || !_validate(l10n)) return;

    setState(() => _submitting = true);

    try {
      final controller = ref.read(
        accountFormControllerProvider(widget.accountId).notifier,
      );

      if (_isEdit) {
        // Currency and parent are set-once on the backend (AccountUpdate has
        // no such fields), so they are not sent; accountType is left alone
        // because the server manages it when sub-wallets are added.
        await controller.saveEdit(
          widget.accountId!,
          AccountUpdate(
            name: _nameController.text.trim(),
            comment: _notesController.text.trim(),
            category: _category,
            color: _color,
            status: _status,
          ),
        );
      } else {
        final effectiveCurrency = _currency.isNotEmpty
            ? _currency
            : (ref.read(activeGroupNotifierProvider)?.currency ?? 'USD');
        await controller.saveCreate(
          AccountCreate(
            name: _nameController.text.trim(),
            currency: effectiveCurrency.toUpperCase(),
            comment: _notesController.text.trim(),
            category: _category,
            // Sub-wallets are always single accounts; the server promotes the
            // parent to multi_sub_accounts itself.
            accountType: _accountType,
            color: _color,
            status: AccountStatus.active,
            parentAccountId: _parentAccountId,
            initialBalance:
                walletAmountToMinorUnits(
                  _initialBalanceController.text,
                  decimalSeparator: expensesDecimalSeparator(context),
                ) ??
                '0',
          ),
        );
      }

      if (!mounted) return;
      setState(() => _submitting = false);
      unawaited(ref.read(accountListControllerProvider.notifier).load());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEdit
                ? l10n.expensesWalletUpdatedSuccess
                : l10n.expensesWalletSavedSuccess,
          ),
        ),
      );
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
    // Only top-level, active wallets can own sub-wallets.
    final parentCandidates = listState.accounts
        .where(
          (a) =>
              a.id != widget.accountId &&
              a.parentAccountId == null &&
              a.status == AccountStatus.active,
        )
        .toList(growable: false);
    final parentName = _parentAccountId == null
        ? null
        : listState.accounts
              .where((a) => a.id == _parentAccountId)
              .firstOrNull
              ?.name;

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
        cancelLabel: l10n.commonCancel,
        onCancel: () => context.pop(),
        onSubmit: _submitting ? null : _submit,
      ),
      body: SafeArea(
        child: HoomiOneUiResponsiveContent(
          maxWidth: HoomiOneUi.formMaxContentWidth,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
                      autofocus: !_isEdit,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      maxLength: _kNameMaxLength,
                      enabled: !_submitting,
                      decoration: InputDecoration(
                        labelText: l10n.expensesWalletNameLabel,
                        hintText: l10n.expensesWalletNameHint,
                        errorText: _nameError,
                        counterText: '',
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
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.expensesWalletTypeLabel,
                      ),
                      items: kWalletCategories
                          .map(
                            (c) => DropdownMenuItem<String>(
                              value: c,
                              child: Text(walletCategoryLabel(l10n, c)),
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
                    title: l10n.expensesWalletCurrencyLabel,
                    description: _isEdit ? l10n.expensesWalletSetOnceHint : '',
                    child: Consumer(
                      builder: (context, ref, _) {
                        final currencies = ref.watch(
                          currenciesControllerProvider,
                        );
                        final selected = currencies
                            .where(
                              (c) =>
                                  c.code.toUpperCase() ==
                                  _currency.toUpperCase(),
                            )
                            .firstOrNull
                            ?.code;
                        return DropdownButtonFormField<String>(
                          key: const Key('walletCurrencyDropdown'),
                          initialValue: selected,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: l10n.expensesWalletCurrencyLabel,
                          ),
                          items: currencies
                              .map(
                                (c) => DropdownMenuItem<String>(
                                  value: c.code,
                                  child: Text(
                                    '${c.code} — ${c.name} (${c.symbol})',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: _submitting || _isEdit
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
                  if (!_isEdit)
                    HoomiOneUiFormSection(
                      title: l10n.expensesWalletParentLabel,
                      description: l10n.expensesWalletParentNone,
                      child: DropdownButtonFormField<String?>(
                        key: const Key('walletParentDropdown'),
                        initialValue: _parentAccountId,
                        isExpanded: true,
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
                              child: Text(
                                a.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                        onChanged: _submitting
                            ? null
                            : (v) => setState(() => _parentAccountId = v),
                      ),
                    )
                  else if (parentName != null)
                    HoomiOneUiFormSection(
                      title: l10n.expensesWalletParentLabel,
                      description: l10n.expensesWalletSetOnceHint,
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: l10n.expensesWalletParentLabel,
                          enabled: false,
                        ),
                        child: Text(parentName),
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
                        textInputAction: TextInputAction.next,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[0-9.,\- ]'),
                          ),
                        ],
                        decoration: InputDecoration(
                          labelText: l10n.expensesWalletInitialBalanceLabel,
                          hintText: l10n.expensesWalletInitialBalanceHint,
                          errorText: _balanceError,
                        ),
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                  ],
                  // New wallets are always created active (the create
                  // endpoint has no status field); status is an edit-only
                  // control.
                  if (_isEdit) ...[
                    HoomiOneUiFormSection(
                      title: l10n.expensesWalletStatusLabel,
                      description: '',
                      child: DropdownButtonFormField<AccountStatus>(
                        key: const Key('walletStatusDropdown'),
                        initialValue: _status,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: l10n.expensesWalletStatusLabel,
                        ),
                        items: AccountStatus.values
                            .map(
                              (s) => DropdownMenuItem<AccountStatus>(
                                value: s,
                                child: Text(walletStatusLabel(l10n, s)),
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
                  ],
                  TextFormField(
                    controller: _notesController,
                    maxLines: 3,
                    maxLength: _kCommentMaxLength,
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
