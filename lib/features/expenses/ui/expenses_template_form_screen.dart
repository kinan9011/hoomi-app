import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/expenses_repository.dart';
import '../data/templates_list_controller.dart';
import '../models/expenses_models.dart';

/// Create / edit a template (Phase 104 — UI-07).
class ExpensesTemplateFormScreen extends ConsumerStatefulWidget {
  const ExpensesTemplateFormScreen({
    super.key,
    this.templateId,
    this.showAppBar = true,
  });

  final String? templateId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTemplateFormScreen> createState() =>
      _ExpensesTemplateFormScreenState();
}

class _ExpensesTemplateFormScreenState
    extends ConsumerState<ExpensesTemplateFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _commentController = TextEditingController();
  final _intervalController = TextEditingController(text: '1');

  ScheduleType _scheduleType = ScheduleType.monthly;
  TransactionType _transactionType = TransactionType.expense;
  TemplateOut? _existing;
  bool _loadingExisting = false;
  bool _saving = false;

  bool get _isEdit => widget.templateId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _loadingExisting = true;
      _loadExisting();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _commentController.dispose();
    _intervalController.dispose();
    super.dispose();
  }

  Future<void> _loadExisting() async {
    try {
      final repo = ref.read(expensesRepositoryProvider);
      final tpl = await repo.fetchTemplate(widget.templateId!);
      if (!mounted) return;
      setState(() {
        _existing = tpl;
        _nameController.text = tpl.name;
        _amountController.text = tpl.amount == '0' ? '' : tpl.amount;
        _commentController.text = tpl.comment;
        _intervalController.text = tpl.scheduleInterval.toString();
        _scheduleType = tpl.scheduleType;
        _transactionType = tpl.transactionType;
        _loadingExisting = false;
      });
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TemplateForm] loadExisting failed');
      setState(() => _loadingExisting = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final name = _nameController.text.trim();
    final amount = _amountController.text.trim();
    final comment = _commentController.text.trim();
    final interval = int.tryParse(_intervalController.text.trim()) ?? 1;
    final controller = ref.read(templatesListControllerProvider.notifier);

    try {
      if (_isEdit) {
        await controller.update(
          widget.templateId!,
          TemplateUpdate(
            name: name,
            transactionType: _transactionType,
            amount: amount.isEmpty ? '0' : amount,
            comment: comment,
            scheduleType: _scheduleType,
            scheduleInterval: interval,
            scheduleNextTime: _existing?.scheduleNextTime ?? '0',
          ),
        );
      } else {
        await controller.create(
          TemplateCreate(
            name: name,
            transactionType: _transactionType,
            amount: amount.isEmpty ? '0' : amount,
            comment: comment,
            scheduleType: _scheduleType,
            scheduleInterval: interval,
            scheduleNextTime: _existing?.scheduleNextTime ?? '0',
          ),
        );
      }
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesTemplateSaved)));
      context.pop();
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TemplateForm] save failed');
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesTemplateSaveError)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final title = _isEdit
        ? l10n.expensesEditTemplateCta
        : l10n.expensesAddTemplateCta;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _saving,
        submitLabel: l10n.expensesTemplateSave,
        cancelLabel:
            l10n.expensesTemplateDeleteCancel, // Use existing l10n for cancel
        onCancel: () => context.pop(),
        onSubmit: _saving ? null : _save,
      ),
      body: SafeArea(
        child: _loadingExisting
            ? const LoadingView()
            : HoomiOneUiResponsiveContent(
                maxWidth: HoomiOneUi.formMaxContentWidth,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiOneUi.minimumSideMargin,
                    vertical: HoomiSpacing.lg,
                  ),
                  child: Form(
                    key: _formKey,
                    child: HoomiOneUiFormSection(
                      title: title,
                      description: '',
                      focus: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: l10n.expensesTemplateNameLabel,
                            ),
                            validator: (value) =>
                                value == null || value.trim().isEmpty
                                ? l10n.expensesTemplateNameRequired
                                : null,
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          DropdownButtonFormField<TransactionType>(
                            initialValue: _transactionType,
                            decoration: const InputDecoration(
                              labelText: 'Type',
                            ),
                            items: TransactionType.values
                                .map(
                                  (t) => DropdownMenuItem(
                                    value: t,
                                    child: Text(t.name),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _transactionType = v);
                              }
                            },
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          TextFormField(
                            controller: _amountController,
                            decoration: InputDecoration(
                              labelText: l10n.expensesTemplateAmountLabel,
                            ),
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9\.\-]'),
                              ),
                            ],
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          TextFormField(
                            controller: _commentController,
                            decoration: InputDecoration(
                              labelText: l10n.expensesTemplateCommentLabel,
                            ),
                            maxLines: 2,
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          DropdownButtonFormField<ScheduleType>(
                            initialValue: _scheduleType,
                            decoration: InputDecoration(
                              labelText: l10n.expensesTemplateScheduleLabel,
                            ),
                            items: ScheduleType.values
                                .map(
                                  (t) => DropdownMenuItem(
                                    value: t,
                                    child: Text(t.name),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _scheduleType = v);
                              }
                            },
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          TextFormField(
                            controller: _intervalController,
                            decoration: const InputDecoration(
                              labelText: 'Interval',
                            ),
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
