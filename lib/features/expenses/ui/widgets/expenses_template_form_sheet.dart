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

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../expenses/models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';
import 'expenses_template_frequency_picker.dart';
import 'expenses_template_tag_picker.dart';

class TemplateFormSheet extends ConsumerStatefulWidget {
  const TemplateFormSheet({super.key, this.template, this.isScheduled = false});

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
    return TemplateForm(
      name: t.name,
      transactionType: t.transactionType,
      amount: t.amount,
      accountId: t.accountId,
      categoryId: t.categoryId,
      relatedAccountId: t.relatedAccountId,
      relatedAccountAmount: t.relatedAccountAmount.isEmpty
          ? '0'
          : t.relatedAccountAmount,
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
    final errors =
        validateTemplateForm(_form, isScheduled: _isScheduled) ?? const {};
    if (errors.isNotEmpty) {
      setState(() {});
      return;
    }
    setState(() => _submitting = true);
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
    setState(() => _submitting = false);
    if (ok) {
      Navigator.of(context).pop(true);
    }
    // On failure: mutationError is set on the controller state; the
    // TemplatesScreen's ref.listenManual listener shows the snackbar.
    // The sheet remains open so the user can retry.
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
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final state = ref.watch(templatesPageControllerProvider);
    final errors =
        validateTemplateForm(_form, isScheduled: _isScheduled) ?? const {};
    final hasErrors = errors.isNotEmpty;
    final showCategory =
        _form.transactionType == TransactionType.expense ||
        _form.transactionType == TransactionType.income;
    final showDestination = _form.transactionType == TransactionType.transfer;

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
              Text(title, style: theme.textTheme.titleLarge),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                key: const Key('templateForm.name'),
                initialValue: _form.name,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldName,
                  border: const OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.sentences,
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
                  border: const OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: false,
                ),
                inputFormatters: [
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
                initialValue: _form.accountId,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldAccount,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<String>(value: null, child: Text('—')),
                  ...state.accounts.map(
                    (a) => DropdownMenuItem<String>(
                      value: a.id,
                      child: Text(a.name),
                    ),
                  ),
                ],
                onChanged: (v) => _updateForm(_form.copyWith(accountId: v)),
              ),
              if (showCategory) ...[
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  key: const Key('templateForm.category'),
                  initialValue: _form.categoryId,
                  decoration: InputDecoration(
                    labelText: l10n.templatesFieldCategory,
                    border: const OutlineInputBorder(),
                  ),
                  items: [
                    const DropdownMenuItem<String>(
                      value: null,
                      child: Text('—'),
                    ),
                    ...state.categories.map(
                      (c) => DropdownMenuItem<String>(
                        value: c.id,
                        child: Text(c.name),
                      ),
                    ),
                  ],
                  onChanged: (v) => _updateForm(_form.copyWith(categoryId: v)),
                ),
              ],
              if (showDestination) ...[
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  key: const Key('templateForm.relatedAccount'),
                  initialValue: _form.relatedAccountId,
                  decoration: InputDecoration(
                    labelText: l10n.templatesFieldRelatedAccount,
                    border: const OutlineInputBorder(),
                  ),
                  items: [
                    const DropdownMenuItem<String>(
                      value: null,
                      child: Text('—'),
                    ),
                    ...state.accounts
                        .where((a) => a.id != _form.accountId)
                        .map(
                          (a) => DropdownMenuItem<String>(
                            value: a.id,
                            child: Text(a.name),
                          ),
                        ),
                  ],
                  onChanged: (v) =>
                      _updateForm(_form.copyWith(relatedAccountId: v)),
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
                value: _isScheduled,
                contentPadding: EdgeInsets.zero,
                onChanged: (v) {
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
                _DatePickerField(
                  fieldKey: const Key('templateForm.nextTime'),
                  label: l10n.templatesFieldNextTime,
                  valueMs: _form.scheduleNextTime,
                  onPicked: (date) => _updateForm(
                    _form.copyWith(
                      scheduleNextTime: date.millisecondsSinceEpoch.toString(),
                    ),
                  ),
                ),
                if (errors.contains('scheduleNext')) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    _errorFor('scheduleNext')!,
                    style: TextStyle(color: colors.danger, fontSize: 12),
                  ),
                ],
                if (errors.contains('scheduleInterval')) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    _errorFor('scheduleInterval')!,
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
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton.icon(
                key: const Key('templateForm.saveButton'),
                onPressed: _submitting ? null : _onSave,
                icon: _submitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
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

class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.form});

  final TemplateForm form;

  String _frequency(AppLocalizations l10n) {
    return switch (form.scheduleType) {
      ScheduleType.daily => l10n.templatesFieldTypeDaily,
      ScheduleType.weekly => l10n.templatesFieldTypeWeekly,
      ScheduleType.monthly => l10n.templatesFieldTypeMonthly,
      ScheduleType.yearly => l10n.templatesFieldTypeYearly,
      ScheduleType.everyNdays => l10n.templatesFieldTypeEveryN(
        form.scheduleInterval,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final lines = <String>[
      _frequency(l10n),
      if (form.scheduleType == ScheduleType.weekly &&
          form.scheduleDaysOfWeek.isNotEmpty)
        '${l10n.templatesFieldDaysOfWeek}: ${form.scheduleDaysOfWeek}',
      if (form.scheduleType == ScheduleType.monthly &&
          form.scheduleDayOfMonth != null)
        '${l10n.templatesFieldDayOfMonth}: ${form.scheduleDayOfMonth}',
      if (form.scheduleTimezone.isNotEmpty)
        '${l10n.templatesFieldTimezone}: ${form.scheduleTimezone}',
      if (form.scheduleOccurrenceCount != null)
        '${l10n.templatesFieldOccurrenceCount}: ${form.scheduleOccurrenceCount}',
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

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({
    required this.fieldKey,
    required this.label,
    required this.valueMs,
    required this.onPicked,
  });

  final Key fieldKey;
  final String label;
  final String valueMs;
  final ValueChanged<DateTime> onPicked;

  String _format() {
    if (valueMs.isEmpty || valueMs == '0') return '';
    final n = int.tryParse(valueMs);
    if (n == null) return '';
    final d = DateTime.fromMillisecondsSinceEpoch(n);
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '${d.year}-$m-$day';
  }

  @override
  Widget build(BuildContext context) {
    final display = _format();
    return InkWell(
      key: fieldKey,
      onTap: () async {
        final now = DateTime.now();
        final initial = (valueMs.isEmpty || valueMs == '0')
            ? now
            : DateTime.fromMillisecondsSinceEpoch(
                int.tryParse(valueMs) ?? now.millisecondsSinceEpoch,
              );
        final picked = await showDatePicker(
          context: context,
          initialDate: initial,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) onPicked(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        child: Text(display.isEmpty ? '—' : display),
      ),
    );
  }
}
