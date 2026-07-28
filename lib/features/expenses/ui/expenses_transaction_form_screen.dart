import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transaction_detail_controller.dart';
import '../data/transaction_form_controller.dart';
import '../data/transaction_list_controller.dart';
import '../models/expenses_models.dart';

/// S3 — Transaction create / edit form with calculator modal and attachment.
class ExpensesTransactionFormScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionFormScreen({
    super.key,
    this.accountId,
    this.transactionId,
    this.showAppBar = false,
  });

  final String? accountId;
  final String? transactionId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTransactionFormScreen> createState() =>
      _ExpensesTransactionFormScreenState();
}

class _ExpensesTransactionFormScreenState
    extends ConsumerState<ExpensesTransactionFormScreen> {
  final _amountController = TextEditingController();
  final _payeeController = TextEditingController();
  final _notesController = TextEditingController();

  TransactionType _selectedType = TransactionType.expense;
  String? _selectedAccountId;
  String? _selectedCategoryId;
  DateTime? _selectedDate;
  XFile? _pickedXFile;
  PlatformFile? _pickedPlatformFile;
  bool _submitting = false;
  bool _scanning = false;
  String? _amountError;
  String? _accountError;
  bool _metaExpanded = false;

  bool get _isEdit => widget.transactionId != null;

  @override
  void initState() {
    super.initState();
    _selectedAccountId = widget.accountId;
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  void _prefill() {
    final asyncTx = ref.read(
      transactionDetailControllerProvider(widget.transactionId!),
    );
    asyncTx.whenData((tx) {
      if (!mounted) return;
      setState(() {
        _amountController.text = (double.tryParse(tx.amount) ?? 0)
            .toStringAsFixed(2);
        _selectedType = tx.type;
        _selectedAccountId = tx.accountId;
        _selectedCategoryId = tx.categoryId;
        _payeeController.text = tx.merchant;
        _notesController.text = tx.comment;
        _selectedDate = tx.date;
        if (tx.merchant.isNotEmpty || tx.comment.isNotEmpty) {
          _metaExpanded = true;
        }
      });
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _payeeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? amountErr;
    String? accountErr;

    final parsed = double.tryParse(_amountController.text.trim());
    if (parsed == null || parsed <= 0) {
      amountErr = l10n.expensesTransactionAmountInvalid;
    }
    if (_selectedAccountId == null || _selectedAccountId!.isEmpty) {
      accountErr = l10n.expensesTransactionWalletRequired;
    }

    setState(() {
      _amountError = amountErr;
      _accountError = accountErr;
    });

    return amountErr == null && accountErr == null;
  }

  void _openCalculator(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => _CalculatorModal(
        initialValue: double.tryParse(_amountController.text) ?? 0,
        onConfirm: (result) {
          _amountController.text = result.toStringAsFixed(2);
          Navigator.pop(context);
        },
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final xFile = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
    );
    if (xFile != null && mounted) {
      setState(() {
        _pickedXFile = xFile;
        _pickedPlatformFile = null;
        _metaExpanded = true;
      });
    }
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png', 'doc', 'docx'],
    );
    if (result != null && mounted) {
      setState(() {
        _pickedPlatformFile = result.files.single;
        _pickedXFile = null;
        _metaExpanded = true;
      });
    }
  }

  Future<void> _scanReceipt() async {
    final l10n = AppLocalizations.of(context)!;
    final xFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (xFile == null || !mounted) return;

    setState(() => _scanning = true);
    try {
      final result = await ref
          .read(
            transactionFormControllerProvider(widget.transactionId).notifier,
          )
          .recognizeReceipt(xFile.path, filename: xFile.name);
      if (!mounted) return;
      setState(() {
        _scanning = false;
        final amount = double.tryParse(result.amount);
        if (amount != null && amount > 0) {
          _amountController.text = amount.toStringAsFixed(2);
        }
        if (result.merchant.isNotEmpty) {
          _payeeController.text = result.merchant;
          _metaExpanded = true;
        }
        final parsedDate = DateTime.tryParse(result.date);
        if (parsedDate != null) _selectedDate = parsedDate;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesReceiptScanned)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _scanning = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesReceiptScanError)));
    }
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    setState(() => _submitting = true);

    try {
      final controller = ref.read(
        transactionFormControllerProvider(widget.transactionId).notifier,
      );

      final amount = _amountController.text.trim();
      final payee = _payeeController.text.trim();
      final notes = _notesController.text.trim();

      TransactionOut tx;
      if (!_isEdit) {
        tx = await controller.saveCreate(
          TransactionCreate(
            type: _selectedType,
            accountId: _selectedAccountId!,
            amount: amount,
            destAmount: amount,
            transactionTime:
                _selectedDate?.millisecondsSinceEpoch.toString() ??
                DateTime.now().millisecondsSinceEpoch.toString(),
            timezoneUtcOffset: DateTime.now().timeZoneOffset.inMinutes,
            comment: notes,
            hideAmount: false,
            scheduledCreated: false,
            categoryId: _selectedCategoryId,
            merchant: payee,
          ),
        );
      } else {
        tx = await controller.saveEdit(
          widget.transactionId!,
          TransactionUpdate(
            amount: amount,
            categoryId: _selectedCategoryId,
            comment: notes,
            merchant: payee,
            transactionTime: _selectedDate?.millisecondsSinceEpoch.toString(),
          ),
        );
      }

      // Upload attachment handled in Phase 107 (pictures CRUD).
      if (!mounted) return;
      ref.invalidate(transactionListControllerProvider(tx.accountId));
      if (!mounted) return;
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.expensesTransactionSaveError,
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

  String? get _pickedFileName =>
      _pickedXFile?.name ?? _pickedPlatformFile?.name;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final screenTitle = _isEdit
        ? l10n.expensesTransactionEditTitle
        : l10n.expensesTransactionAddTitle;

    return Scaffold(
      appBar: widget.showAppBar ? AppBar(title: Text(screenTitle)) : null,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _submitting,
        submitLabel: _isEdit
            ? l10n.expensesTransactionSaveChanges
            : l10n.expensesTransactionSave,
        cancelLabel: l10n.commonCancel,
        onCancel: () => context.pop(),
        onSubmit: _submitting ? null : _submit,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.formMaxContentWidth,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiOneUi.minimumSideMargin,
              ).copyWith(
                top: widget.showAppBar ? HoomiOneUi.sectionSpacing : 0,
                bottom: HoomiOneUi.largeSectionSpacing,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!widget.showAppBar)
                    HoomiOneUiViewingHeader(
                      title: screenTitle,
                      subtitle: '',
                    ),

                  // 1. Amount Section
                  HoomiOneUiFormSection(
                    title: l10n.expensesTransactionAmountLabel,
                    description: '',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SegmentedButton<TransactionType>(
                          segments: [
                            ButtonSegment(
                              value: TransactionType.income,
                              label: Text(l10n.expensesTransactionTypeIncome),
                              icon: const Icon(Icons.arrow_downward),
                            ),
                            ButtonSegment(
                              value: TransactionType.expense,
                              label: Text(l10n.expensesTransactionTypeExpense),
                              icon: const Icon(Icons.arrow_upward),
                            ),
                            ButtonSegment(
                              value: TransactionType.transfer,
                              label: Text(l10n.expensesTransactionTypeTransfer),
                              icon: const Icon(Icons.swap_horiz),
                            ),
                          ],
                          selected: {_selectedType},
                          onSelectionChanged: (s) =>
                              setState(() => _selectedType = s.first),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        HoomiOneUiFocusBlock(
                          padding: const EdgeInsets.symmetric(
                            vertical: HoomiSpacing.lg,
                            horizontal: HoomiSpacing.md,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _amountController,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  textAlign: TextAlign.center,
                                  style: HoomiOneUi.expandedTitle(context)
                                      ?.copyWith(color: colors.ink),
                                  enabled: !_submitting,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    errorText: _amountError,
                                    hintText: '0.00',
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.calculate_outlined,
                                  size: 28,
                                ),
                                color: colors.accent,
                                onPressed: _submitting
                                    ? null
                                    : () => _openCalculator(context),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        OutlinedButton.icon(
                          onPressed: (_submitting || _scanning)
                              ? null
                              : _scanReceipt,
                          icon: _scanning
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2),
                                )
                              : const Icon(
                                  Icons.document_scanner_outlined,
                                  size: 18,
                                ),
                          label: Text(
                            _scanning
                                ? l10n.expensesReceiptScanning
                                : l10n.expensesReceiptScan,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 2. Details Section
                  HoomiOneUiFormSection(
                    title: 'Details',
                    description: '',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          initialValue: _selectedAccountId ?? '',
                          enabled: !_submitting,
                          onChanged: (v) => setState(
                            () => _selectedAccountId =
                                v.trim().isEmpty ? null : v.trim(),
                          ),
                          decoration: InputDecoration(
                            labelText: l10n.expensesTransactionWalletLabel,
                            errorText: _accountError,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          initialValue: _selectedCategoryId ?? '',
                          enabled: !_submitting,
                          onChanged: (v) => setState(
                            () => _selectedCategoryId =
                                v.trim().isEmpty ? null : v.trim(),
                          ),
                          decoration: InputDecoration(
                            labelText: l10n.expensesTransactionCategoryLabel,
                            hintText: l10n.expensesTransactionCategoryOptional,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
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
                                    initialDate:
                                        _selectedDate ?? DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2100),
                                  );
                                  if (picked != null && mounted) {
                                    setState(() => _selectedDate = picked);
                                  }
                                },
                        ),
                      ],
                    ),
                  ),

                  // 3. Meta Section (collapsible)
                  HoomiOneUiFormSection(
                    title: 'Additional details',
                    description: '',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text('Show tags, notes and attachments'),
                          trailing: Icon(
                            _metaExpanded
                                ? Icons.expand_less
                                : Icons.expand_more,
                          ),
                          onTap: () {
                            setState(() {
                              _metaExpanded = !_metaExpanded;
                            });
                          },
                        ),
                        if (_metaExpanded) ...[
                          const SizedBox(height: HoomiSpacing.sm),
                          TextFormField(
                            controller: _payeeController,
                            enabled: !_submitting,
                            decoration: InputDecoration(
                              labelText: l10n.expensesTransactionPayeeLabel,
                              hintText: l10n.expensesTransactionPayeeHint,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          TextFormField(
                            controller: _notesController,
                            maxLines: 3,
                            enabled: !_submitting,
                            decoration: InputDecoration(
                              labelText: l10n.expensesTransactionNotesLabel,
                              hintText: l10n.expensesTransactionNotesHint,
                              alignLabelWithHint: true,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          Text(
                            l10n.expensesTransactionAttachmentLabel,
                            style: TextStyle(
                              fontSize: 14,
                              color: colors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.sm),
                          if (_pickedFileName != null)
                            Chip(
                              label: Text(
                                _pickedFileName!,
                                overflow: TextOverflow.ellipsis,
                              ),
                              deleteIcon: const Icon(Icons.close, size: 16),
                              onDeleted: () => setState(() {
                                _pickedXFile = null;
                                _pickedPlatformFile = null;
                              }),
                            ),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: _submitting
                                      ? null
                                      : () => _pickImage(ImageSource.gallery),
                                  icon: const Icon(
                                    Icons.photo_library_outlined,
                                    size: 18,
                                  ),
                                  label: Text(
                                    l10n.expensesTransactionAttachmentPickImage,
                                  ),
                                ),
                              ),
                              const SizedBox(width: HoomiSpacing.sm),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: _submitting
                                      ? null
                                      : () => _pickImage(ImageSource.camera),
                                  icon: const Icon(
                                    Icons.camera_alt_outlined,
                                    size: 18,
                                  ),
                                  label: Text(
                                    l10n.expensesTransactionAttachmentPickCamera,
                                  ),
                                ),
                              ),
                              const SizedBox(width: HoomiSpacing.sm),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: _submitting ? null : _pickFile,
                                  icon: const Icon(
                                    Icons.attach_file_outlined,
                                    size: 18,
                                  ),
                                  label: Text(
                                    l10n.expensesTransactionAttachmentPickFile,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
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
    // Replace display operators with ASCII for parsing
    final expr = _expression
        .replaceAll('−', '-')
        .replaceAll('×', '*')
        .replaceAll('÷', '/');

    // Split by operators, preserving them
    final parts = <String>[];
    final ops = <String>[];
    final buf = StringBuffer();

    for (int i = 0; i < expr.length; i++) {
      final ch = expr[i];
      if (ch == '+' || ch == '-' || ch == '*' || ch == '/') {
        // Negative number at start or after operator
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
