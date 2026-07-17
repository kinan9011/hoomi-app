import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/logging/logs.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/maintenance_tab_controller.dart';
import '../../models/item_models.dart';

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
  bool _isCompleted = false;
  bool _isSubmitting = false;
  String? _nameError;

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
    _isCompleted = existing?.completedDate != null;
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
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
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
              // Header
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
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Name field
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: l10n.maintenanceNameLabel,
                  errorText: _nameError,
                  border: const OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.sentences,
                onChanged: (_) {
                  if (_nameError != null) {
                    setState(() => _nameError = null);
                  }
                },
              ),
              const SizedBox(height: 12),

              // Scheduled date
              OutlinedButton.icon(
                onPressed: () => _pickScheduledDate(context),
                icon: const Icon(Icons.calendar_today_outlined),
                label: Text(
                  _scheduledDate != null
                      ? '${l10n.maintenanceScheduledDateLabel}: ${dateFormat.format(_scheduledDate!)}'
                      : l10n.maintenanceScheduledDateLabel,
                ),
                style: OutlinedButton.styleFrom(
                  alignment: Alignment.centerLeft,
                ),
              ),
              const SizedBox(height: 12),

              // Cost field
              TextField(
                controller: _costController,
                decoration: InputDecoration(
                  labelText: l10n.maintenanceCostLabel,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              const SizedBox(height: 12),

              // Notes field
              TextField(
                controller: _notesController,
                decoration: InputDecoration(
                  labelText: l10n.maintenanceNotesLabel,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 8),

              // Completed toggle
              SwitchListTile(
                title: Text(l10n.maintenanceCompletedToggleLabel),
                value: _isCompleted,
                onChanged: (v) => setState(() => _isCompleted = v),
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 16),

              // Save button
              FilledButton.icon(
                onPressed: _isSubmitting ? null : () => _submit(context),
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

  Future<void> _pickScheduledDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _scheduledDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _scheduledDate = picked);
    }
  }

  Future<void> _submit(BuildContext context) async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(
        () =>
            _nameError = AppLocalizations.of(context)!.maintenanceNameRequired,
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final notifier = ref.read(
        maintenanceTabControllerProvider(widget.itemId).notifier,
      );

      final existing = widget.existing;
      final costRaw = _costController.text.trim();
      final costValue = costRaw.isEmpty ? 0 : (num.tryParse(costRaw) ?? 0);

      if (existing == null) {
        await notifier.createEntry(
          MaintenanceEntryCreate(
            name: name,
            scheduledDate: _scheduledDate,
            completedDate: _isCompleted ? DateTime.now() : null,
            cost: costValue,
            description: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          ),
        );
      } else {
        await notifier.updateEntry(
          existing.id,
          MaintenanceEntryUpdate(
            name: name,
            scheduledDate: _scheduledDate,
            completedDate: _isCompleted ? DateTime.now() : null,
            cost: costValue,
            description: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          ),
        );
      }

      if (!mounted) return;

      // Check if there was a mutation error
      final state = ref.read(maintenanceTabControllerProvider(widget.itemId));
      if (state.mutationError != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.maintenanceSaveError),
          ),
        );
        return;
      }

      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      printLog('[MaintenanceFormSheet] _submit: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.maintenanceSaveError),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }
}
