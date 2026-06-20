import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_reading_form_controller.dart';
import '../../models/utilities_models.dart';

// ─── Sheet ────────────────────────────────────────────────────────────────────

class UtilitiesReadingFormSheet extends ConsumerStatefulWidget {
  const UtilitiesReadingFormSheet({super.key, required this.meterId});

  final String meterId;

  @override
  ConsumerState<UtilitiesReadingFormSheet> createState() =>
      _UtilitiesReadingFormSheetState();
}

class _UtilitiesReadingFormSheetState
    extends ConsumerState<UtilitiesReadingFormSheet> {
  ReadingMode _mode = ReadingMode.cumulative;
  late DateTime _recordedAt;
  late TextEditingController _valueController;
  late TextEditingController _notesController;
  String? _valueError;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _recordedAt = DateTime.now();
    _valueController = TextEditingController();
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _valueController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final trimmed = _valueController.text.trim();
    final parsed = double.tryParse(trimmed);
    if (trimmed.isEmpty || parsed == null) {
      setState(() => _valueError = l10n.utilitiesReadingValueRequired);
      return;
    }
    setState(() {
      _valueError = null;
      _submitting = true;
    });
    try {
      await ref
          .read(readingFormControllerProvider.notifier)
          .submit(
            widget.meterId,
            MeterReadingCreate(
              value: parsed,
              mode: _mode,
              recordedAt: _recordedAt,
              notes: _notesController.text.trim(),
            ),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesReadingSaveError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title
          Text(
            l10n.utilitiesAddReadingTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),

          // Mode toggle
          Text(
            l10n.utilitiesReadingMode,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.inkSoft,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          _ModeToggle(
            mode: _mode,
            onChanged: _submitting ? null : (m) => setState(() => _mode = m),
            l10n: l10n,
            colors: colors,
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Value field
          TextField(
            controller: _valueController,
            enabled: !_submitting,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.utilitiesReadingValue,
              hintText: l10n.utilitiesReadingValueHint,
              errorText: _valueError,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Date/time picker
          _DateTimePickerField(
            label: l10n.utilitiesReadingTimestamp,
            value: _recordedAt,
            enabled: !_submitting,
            onPicked: (dt) => setState(() => _recordedAt = dt),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Notes field
          TextField(
            controller: _notesController,
            enabled: !_submitting,
            maxLines: 2,
            decoration: InputDecoration(
              labelText: l10n.utilitiesReadingNotes,
              hintText: l10n.utilitiesReadingNotesHint,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xl),

          // Submit button
          SizedBox(
            width: double.infinity,
            child: FilledButton(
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
                  : Text(l10n.utilitiesReadingSave),
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
      ),
    );
  }
}

// ─── Private Widgets ──────────────────────────────────────────────────────────

class _ModeToggle extends StatelessWidget {
  const _ModeToggle({
    required this.mode,
    required this.onChanged,
    required this.l10n,
    required this.colors,
  });

  final ReadingMode mode;
  final ValueChanged<ReadingMode>? onChanged;
  final AppLocalizations l10n;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<ReadingMode>(
      segments: [
        ButtonSegment(
          value: ReadingMode.cumulative,
          label: Text(l10n.utilitiesReadingModeCumulative),
        ),
        ButtonSegment(
          value: ReadingMode.delta,
          label: Text(l10n.utilitiesReadingModeDelta),
        ),
      ],
      selected: {mode},
      onSelectionChanged: onChanged == null ? null : (s) => onChanged!(s.first),
      style: SegmentedButton.styleFrom(
        selectedBackgroundColor: colors.accentSoft,
        selectedForegroundColor: colors.accent,
      ),
    );
  }
}

class _DateTimePickerField extends StatelessWidget {
  const _DateTimePickerField({
    required this.label,
    required this.value,
    required this.enabled,
    required this.onPicked,
  });

  final String label;
  final DateTime value;
  final bool enabled;
  final ValueChanged<DateTime> onPicked;

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: value,
      firstDate: DateTime(2000),
      lastDate: now.add(const Duration(days: 1)),
    );
    if (date == null) return;
    if (!context.mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(value),
    );
    if (time == null) return;
    if (!context.mounted) return;

    onPicked(DateTime(date.year, date.month, date.day, time.hour, time.minute));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formatted = DateFormat('d MMM yyyy, HH:mm').format(value);

    return InkWell(
      onTap: enabled ? () => _pick(context) : null,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: Icon(
            Icons.calendar_today_outlined,
            size: 18,
            color: enabled ? colors.inkSoft : colors.inkMuted,
          ),
        ),
        child: Text(
          formatted,
          style: TextStyle(
            fontSize: 16,
            color: enabled ? colors.ink : colors.inkMuted,
          ),
        ),
      ),
    );
  }
}
