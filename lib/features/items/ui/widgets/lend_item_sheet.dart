import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/lending_tab_controller.dart';
import '../../models/item_models.dart';
import 'item_date_field.dart';

class LendItemSheet extends ConsumerStatefulWidget {
  const LendItemSheet({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<LendItemSheet> createState() => _LendItemSheetState();
}

class _LendItemSheetState extends ConsumerState<LendItemSheet> {
  late final TextEditingController _borrowerController;
  late final TextEditingController _notesController;
  // Most loans start today; pre-filling saves a picker round trip.
  late DateTime _lentDate;
  DateTime? _expectedReturnDate;
  bool _isSubmitting = false;
  String? _borrowerError;
  String? _returnDateError;
  String? _submitError;

  @override
  void initState() {
    super.initState();
    _borrowerController = TextEditingController();
    _notesController = TextEditingController();
    final now = DateTime.now();
    _lentDate = DateTime(now.year, now.month, now.day);
  }

  @override
  void dispose() {
    _borrowerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dateFormat = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.lendingSheetTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _borrowerController,
                autofocus: true,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  labelText: l10n.lendingBorrowerNameLabel,
                  errorText: _borrowerError,
                  border: const OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                onChanged: (_) {
                  if (_borrowerError != null) {
                    setState(() => _borrowerError = null);
                  }
                },
              ),
              const SizedBox(height: 12),
              ItemDateField(
                key: const Key('lendSheetLentDate'),
                icon: Icons.calendar_today_outlined,
                label: l10n.lendingLentDateLabel,
                value: dateFormat.format(_lentDate),
                onTap: _isSubmitting ? null : _pickLentDate,
              ),
              const SizedBox(height: 12),
              ItemDateField(
                key: const Key('lendSheetReturnDate'),
                icon: Icons.event_outlined,
                label: l10n.lendingExpectedReturnLabel,
                value: _expectedReturnDate == null
                    ? null
                    : dateFormat.format(_expectedReturnDate!),
                errorText: _returnDateError,
                onTap: _isSubmitting ? null : _pickExpectedReturnDate,
                onClear: _expectedReturnDate == null || _isSubmitting
                    ? null
                    : () => setState(() {
                        _expectedReturnDate = null;
                        _returnDateError = null;
                      }),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _notesController,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  labelText: l10n.lendingNotesLabel,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              if (_submitError != null) ...[
                const SizedBox(height: 12),
                Text(_submitError!, style: TextStyle(color: colorScheme.error)),
              ],
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _isSubmitting ? null : _submit,
                icon: _isSubmitting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.handshake_outlined),
                label: Text(l10n.lendingSaveAction),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickLentDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _lentDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _lentDate = picked;
      _returnDateError = _validateReturnDate();
    });
  }

  Future<void> _pickExpectedReturnDate() async {
    final initial = _expectedReturnDate ?? _lentDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(_lentDate) ? _lentDate : initial,
      firstDate: _lentDate,
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _expectedReturnDate = picked;
      _returnDateError = _validateReturnDate();
    });
  }

  String? _validateReturnDate() {
    final due = _expectedReturnDate;
    if (due == null || !due.isBefore(_lentDate)) return null;
    return AppLocalizations.of(context)!.itemDetailLendingReturnBeforeLent;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final borrower = _borrowerController.text.trim();
    final returnError = _validateReturnDate();
    setState(() {
      _borrowerError = borrower.isEmpty
          ? l10n.lendingBorrowerNameRequired
          : null;
      _returnDateError = returnError;
      _submitError = null;
    });
    if (borrower.isEmpty || returnError != null) return;

    setState(() => _isSubmitting = true);
    final notes = _notesController.text.trim();
    final ok = await ref
        .read(lendingTabControllerProvider(widget.itemId).notifier)
        .createRecord(
          LendingRecordCreate(
            borrowerName: borrower,
            lentDate: _lentDate,
            expectedReturnDate: _expectedReturnDate,
            notes: notes.isEmpty ? null : notes,
          ),
        );
    if (!mounted) return;
    if (!ok) {
      final error = ref
          .read(lendingTabControllerProvider(widget.itemId))
          .mutationError;
      // Shown inline: a snackbar would render underneath this sheet.
      setState(() {
        _isSubmitting = false;
        // 409 `already_lent`: another loan of this item is still open.
        _submitError = error is ConflictException
            ? l10n.itemsLendingAlreadyLent
            : l10n.lendingSaveError;
      });
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.itemDetailLendingCreated(borrower))),
    );
  }
}
