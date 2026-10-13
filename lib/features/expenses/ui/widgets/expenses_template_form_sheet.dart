// Parity template form sheet — replaces the legacy name/description-only form
// with the full Vue-parity sheet described in
// `docs/superpowers/specs/2026-07-31-templates-vue-parity-design.md`.
//
// State model:
//   - `_form` is the canonical `TemplateForm` (the wire payload the controller
//     consumes). It is updated in place through `copyWith`.
//   - `_isScheduled` is a UI-only toggle: controls whether the schedule fields
//     are visible, and is forwarded to the controller via `isScheduled` so it
//     can flatten the schedule fields to zero/empty for normal templates.
//
// Mutation flow:
//   - On save: validate → controller.create(form, isScheduled) or
//     controller.update(id, form, isScheduled). Mutations return `bool`; the
//     sheet only pops on success. Failures keep the form mounted so the user
//     can retry.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../expenses/models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';
import 'expenses_template_frequency_picker.dart';
import 'expenses_template_tag_picker.dart';

class TemplateFormSheet extends ConsumerStatefulWidget {
  const TemplateFormSheet({
    super.key,
    this.template,
    this.isScheduled = false,
    this.showTitle = true,
  });

  /// Hide the in-sheet title when hosted by a page that has its own AppBar.
  final bool showTitle;

  /// When non-null, the sheet is in edit mode and pre-populates from this
  /// template. When null, the sheet is in create mode.
  final TemplateOut? template;

  /// Override for the "is this scheduled?" toggle. The legacy
  /// `TemplateFormSheet.show` defaults to `false` to preserve the existing
  /// create-flow contract. Callers that want scheduled-by-default create
  /// sheets can pass `true` explicitly.
  final bool isScheduled;

  /// Shows the parity form sheet. Returns [true] when a template was saved.
  static Future<bool?> show(
    BuildContext context, {
    TemplateOut? template,
    bool isScheduled = false,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) =>
          TemplateFormSheet(template: template, isScheduled: isScheduled),
    );
  }

  @override
  ConsumerState<TemplateFormSheet> createState() => _TemplateFormSheetState();
}

class _TemplateFormSheetState extends ConsumerState<TemplateFormSheet> {
  late TemplateForm _form;
  late bool _isScheduled;
  bool _submitting = false;

  /// Validation messages appear only after the first save attempt, not
  /// while the user is still filling in an empty form.
  bool _showErrors = false;
  String? _saveError;

  @override
  void initState() {
    super.initState();
    _form = widget.template == null
        ? _emptyForm()
        : _formFromTemplate(widget.template!);
    _isScheduled = widget.template == null
        ? widget.isScheduled
        : widget.template!.templateType != 'normal';
    if (widget.template == null &&
        widget.isScheduled &&
        _form.scheduleInterval == 0) {
      _form = _form.copyWith(
        scheduleInterval: 1,
        scheduleType: ScheduleType.monthly,
      );
    }
  }

  TemplateForm _emptyForm() {
    return TemplateForm(
      name: '',
      transactionType: TransactionType.expense,
      amount: '',
      scheduleType: ScheduleType.daily,
      scheduleInterval: 0,
      scheduleNextTime: '0',
    );
  }

  TemplateForm _formFromTemplate(TemplateOut t) {
    final next = t.scheduleNextTime == '0' ? '' : t.scheduleNextTime;
    // Wire amounts are minor units (cents); the form edits major units.
    return TemplateForm(
      name: t.name,
      transactionType: t.transactionType,
      amount: templateAmountFromMinor(t.amount),
      accountId: t.accountId,
      categoryId: t.categoryId,
      relatedAccountId: t.relatedAccountId,
      relatedAccountAmount: templateAmountFromMinor(t.relatedAccountAmount),
      comment: t.comment,
      scheduleType: t.scheduleType,
      scheduleInterval: t.scheduleInterval,
      scheduleNextTime: next,
      autoExecute: t.autoExecute,
      isActive: t.isActive,
      tagIds: List<String>.from(t.tagIds),
      scheduleDaysOfWeek: t.scheduleDaysOfWeek,
      scheduleDayOfMonth: t.scheduleDayOfMonth == 0
          ? null
          : t.scheduleDayOfMonth,
      scheduleMonthAnchor: t.scheduleMonthAnchor == 0
          ? null
          : t.scheduleMonthAnchor,
      scheduleDayAnchor: t.scheduleDayAnchor == 0 ? null : t.scheduleDayAnchor,
      scheduleTimezone: t.scheduleTimezone,
      scheduleStartDate: t.scheduleStartDate,
      scheduleEndDate: t.scheduleEndDate,
      scheduleOccurrenceCount: t.scheduleOccurrenceCount == 0
          ? null
          : t.scheduleOccurrenceCount,
    );
  }

