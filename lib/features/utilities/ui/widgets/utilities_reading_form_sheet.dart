import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/meter_reading_ocr.dart';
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
  ReadingType _type = ReadingType.cumulative;
  ReadingSource _source = ReadingSource.manual;
  late DateTime _readingAt;
  late TextEditingController _valueController;
  final _noteController = TextEditingController();
  String? _valueError;
  bool _submitting = false;
  bool _scanning = false;

  @override
  void initState() {
    super.initState();
    _readingAt = DateTime.now();
    _valueController = TextEditingController();
  }

  @override
  void dispose() {
    _valueController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  /// Photographs the meter and pre-fills the value; the user still confirms.
  Future<void> _scan() async {
    final l10n = AppLocalizations.of(context)!;
    final photo = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 2048,
      maxHeight: 2048,
    );
    if (photo == null || !mounted) return;
    setState(() => _scanning = true);
    String? value;
    try {
      value = await readMeterValue(photo.path);
    } catch (_) {
      value = null;
    }
    if (!mounted) return;
    setState(() {
      _scanning = false;
      if (value != null) {
        _valueController.text = value;
        _valueError = null;
      }
    });
    if (value == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesReadingScanNone)));
    }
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
              meterId: widget.meterId,
              value: parsed,
              readingType: _type,
              readingAt: _readingAt,
              source: _source,
              note: _noteController.text.trim(),
            ),
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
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
          Text(
            l10n.utilitiesAddReadingTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),

          Text(
            l10n.utilitiesReadingMode,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.inkSoft,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          _TypeToggle(
            type: _type,
            onChanged: _submitting ? null : (t) => setState(() => _type = t),
            l10n: l10n,
            colors: colors,
          ),
          const SizedBox(height: HoomiSpacing.md),

          TextField(
            controller: _valueController,
            enabled: !_submitting,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.utilitiesReadingValue,
              hintText: l10n.utilitiesReadingValueHint,
              errorText: _valueError,
              suffixIcon: !meterOcrSupported
                  ? null
                  : _scanning
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : IconButton(
                      icon: const Icon(Icons.photo_camera_outlined),
                      tooltip: l10n.utilitiesReadingScan,
                      onPressed: _submitting ? null : _scan,
                    ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),

          _DateTimePickerField(
            label: l10n.utilitiesReadingTimestamp,
            value: _readingAt,
            enabled: !_submitting,
            onPicked: (dt) => setState(() => _readingAt = dt),
          ),
          const SizedBox(height: HoomiSpacing.md),

          DropdownButtonFormField<ReadingSource>(
            initialValue: _source,
            decoration: InputDecoration(labelText: l10n.utilitiesReadingSource),
            items: ReadingSource.values
                .map((s) => DropdownMenuItem(value: s, child: Text(s.name)))
                .toList(),
            onChanged: _submitting
                ? null
                : (v) => setState(() => _source = v ?? _source),
          ),
          const SizedBox(height: HoomiSpacing.md),

          TextField(
            controller: _noteController,
            enabled: !_submitting,
            maxLines: 2,
            minLines: 1,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l10n.utilitiesReadingNotes,
              hintText: l10n.utilitiesReadingNotesHint,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xl),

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

class _TypeToggle extends StatelessWidget {
  const _TypeToggle({
    required this.type,
    required this.onChanged,
    required this.l10n,
    required this.colors,
  });

  final ReadingType type;
  final ValueChanged<ReadingType>? onChanged;
  final AppLocalizations l10n;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<ReadingType>(
      segments: [
        ButtonSegment(
          value: ReadingType.cumulative,
          label: Text(l10n.utilitiesReadingModeCumulative),
        ),
        ButtonSegment(
          value: ReadingType.delta,
          label: Text(l10n.utilitiesReadingModeDelta),
        ),
      ],
      selected: {type},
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
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formatted = DateFormat(
      'd MMM yyyy, HH:mm',
      l10n.localeName,
    ).format(value);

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
