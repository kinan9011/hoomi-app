import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/meter_reading_ocr.dart';
import '../../data/utilities_reading_form_controller.dart';
import '../../models/utilities_models.dart';
import 'meter_detail_data.dart';
import 'utilities_meter_card.dart';

/// Opens "Add a meter reading" (`ReadingSheet`, `hoomi-screens3.jsx:188-201`)
/// in a glass sheet. [meters] (the dashboard's list) lets the user switch
/// meter in the sheet. Resolves true when a reading was saved.
Future<bool?> showUtilitiesReadingSheet(
  BuildContext context, {
  required String meterId,
  List<MeterOut> meters = const [],
}) async {
  final dismissible = ValueNotifier<bool>(true);
  try {
    return await showGlassSheet<bool>(
      context,
      title: AppLocalizations.of(context)!.utilitiesGlassReadingSheetTitle,
      dismissible: dismissible,
      builder: (_) => UtilitiesReadingFormSheet(
        meterId: meterId,
        meters: meters,
        dismissible: dismissible,
        padding: EdgeInsets.zero,
      ),
    );
  } finally {
    dismissible.dispose();
  }
}

// ─── Sheet ────────────────────────────────────────────────────────────────────

/// Reading form body: meter choice, mode, photo (ML Kit, Android/iOS only),
/// value, date & time, source, notes, Save. Pops true on save.
class UtilitiesReadingFormSheet extends ConsumerStatefulWidget {
  const UtilitiesReadingFormSheet({
    super.key,
    required this.meterId,
    this.meters = const [],
    this.dismissible,
    this.padding = const EdgeInsets.all(24),
  });

  final String meterId;

  /// Inset around the form; the glass sheet passes zero (it pads itself).
  final EdgeInsetsGeometry padding;

  /// Meters to choose from; the choice is shown only for two or more.
  final List<MeterOut> meters;

  /// Set to false while saving so the host sheet cannot be dismissed.
  final ValueNotifier<bool>? dismissible;

  @override
  ConsumerState<UtilitiesReadingFormSheet> createState() =>
      _UtilitiesReadingFormSheetState();
}

