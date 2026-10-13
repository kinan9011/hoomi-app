import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/maintenance_tab_controller.dart';
import '../../models/item_models.dart';
import 'item_date_field.dart';

/// Parses a user-typed, non-negative amount in either decimal convention:
/// `12.50`, `12,50`, `1.234,50`, `1,234.50`, `1 234,5`. When both `.` and
/// `,` appear the last one is the decimal point; a single kind of separator
/// is a decimal point when it appears once and grouping when repeated.
/// Empty input is 0; anything else unparseable returns null.
num? parseMaintenanceCost(String raw) {
  var text = raw.replaceAll(RegExp(r'[\s\u00A0\u202F]'), '');
  if (text.isEmpty) return 0;
  final seps = RegExp(r'[.,]').allMatches(text).toList();
  if (seps.isNotEmpty) {
    final last = seps.last.start;
    final mixed = text.contains('.') && text.contains(',');
    final decimalAt = mixed || seps.length == 1 ? last : -1;
    final buffer = StringBuffer();
    for (var i = 0; i < text.length; i++) {
      final ch = text[i];
      if (ch == '.' || ch == ',') {
        if (i == decimalAt) buffer.write('.');
      } else {
        buffer.write(ch);
      }
    }
    text = buffer.toString();
  }
  final value = num.tryParse(text);
  if (value == null || value < 0 || !value.isFinite) return null;
  return value;
}

class MaintenanceFormSheet extends ConsumerStatefulWidget {
  const MaintenanceFormSheet({super.key, required this.itemId, this.existing});

  final String itemId;
  final MaintenanceEntrySummary? existing;

  @override
  ConsumerState<MaintenanceFormSheet> createState() =>
      _MaintenanceFormSheetState();
}

class _MaintenanceFormSheetState extends ConsumerState<MaintenanceFormSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _costController;
  late final TextEditingController _notesController;
  DateTime? _scheduledDate;
  DateTime? _completedDate;
  bool _isSubmitting = false;
  String? _nameError;
  String? _costError;
  String? _dateError;
  String? _submitError;

  bool get _isCompleted => _completedDate != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _nameController = TextEditingController(text: existing?.name ?? '');
    _costController = TextEditingController(
      text: existing != null && existing.cost > 0
          ? existing.cost.toString()
          : '',
    );
    _notesController = TextEditingController(text: existing?.description ?? '');
    _scheduledDate = existing?.scheduledDate;
    _completedDate = existing?.completedDate;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _costController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dateFormat = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final isCreate = widget.existing == null;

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
                      isCreate
                          ? l10n.maintenanceSheetTitleCreate
                          : l10n.maintenanceSheetTitleEdit,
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
                controller: _nameController,
                enabled: !_isSubmitting,
                autofocus: isCreate,
                decoration: InputDecoration(
                  labelText: l10n.maintenanceNameLabel,
                  errorText: _nameError,
                  border: const OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                onChanged: (_) {
                  if (_nameError != null) setState(() => _nameError = null);
                },
              ),
              const SizedBox(height: 12),
              ItemDateField(
                key: const Key('maintenanceScheduledDate'),
                icon: Icons.event_outlined,
                label: l10n.maintenanceScheduledDateLabel,
                value: _scheduledDate == null
                    ? null
                    : dateFormat.format(_scheduledDate!),
                errorText: _dateError,
                onTap: _isSubmitting ? null : _pickScheduledDate,
                onClear: _scheduledDate == null || _isSubmitting
                    ? null
                    : () => setState(() => _scheduledDate = null),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _costController,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  labelText: l10n.maintenanceCostLabel,
                  errorText: _costError,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) {
                  if (_costError != null) setState(() => _costError = null);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _notesController,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  labelText: l10n.maintenanceNotesLabel,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                title: Text(l10n.maintenanceCompletedToggleLabel),
                value: _isCompleted,
                onChanged: _isSubmitting
                    ? null
                    : (v) => setState(() {
                        // Keep an existing completion date when toggled back
                        // on; default to today otherwise.
                        _completedDate = v
                            ? (widget.existing?.completedDate ?? _today())
                            : null;
                        _dateError = null;
                      }),
                contentPadding: EdgeInsets.zero,
              ),
              if (_isCompleted)
                ItemDateField(
                  key: const Key('maintenanceCompletedDate'),
                  icon: Icons.done_all,
                  label: l10n.itemDetailMaintenanceCompletedOn,
                  value: dateFormat.format(_completedDate!),
                  onTap: _isSubmitting ? null : _pickCompletedDate,
                ),
              if (_submitError != null) ...[
                const SizedBox(height: 12),
                Text(
                  _submitError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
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
                    : const Icon(Icons.save_outlined),
                label: Text(l10n.maintenanceSaveAction),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  Future<void> _pickScheduledDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _scheduledDate ?? _today(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _scheduledDate = picked;
      _dateError = null;
    });
  }

  Future<void> _pickCompletedDate() async {
    final today = _today();
    final current = _completedDate ?? today;
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isAfter(today) ? today : current,
      firstDate: DateTime(2000),
      lastDate: today,
    );
    if (picked == null || !mounted) return;
    setState(() => _completedDate = picked);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final name = _nameController.text.trim();
    final cost = parseMaintenanceCost(_costController.text);
    // The server rejects entries with neither date set.
    final missingDate = _scheduledDate == null && _completedDate == null;
    setState(() {
      _nameError = name.isEmpty ? l10n.maintenanceNameRequired : null;
      _costError = cost == null ? l10n.itemDetailMaintenanceCostInvalid : null;
      _dateError = missingDate ? l10n.itemDetailMaintenanceDateRequired : null;
      _submitError = null;
    });
    if (name.isEmpty || cost == null || missingDate) return;

    setState(() => _isSubmitting = true);
    final notifier = ref.read(
      maintenanceTabControllerProvider(widget.itemId).notifier,
    );
    final messenger = ScaffoldMessenger.of(context);
    final notes = _notesController.text.trim();
    final existing = widget.existing;
    final ok = existing == null
        ? await notifier.createEntry(
            MaintenanceEntryCreate(
              name: name,
              scheduledDate: _scheduledDate,
              completedDate: _completedDate,
              cost: cost,
              description: notes.isEmpty ? null : notes,
            ),
          )
        : await notifier.updateEntry(
            existing.id,
            MaintenanceEntryUpdate(
              name: name,
              scheduledDate: _scheduledDate,
              completedDate: _completedDate,
              cost: cost,
              description: notes.isEmpty ? null : notes,
              // PUT replaces all fields; the form doesn't edit this one.
              recurringIntervalDays: existing.recurringIntervalDays,
            ),
          );
    if (!mounted) return;
    if (!ok) {
      // Inline: a snackbar would render underneath this sheet.
      setState(() {
        _isSubmitting = false;
        _submitError = l10n.maintenanceSaveError;
      });
      return;
    }
    if (notifier.lastSaveQueued) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.savedOfflineWillSync)),
      );
    }
    Navigator.of(context).pop();
  }
}