  void _updateForm(TemplateForm next) {
    setState(() => _form = next);
  }

  Future<void> _onSave() async {
    if (_submitting) return;
    final errors =
        validateTemplateForm(_form, isScheduled: _isScheduled) ?? const {};
    if (errors.isNotEmpty) {
      setState(() => _showErrors = true);
      return;
    }
    setState(() {
      _submitting = true;
      _saveError = null;
    });
    final notifier = ref.read(templatesPageControllerProvider.notifier);
    final bool ok;
    if (widget.template == null) {
      ok = await notifier.create(_form, isScheduled: _isScheduled);
    } else {
      ok = await notifier.update(
        widget.template!.id,
        _form,
        isScheduled: _isScheduled,
      );
    }
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pop(true);
      return;
    }
    // On failure the sheet stays open (values preserved) and shows the
    // error inline — a snackbar behind a modal sheet is easy to miss, and
    // the routed form screen has no screen-level listener.
    final l10n = AppLocalizations.of(context)!;
    final err = ref.read(templatesPageControllerProvider).mutationError;
    setState(() {
      _submitting = false;
      _saveError = err == null
          ? l10n.commonActionFailed
          : userErrorMessage(
              err,
              widget.template == null
                  ? l10n.templatesCreateError
                  : l10n.templatesUpdateError,
            );
    });
  }

  String? _errorFor(String code) {
    final l10n = AppLocalizations.of(context)!;
    return switch (code) {
      'name' => l10n.templatesFieldNameRequired,
      'amountMissing' => l10n.templatesFieldAmountRequired,
      'amountNumeric' => l10n.templatesErrorAmountNumeric,
      'amountNegative' => l10n.templatesErrorAmountNegative,
      'transferDest' => l10n.templatesErrorTransferDest,
      'transferSameAccount' => l10n.templatesErrorTransferSame,
      'scheduleInterval' => l10n.templatesErrorInterval,
      'scheduleNext' => l10n.templatesFieldNextTimeRequired,
      'scheduleAccount' => l10n.expensesTemplateErrorAccountRequired,
      'scheduleDayOfMonth' => l10n.expensesTemplateErrorDayOfMonth,
      'scheduleEndBeforeStart' => l10n.expensesTemplateErrorEndBeforeStart,
      'scheduleOccurrences' => l10n.expensesTemplateErrorOccurrences,
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final state = ref.watch(templatesPageControllerProvider);
    final errors = _showErrors
        ? (validateTemplateForm(_form, isScheduled: _isScheduled) ?? const {})
        : const <String>{};
    final hasErrors = errors.isNotEmpty;
    final showCategory =
        _form.transactionType == TransactionType.expense ||
        _form.transactionType == TransactionType.income;
    final showDestination = _form.transactionType == TransactionType.transfer;
    final isEdit = widget.template != null;

    // DropdownButtonFormField asserts that its value is one of the items. A
    // template can reference an archived/deleted account or category, or the
    // destination can collide with a newly chosen source — fall back to
    // "none" instead of crashing.
    final accountIds = {for (final a in state.accounts) a.id};
    final categoryOptions = state.categories
        .where(
          (c) =>
              c.categoryType == null ||
              c.categoryType!.isEmpty ||
              c.categoryType == _form.transactionType.wireValue ||
              c.id == _form.categoryId,
        )
        .toList(growable: false);
    final accountValue = accountIds.contains(_form.accountId)
        ? _form.accountId
        : null;
    final categoryValue = categoryOptions.any((c) => c.id == _form.categoryId)
        ? _form.categoryId
        : null;
    final destinationOptions = state.accounts
        .where((a) => a.id != _form.accountId)
        .toList(growable: false);
    final destinationValue =
        destinationOptions.any((a) => a.id == _form.relatedAccountId)
        ? _form.relatedAccountId
        : null;

    final title = widget.template == null
        ? l10n.templatesCreateTitle
        : l10n.templatesEditTitle;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.md,
        HoomiSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Form(
          autovalidateMode: hasErrors
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.showTitle) ...[
                Text(title, style: theme.textTheme.titleLarge),
                const SizedBox(height: HoomiSpacing.md),
              ],
              TextFormField(
                key: const Key('templateForm.name'),
                initialValue: _form.name,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldName,
                  border: const OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                maxLength: 64, // backend: validate:"required,max=64"
                onChanged: (v) => _updateForm(_form.copyWith(name: v)),
              ),
              if (errors.contains('name')) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  _errorFor('name')!,
                  style: TextStyle(color: colors.danger, fontSize: 12),
                ),
              ],
              const SizedBox(height: HoomiSpacing.md),
              DropdownButtonFormField<TransactionType>(
                key: const Key('templateForm.transactionType'),
                initialValue: _form.transactionType,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldTransactionType,
                  border: const OutlineInputBorder(),
                ),
                items: TransactionType.values
                    .map(
                      (t) => DropdownMenuItem(
                        value: t,
                        child: Text(_typeLabel(t, l10n)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  _updateForm(
                    _form.copyWith(
                      transactionType: v,
                      clearCategoryId: true,
                      clearRelatedAccountId: true,
                    ),
                  );
                },
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                key: const Key('templateForm.amount'),
                initialValue: _form.amount,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldAmount,
                  suffixText: state.accounts
                      .where((a) => a.id == _form.accountId)
                      .map((a) => a.currency.toUpperCase())
                      .firstOrNull,
                  border: const OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: false,
                ),
                inputFormatters: [
                  // Accept the locale's comma as decimal separator too.
                  _CommaToDotFormatter(),
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  _MaxOneDotFormatter(),
                ],
                onChanged: (v) => _updateForm(_form.copyWith(amount: v)),
              ),
              if (errors.contains('amountMissing') ||
                  errors.contains('amountNumeric') ||
                  errors.contains('amountNegative')) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  _errorFor(
                    errors.contains('amountMissing')
                        ? 'amountMissing'
                        : errors.contains('amountNumeric')
                        ? 'amountNumeric'
                        : 'amountNegative',
                  )!,
                  style: TextStyle(color: colors.danger, fontSize: 12),
                ),
              ],
              const SizedBox(height: HoomiSpacing.md),
              DropdownButtonFormField<String>(
                key: const Key('templateForm.account'),
                initialValue: accountValue,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldAccount,
                  errorText: errors.contains('scheduleAccount')
                      ? _errorFor('scheduleAccount')
                      : null,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<String>(value: null, child: Text('—')),
                  ...state.accounts.map(
                    (a) => DropdownMenuItem<String>(
                      value: a.id,
                      child: Text(a.name, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ],
                onChanged: (v) => _updateForm(
                  _form.copyWith(accountId: v, clearAccountId: v == null),
                ),
              ),
              if (showCategory) ...[
                const SizedBox(height: HoomiSpacing.md),
                // Re-key per type so a cleared category also resets the
                // field's internal value.
                KeyedSubtree(
                  key: ValueKey(_form.transactionType),
                  child: DropdownButtonFormField<String>(
                    key: const Key('templateForm.category'),
                    initialValue: categoryValue,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.templatesFieldCategory,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      const DropdownMenuItem<String>(
                        value: null,
                        child: Text('—'),
                      ),
                      ...categoryOptions.map(
                        (c) => DropdownMenuItem<String>(
                          value: c.id,
                          child: Text(c.name, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                    onChanged: (v) => _updateForm(
                      _form.copyWith(categoryId: v, clearCategoryId: v == null),
                    ),
                  ),
                ),
              ],
              if (showDestination) ...[
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  key: const Key('templateForm.relatedAccount'),
                  initialValue: destinationValue,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.templatesFieldRelatedAccount,
                    border: const OutlineInputBorder(),
                  ),
                  items: [
                    const DropdownMenuItem<String>(
                      value: null,
                      child: Text('—'),
                    ),
                    ...destinationOptions.map(
                      (a) => DropdownMenuItem<String>(
                        value: a.id,
                        child: Text(a.name, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                  ],
                  onChanged: (v) => _updateForm(
                    _form.copyWith(
                      relatedAccountId: v,
                      clearRelatedAccountId: v == null,
                    ),
                  ),
                ),
                if (errors.contains('transferDest') ||
                    errors.contains('transferSameAccount')) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    _errorFor(
                      errors.contains('transferDest')
                          ? 'transferDest'
                          : 'transferSameAccount',
                    )!,
                    style: TextStyle(color: colors.danger, fontSize: 12),
                  ),
                ],
              ],
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                key: const Key('templateForm.comment'),
                initialValue: _form.comment,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldComment,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 2,
                maxLength: 255, // backend: validate:"omitempty,max=255"
                onChanged: (v) => _updateForm(_form.copyWith(comment: v)),
              ),
              const SizedBox(height: HoomiSpacing.md),
              SwitchListTile(
                key: const Key('templateForm.autoExecute'),
                title: Text(l10n.templatesFieldAutoExecute),
                value: _form.autoExecute,
                contentPadding: EdgeInsets.zero,
                onChanged: (v) => _updateForm(_form.copyWith(autoExecute: v)),
              ),
              SwitchListTile(
                key: const Key('templateForm.isActive'),
                title: Text(l10n.templatesFieldIsActive),
                value: _form.isActive,
                contentPadding: EdgeInsets.zero,
                onChanged: (v) => _updateForm(_form.copyWith(isActive: v)),
              ),
              SwitchListTile(
                key: const Key('templateForm.isScheduled'),
                title: Text(l10n.templatesFieldIsScheduled),
                // The backend update DTO has no templateType, so the kind
                // cannot change after creation. Flipping it off on a
                // scheduled template used to send interval 0 for a row that
                // stays "scheduled" — which hangs the backend scheduler.
                subtitle: isEdit
                    ? Text(l10n.expensesTemplateTypeLocked)
                    : Text(l10n.expensesTemplateScheduledHint),
                value: _isScheduled,
                contentPadding: EdgeInsets.zero,
                onChanged: isEdit
                    ? null
                    : (v) {
                        setState(() {
                          _isScheduled = v;
                          if (v && _form.scheduleInterval == 0) {
                            _form = _form.copyWith(
                              scheduleInterval: 1,
                              scheduleType: ScheduleType.monthly,
                            );
                          }
                        });
                      },
              ),
              if (_isScheduled) ...[
                const SizedBox(height: HoomiSpacing.md),
                TemplateFrequencyPicker(
                  key: const Key('templateForm.frequency'),
                  form: _form,
                  onChanged: _updateForm,
                ),
                const SizedBox(height: HoomiSpacing.md),
                TemplateDateField(
                  fieldKey: const Key('templateForm.nextTime'),
                  label: l10n.expensesTemplateNextRun,
                  valueMs: int.tryParse(_form.scheduleNextTime) ?? 0,
                  errorText: errors.contains('scheduleNext')
                      ? _errorFor('scheduleNext')
                      : null,
                  onChanged: (ms) => _updateForm(
                    _form.copyWith(scheduleNextTime: ms.toString()),
                  ),
                ),
                for (final code in const [
                  'scheduleInterval',
                  'scheduleDayOfMonth',
                  'scheduleEndBeforeStart',
                  'scheduleOccurrences',
                ])
                  if (errors.contains(code)) ...[
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      _errorFor(code)!,
                      style: TextStyle(color: colors.danger, fontSize: 12),
                    ),
                  ],
                const SizedBox(height: HoomiSpacing.md),
                _PreviewCard(form: _form),
              ],
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.templatesFieldTagsTitle,
                style: TextStyle(
                  color: colors.ink,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              TemplateTagPicker(
                form: _form,
                tags: state.tags,
                tagGroups: state.tagGroups,
                onChanged: _updateForm,
              ),
              if (_saveError != null) ...[
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  _saveError!,
                  key: const Key('templateForm.saveError'),
                  style: TextStyle(color: colors.danger, fontSize: 13),
                ),
              ],
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton.icon(
                key: const Key('templateForm.saveButton'),
                onPressed: _submitting ? null : _onSave,
                icon: _submitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_outlined),
                label: Text(l10n.templatesSaveAction),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _typeLabel(TransactionType t, AppLocalizations l10n) => switch (t) {
    TransactionType.income => l10n.templatesFieldTypeIncome,
    TransactionType.expense => l10n.templatesFieldTypeExpense,
    TransactionType.transfer => l10n.templatesFieldTypeTransfer,
    TransactionType.modifyBalance => l10n.templatesFieldTypeModifyBalance,
  };
}

/// Human-readable summary of a template's schedule, shared by the form
/// preview and the template card.
String describeTemplateFrequency(
  AppLocalizations l10n,
  ScheduleType type,
  int interval,
) {
  final n = interval < 1 ? 1 : interval;
  return switch (type) {
    ScheduleType.daily =>
      n == 1 ? l10n.templatesFieldTypeDaily : l10n.templatesFieldTypeEveryN(n),
    ScheduleType.everyNdays => l10n.templatesFieldTypeEveryN(n),
    ScheduleType.weekly =>
      n == 1
          ? l10n.templatesFieldTypeWeekly
          : l10n.expensesTemplateEveryNWeeks(n),
    ScheduleType.monthly =>
      n == 1
          ? l10n.templatesFieldTypeMonthly
          : l10n.expensesTemplateEveryNMonths(n),
    ScheduleType.yearly =>
      n == 1
          ? l10n.templatesFieldTypeYearly
          : l10n.expensesTemplateEveryNYears(n),
  };
}

class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.form});

  final TemplateForm form;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat.yMMMd(locale);
    String date(int ms) =>
        dateFmt.format(DateTime.fromMillisecondsSinceEpoch(ms));
    final days = parseTemplateDaysOfWeek(form.scheduleDaysOfWeek);
    final next = int.tryParse(form.scheduleNextTime) ?? 0;
    final lines = <String>[
      describeTemplateFrequency(l10n, form.scheduleType, form.scheduleInterval),
      if (form.scheduleType == ScheduleType.weekly && days.isNotEmpty)
        '${l10n.templatesFieldDaysOfWeek}: '
            '${(days.toList()..sort()).map((d) => templateWeekdayName(locale, d, short: true)).join(', ')}',
      if (form.scheduleType == ScheduleType.monthly &&
          form.scheduleDayOfMonth != null)
        '${l10n.templatesFieldDayOfMonth}: ${form.scheduleDayOfMonth}',
      if (next > 0) l10n.templatesCardScheduleNext(date(next)),
      if (form.scheduleEndDate > 0)
        l10n.expensesTemplatePreviewEndsOn(date(form.scheduleEndDate)),
      if (form.scheduleOccurrenceCount != null)
        l10n.expensesTemplatePreviewEndsAfter(form.scheduleOccurrenceCount!),
      if (form.scheduleTimezone.isNotEmpty)
        '${l10n.templatesFieldTimezone}: ${form.scheduleTimezone}',
    ];
    return Container(
      key: const Key('templateForm.preview'),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.templatesFormPreview,
            style: TextStyle(
              color: colors.inkSoft,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          for (final line in lines)
            Text(line, style: TextStyle(color: colors.ink, fontSize: 13)),
        ],
      ),
    );
  }
}

class _MaxOneDotFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final dots = '.'.allMatches(newValue.text).length;
    return dots <= 1 ? newValue : oldValue;
  }
}

class _CommaToDotFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (!newValue.text.contains(',')) return newValue;
    return newValue.copyWith(text: newValue.text.replaceAll(',', '.'));
  }
}