class _UtilitiesReadingFormSheetState
    extends ConsumerState<UtilitiesReadingFormSheet> {
  late String _meterId = widget.meterId;
  String? _deviceId;
  bool _deviceMissing = false;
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

  void _setSubmitting(bool value) {
    setState(() => _submitting = value);
    widget.dismissible?.value = !value;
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
      showHToast(
        context,
        l10n.utilitiesReadingScanNone,
        icon: Icons.info_outline_rounded,
      );
    } else {
      showHToast(context, l10n.utilitiesGlassFoundInPhoto(value));
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    // Sub-meter is mandatory when the meter total is the sum of sub-meters.
    final sumDevices =
        ref.read(meterRecordProvider(_meterId)).valueOrNull?.sumDevices ??
        false;
    final subMeters =
        (ref.read(meterSubMetersProvider(_meterId)).valueOrNull ??
                const <MeterDeviceOut>[])
            .where((d) => d.active);
    if (sumDevices && subMeters.isNotEmpty && _deviceId == null) {
      setState(() => _deviceMissing = true);
      return;
    }
    final trimmed = _valueController.text.trim();
    final parsed = double.tryParse(trimmed);
    if (trimmed.isEmpty || parsed == null) {
      setState(() => _valueError = l10n.utilitiesReadingValueRequired);
      return;
    }
    setState(() => _valueError = null);
    _setSubmitting(true);
    try {
      await ref
          .read(readingFormControllerProvider.notifier)
          .submit(
            _meterId,
            MeterReadingCreate(
              meterId: _meterId,
              deviceId: _deviceId,
              value: parsed,
              readingType: _type,
              readingAt: _readingAt,
              source: _source,
              note: _noteController.text.trim(),
            ),
          );
      if (!mounted) return;
      widget.dismissible?.value = true;
      final navigator = Navigator.of(context);
      showHToast(context, l10n.utilitiesGlassReadingSaved);
      navigator.pop(true);
    } catch (_) {
      if (!mounted) return;
      _setSubmitting(false);
      showHToast(
        context,
        l10n.utilitiesReadingSaveError,
        icon: Icons.error_outline_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final meters = widget.meters;
    final sumDevices =
        ref.watch(meterRecordProvider(_meterId)).valueOrNull?.sumDevices ??
        false;
    final subMeters =
        (ref.watch(meterSubMetersProvider(_meterId)).valueOrNull ??
                const <MeterDeviceOut>[])
            .where((d) => d.active)
            .toList(growable: false);

    // Scrolls itself for hosts that are not a glass sheet (quick add); inside
    // the glass sheet's own scroll view it simply sizes to its content.
    return SingleChildScrollView(
      padding: widget.padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (meters.length > 1) ...[
            if (meters.length <= 4)
              HSeg<String>(
                value: _meterId,
                onChanged: (id) {
                  if (_submitting) return;
                  setState(() {
                    _meterId = id;
                    _deviceId = null;
                    _deviceMissing = false;
                  });
                },
                options: [
                  for (final m in meters)
                    HSegOption(
                      value: m.id,
                      label: m.name,
                      icon: meterTypeIcon(m.type),
                    ),
                ],
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final m in meters)
                    HChip(
                      label: m.name,
                      icon: meterTypeIcon(m.type),
                      selected: m.id == _meterId,
                      onTap: _submitting
                          ? null
                          : () => setState(() {
                              _meterId = m.id;
                              _deviceId = null;
                              _deviceMissing = false;
                            }),
                    ),
                ],
              ),
            const SizedBox(height: 16),
          ],
          if (subMeters.isNotEmpty) ...[
            _Label(l10n.utilitiesReadingSubMeter, top: 0),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (!sumDevices)
                  HChip(
                    label: l10n.utilitiesReadingWholeMeter,
                    selected: _deviceId == null,
                    onTap: _submitting
                        ? null
                        : () => setState(() => _deviceId = null),
                  ),
                for (final d in subMeters)
                  HChip(
                    label: d.name,
                    selected: d.id == _deviceId,
                    onTap: _submitting
                        ? null
                        : () => setState(() {
                            _deviceId = d.id;
                            _deviceMissing = false;
                          }),
                  ),
              ],
            ),
            if (_deviceMissing)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(6, 8, 6, 0),
                child: Text(
                  l10n.utilitiesReadingSubMeterRequired,
                  style: hText(
                    context,
                    13.5,
                    weight: FontWeight.w600,
                    color: g.danger.fg,
                  ),
                ),
              ),
            const SizedBox(height: 16),
          ],
          _Label(l10n.utilitiesReadingMode, top: 0),
          HSeg<ReadingType>(
            value: _type,
            onChanged: (t) {
              if (!_submitting) setState(() => _type = t);
            },
            options: [
              HSegOption(
                value: ReadingType.cumulative,
                label: l10n.utilitiesReadingModeCumulative,
              ),
              HSegOption(
                value: ReadingType.delta,
                label: l10n.utilitiesReadingModeDelta,
              ),
            ],
          ),
          if (meterOcrSupported) ...[
            const SizedBox(height: 16),
            HButton.glass(
              full: true,
              icon: Icons.photo_camera_outlined,
              label: l10n.utilitiesGlassTakePhoto,
              tooltip: l10n.utilitiesReadingScan,
              loading: _scanning,
              onPressed: _submitting ? null : _scan,
            ),
          ],
          _Label(l10n.utilitiesGlassOrType),
          Semantics(
            label: l10n.utilitiesReadingValue,
            textField: true,
            child: HField(
              controller: _valueController,
              hint: l10n.utilitiesReadingValueHint,
              icon: Icons.speed_rounded,
              autofocus: !meterOcrSupported,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
          ),
          if (_valueError != null)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(6, 8, 6, 0),
              child: Semantics(
                liveRegion: true,
                child: Row(
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 18,
                      color: g.danger.fg,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        _valueError!,
                        style: hText(
                          context,
                          13.5,
                          weight: FontWeight.w600,
                          color: g.danger.fg,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          _Label(l10n.utilitiesReadingTimestamp),
          _DateTimePickerField(
            label: l10n.utilitiesReadingTimestamp,
            value: _readingAt,
            enabled: !_submitting,
            onPicked: (dt) => setState(() => _readingAt = dt),
          ),
          _Label(l10n.utilitiesReadingSource),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in ReadingSource.values)
                HChip(
                  label: utilitiesReadingSourceLabel(l10n, s),
                  selected: s == _source,
                  onTap: _submitting ? null : () => setState(() => _source = s),
                ),
            ],
          ),
          _Label(l10n.utilitiesReadingNotes),
          TextField(
            controller: _noteController,
            enabled: !_submitting,
            maxLines: 2,
            minLines: 1,
            textCapitalization: TextCapitalization.sentences,
            style: hText(context, 16),
            decoration: InputDecoration(
              hintText: l10n.utilitiesReadingNotesHint,
              filled: true,
              fillColor: g.field,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide: BorderSide(color: g.hair),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide: BorderSide(color: g.hair),
              ),
            ),
          ),
          const SizedBox(height: 18),
          HButton(
            full: true,
            icon: Icons.check_rounded,
            label: l10n.utilitiesReadingSave,
            loading: _submitting,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

// ─── Private Widgets ──────────────────────────────────────────────────────────

/// Question-style field label (design `margin: 16px 4px 8px`, 14/700).
class _Label extends StatelessWidget {
  const _Label(this.text, {this.top = 16});

  final String text;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(4, top, 4, 8),
      child: Text(
        text,
        style: hText(
          context,
          14,
          weight: FontWeight.w700,
          color: context.glass.inkSoft,
        ),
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
    final g = context.glass;
    final formatted = DateFormat(
      'd MMM yyyy, HH:mm',
      l10n.localeName,
    ).format(value);
    final pill = BorderRadius.circular(999);

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: Pressable(
        onTap: enabled ? () => _pick(context) : null,
        borderRadius: pill,
        child: Container(
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: g.field,
            borderRadius: pill,
            border: Border.all(color: g.hair),
          ),
          child: Row(
            children: [
              Icon(Icons.event_rounded, size: 22, color: g.inkMuted),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  formatted,
                  style: hText(
                    context,
                    16,
                    color: enabled ? g.ink : g.inkMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
