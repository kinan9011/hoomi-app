import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';

class LocationBulkMaintenanceSheet extends ConsumerStatefulWidget {
  const LocationBulkMaintenanceSheet({
    super.key,
    required this.count,
    required this.onSubmit,
  });

  final int count;
  final void Function(MaintenanceEntryCreate) onSubmit;

  @override
  ConsumerState<LocationBulkMaintenanceSheet> createState() =>
      _LocationBulkMaintenanceSheetState();
}

class _LocationBulkMaintenanceSheetState
    extends ConsumerState<LocationBulkMaintenanceSheet> {
  final _name = TextEditingController();
  final _cost = TextEditingController(text: '0');
  final _notes = TextEditingController();
  DateTime? _scheduledDate;
  String? _costError;

  /// Accepts both `12.50` and the German/Arabic-style `12,50`.
  num? _parseCost() {
    final raw = _cost.text.trim().replaceAll(',', '.');
    if (raw.isEmpty) return 0;
    final value = num.tryParse(raw);
    return value == null || value < 0 ? null : value;
  }

  void _submit() {
    final cost = _parseCost();
    if (cost == null) {
      setState(
        () => _costError = AppLocalizations.of(context)!.locationsUiCostInvalid,
      );
      return;
    }
    widget.onSubmit(
      MaintenanceEntryCreate(
        name: _name.text.trim(),
        cost: cost,
        description: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        scheduledDate: _scheduledDate,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _name.addListener(_onNameChanged);
  }

  void _onNameChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _name.removeListener(_onNameChanged);
    _name.dispose();
    _cost.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.locationBulkMaintenanceTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _name,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.locationBulkMaintenanceName,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _cost,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) {
                if (_costError != null) setState(() => _costError = null);
              },
              decoration: InputDecoration(
                labelText: l10n.locationBulkMaintenanceCost,
                errorText: _costError,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _notes,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.locationBulkMaintenanceNotes,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.calendar_today_outlined, size: 18),
              label: Text(
                _scheduledDate == null
                    ? l10n.locationBulkMaintenanceScheduled
                    : DateFormat.yMMMd(
                        Localizations.localeOf(context).toLanguageTag(),
                      ).format(_scheduledDate!),
              ),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _scheduledDate ?? DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) setState(() => _scheduledDate = picked);
              },
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              key: const Key('applyButton'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: _name.text.trim().isEmpty ? null : _submit,
              child: Text(
                l10n.locationBulkMaintenanceApply(widget.count),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
