import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/lending_tab_controller.dart';
import '../../models/item_models.dart';

class LendItemSheet extends ConsumerStatefulWidget {
  const LendItemSheet({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<LendItemSheet> createState() => _LendItemSheetState();
}

class _LendItemSheetState extends ConsumerState<LendItemSheet> {
  late final TextEditingController _borrowerController;
  late final TextEditingController _notesController;
  DateTime? _lentDate;
  DateTime? _expectedReturnDate;
  bool _isSubmitting = false;
  String? _borrowerError;
  String? _lentDateError;

  @override
  void initState() {
    super.initState();
    _borrowerController = TextEditingController();
    _notesController = TextEditingController();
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
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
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
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Borrower name field
              TextField(
                controller: _borrowerController,
                decoration: InputDecoration(
                  labelText: l10n.lendingBorrowerNameLabel,
                  errorText: _borrowerError,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    borderSide: BorderSide(color: colors.hairlineSoft),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    borderSide: BorderSide(color: colors.accent, width: 2),
                  ),
                ),
                textCapitalization: TextCapitalization.words,
                onChanged: (_) {
                  if (_borrowerError != null) {
                    setState(() => _borrowerError = null);
                  }
                },
              ),
              const SizedBox(height: 12),

              // Lent date (required)
              OutlinedButton.icon(
                onPressed: () => _pickLentDate(context),
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(
                  _lentDate != null
                      ? '${l10n.lendingLentDateLabel}: ${dateFormat.format(_lentDate!)}'
                      : l10n.lendingLentDateLabel,
                ),
                style: OutlinedButton.styleFrom(
                  alignment: Alignment.centerLeft,
                  side: _lentDateError != null
                      ? BorderSide(color: Theme.of(context).colorScheme.error)
                      : null,
                ),
              ),
              if (_lentDateError != null)
                Padding(
                  padding: const EdgeInsets.only(left: 12, top: 4),
                  child: Text(
                    _lentDateError!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 12),

              // Expected return date (optional)
              OutlinedButton.icon(
                onPressed: () => _pickExpectedReturnDate(context),
                icon: const Icon(Icons.event_outlined),
                label: Text(
                  _expectedReturnDate != null
                      ? '${l10n.lendingExpectedReturnLabel}: ${dateFormat.format(_expectedReturnDate!)}'
                      : l10n.lendingExpectedReturnLabel,
                ),
                style: OutlinedButton.styleFrom(
                  alignment: Alignment.centerLeft,
                ),
              ),
              const SizedBox(height: 12),

              // Notes field
              TextField(
                controller: _notesController,
                decoration: InputDecoration(
                  labelText: l10n.lendingNotesLabel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    borderSide: BorderSide(color: colors.hairlineSoft),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    borderSide: BorderSide(color: colors.accent, width: 2),
                  ),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Save button — T-11-03-01: disabled when submitting
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.accent,
                  foregroundColor: Colors.white,
                ),
                onPressed: _isSubmitting ? null : () => _submit(context),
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

  Future<void> _pickLentDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _lentDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _lentDate = picked;
        _lentDateError = null;
      });
    }
  }

  Future<void> _pickExpectedReturnDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _expectedReturnDate ?? (_lentDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _expectedReturnDate = picked);
    }
  }

  Future<void> _submit(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    bool hasError = false;

    // Inline validation (D-09)
    if (_borrowerController.text.trim().isEmpty) {
      setState(() => _borrowerError = l10n.lendingBorrowerNameRequired);
      hasError = true;
    }
    if (_lentDate == null) {
      setState(() => _lentDateError = l10n.lendingLentDateRequired);
      hasError = true;
    }
    if (hasError) return;

    setState(() => _isSubmitting = true);

    try {
      await ref
          .read(lendingTabControllerProvider(widget.itemId).notifier)
          .createRecord(
            LendingRecordCreate(
              borrowerName: _borrowerController.text.trim(),
              lentDate: _lentDate,
              expectedReturnDate: _expectedReturnDate,
              notes: _notesController.text.trim().isEmpty
                  ? null
                  : _notesController.text.trim(),
            ),
          );

      if (!mounted) return;

      // Check for mutation error
      final state = ref.read(lendingTabControllerProvider(widget.itemId));
      if (state.mutationError != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.lendingSaveError)));
        return;
      }

      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      printLog('[LendItemSheet] _submit: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.lendingSaveError)),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }
}
