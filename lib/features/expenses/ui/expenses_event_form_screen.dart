import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/event_form_controller.dart';
import '../data/event_list_controller.dart';
import '../models/expenses_models.dart';

/// Finance event create / edit form screen.
///
/// T-83-11: endDate before startDate is rejected by _validate().
class ExpensesEventFormScreen extends ConsumerStatefulWidget {
  const ExpensesEventFormScreen({super.key, this.eventId});

  final String? eventId;

  @override
  ConsumerState<ExpensesEventFormScreen> createState() =>
      _ExpensesEventFormScreenState();
}

class _ExpensesEventFormScreenState
    extends ConsumerState<ExpensesEventFormScreen> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;

  bool _submitting = false;
  String? _nameError;
  String? _dateError;

  bool get _isEdit => widget.eventId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _prefill());
    }
  }

  void _prefill() {
    final events = ref.read(eventListControllerProvider).events;
    final event = events.where((e) => e.id == widget.eventId).firstOrNull;
    if (event == null || !mounted) return;
    setState(() {
      _nameController.text = event.name;
      _descriptionController.text = event.description;
      _startDate = event.startDate;
      _endDate = event.endDate;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  bool _validate() {
    final l10n = AppLocalizations.of(context)!;
    String? nameErr;
    String? dateErr;

    if (_nameController.text.trim().isEmpty) {
      nameErr = l10n.expensesEventNameRequired;
    }

    // T-83-11: endDate must not be before startDate if both are set.
    if (_startDate != null && _endDate != null) {
      if (_endDate!.isBefore(_startDate!)) {
        dateErr = 'End date must not be before start date';
      }
    }

    setState(() {
      _nameError = nameErr;
      _dateError = dateErr;
    });

    return nameErr == null && dateErr == null;
  }

  Future<void> _submit() async {
    if (!_validate()) return;

    setState(() => _submitting = true);

    try {
      final controller = ref.read(
        eventFormControllerProvider(widget.eventId).notifier,
      );

      if (_isEdit) {
        await controller.saveEdit(
          widget.eventId!,
          FinanceEventUpdate(
            name: _nameController.text.trim(),
            description: _descriptionController.text.trim(),
            startDate: _startDate,
            endDate: _endDate,
          ),
        );
      } else {
        await controller.saveCreate(
          FinanceEventCreate(
            name: _nameController.text.trim(),
            description: _descriptionController.text.trim(),
            startDate: _startDate,
            endDate: _endDate,
          ),
        );
      }

      // Refresh list so detail screen sees updated data.
      ref.read(eventListControllerProvider.notifier).load();

      if (!mounted) return;
      setState(() => _submitting = false);
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.expensesEventSaveError),
        ),
      );
    }
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _startDate = picked;
      // Clear date error when user picks a new date.
      _dateError = null;
    });
  }

  Future<void> _pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _endDate = picked;
      _dateError = null;
    });
  }

  String _formatDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? l10n.expensesEventEditTitle : l10n.expensesEventAddTitle,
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
                // Name field (required, max 120 chars)
                TextFormField(
                  controller: _nameController,
                  enabled: !_submitting,
                  maxLength: 120,
                  decoration: InputDecoration(
                    labelText: l10n.expensesEventNameLabel,
                    errorText: _nameError,
                    counterText: '',
                  ),
                  onChanged: (_) => setState(() => _nameError = null),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Description field (optional, multi-line)
                TextFormField(
                  controller: _descriptionController,
                  enabled: !_submitting,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.expensesEventDescriptionLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                // Start date picker (optional)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.expensesEventStartDateLabel),
                  subtitle: _startDate != null
                      ? Text(_formatDate(_startDate!))
                      : null,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_startDate != null)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: _submitting
                              ? null
                              : () => setState(() {
                                  _startDate = null;
                                  _dateError = null;
                                }),
                        ),
                      const Icon(Icons.calendar_today_outlined),
                    ],
                  ),
                  onTap: _submitting ? null : _pickStartDate,
                ),
                // End date picker (optional)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.expensesEventEndDateLabel),
                  subtitle: _endDate != null
                      ? Text(_formatDate(_endDate!))
                      : null,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_endDate != null)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: _submitting
                              ? null
                              : () => setState(() {
                                  _endDate = null;
                                  _dateError = null;
                                }),
                        ),
                      const Icon(Icons.calendar_today_outlined),
                    ],
                  ),
                  onTap: _submitting ? null : _pickEndDate,
                ),
                // Date range error (T-83-11)
                if (_dateError != null) ...[
                  Text(
                    _dateError!,
                    style: TextStyle(fontSize: 12, color: colors.danger),
                  ),
                ],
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
                      : Text(l10n.expensesEventSave),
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
