import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/backup_controller.dart';
import '../../models/admin_models.dart';
import '../admin_backup_screen.dart' show backupErrorText;

const _frequencies = ['daily', 'weekly', 'monthly'];

/// Localized weekday name for the backend's 0 (Sunday) … 6 (Saturday).
String _weekdayName(String locale, int day) {
  // 2023-01-01 was a Sunday.
  return DateFormat.EEEE(locale).format(DateTime.utc(2023, 1, 1 + day));
}

String _frequencyLabel(AppLocalizations l10n, String frequency) =>
    switch (frequency) {
      'weekly' => l10n.adminBackupFrequencyWeekly,
      'monthly' => l10n.adminBackupFrequencyMonthly,
      _ => l10n.adminBackupFrequencyDaily,
    };

/// One-line description such as "Weekly · Monday · 02:00 UTC".
String scheduleSummary(BuildContext context, BackupSchedule s) {
  final l10n = AppLocalizations.of(context)!;
  final parts = <String>[_frequencyLabel(l10n, s.frequency)];
  if (s.frequency == 'weekly' && s.dayOfWeek != null) {
    parts.add(_weekdayName(l10n.localeName, s.dayOfWeek!));
  } else if (s.frequency == 'monthly' && s.dayOfMonth != null) {
    parts.add(l10n.adminBackupDayOfMonthValue(s.dayOfMonth!));
  }
  parts.add(l10n.adminBackupTimeUtc(s.timeOfDay));
  return parts.join(' · ');
}

/// Opens the schedule editor. Resolves true after a successful save.
Future<bool?> showScheduleDialog(
  BuildContext context, {
  BackupSchedule? existing,
}) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => ScheduleDialog(existing: existing),
  );
}

class ScheduleDialog extends ConsumerStatefulWidget {
  const ScheduleDialog({super.key, this.existing});

  final BackupSchedule? existing;

  @override
  ConsumerState<ScheduleDialog> createState() => _ScheduleDialogState();
}

class _ScheduleDialogState extends ConsumerState<ScheduleDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _retentionCtrl;
  late String _frequency;
  late TimeOfDay _time;
  late int _dayOfWeek;
  late int _dayOfMonth;
  late bool _enabled;
  late bool _includeAttachments;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _retentionCtrl = TextEditingController(text: '${e?.retentionCount ?? 5}');
    _frequency = _frequencies.contains(e?.frequency) ? e!.frequency : 'daily';
    _time = _parseTime(e?.timeOfDay) ?? const TimeOfDay(hour: 2, minute: 0);
    _dayOfWeek = e?.dayOfWeek ?? 0;
    _dayOfMonth = e?.dayOfMonth ?? 1;
    _enabled = e?.enabled ?? true;
    _includeAttachments = e?.includeAttachments ?? true;
    Future.microtask(() {
      if (mounted) ref.read(backupControllerProvider.notifier).clearError();
    });
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _retentionCtrl.dispose();
    super.dispose();
  }

  static TimeOfDay? _parseTime(String? value) {
    final match = RegExp(r'^(\d{2}):(\d{2})$').firstMatch(value ?? '');
    if (match == null) return null;
    final h = int.parse(match.group(1)!);
    final m = int.parse(match.group(2)!);
    if (h > 23 || m > 59) return null;
    return TimeOfDay(hour: h, minute: m);
  }

  String get _timeText =>
      '${_time.hour.toString().padLeft(2, '0')}:'
      '${_time.minute.toString().padLeft(2, '0')}';

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (picked != null && mounted) setState(() => _time = picked);
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final notifier = ref.read(backupControllerProvider.notifier);
    final existing = widget.existing;
    final input =
        (existing == null
                ? const BackupScheduleInput(name: '')
                : scheduleInputFrom(existing))
            .copyWith(
              name: _nameCtrl.text.trim(),
              enabled: _enabled,
              frequency: _frequency,
              timeOfDay: _timeText,
              dayOfWeek: _frequency == 'weekly' ? _dayOfWeek : null,
              dayOfMonth: _frequency == 'monthly' ? _dayOfMonth : null,
              includeAttachments: _includeAttachments,
              retentionCount: int.parse(_retentionCtrl.text.trim()),
            );
    final ok = existing == null
        ? await notifier.createSchedule(input)
        : await notifier.updateSchedule(existing.id, input);
    if (ok && mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final state = ref.watch(backupControllerProvider);
    final submitting = state.isSubmitting;
    final isEdit = widget.existing != null;
    const gap = SizedBox(height: HoomiSpacing.md);

    return AlertDialog(
      title: Text(
        isEdit ? l10n.adminBackupEditSchedule : l10n.adminBackupAddSchedule,
      ),
      scrollable: true,
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameCtrl,
                enabled: !submitting,
                decoration: InputDecoration(
                  labelText: l10n.adminBackupScheduleLabel,
                ),
                inputFormatters: [LengthLimitingTextInputFormatter(100)],
                textInputAction: TextInputAction.next,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.requiredFieldError
                    : null,
              ),
              gap,
              DropdownButtonFormField<String>(
                initialValue: _frequency,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.adminBackupFrequency,
                ),
                items: [
                  for (final f in _frequencies)
                    DropdownMenuItem(
                      value: f,
                      child: Text(_frequencyLabel(l10n, f)),
                    ),
                ],
                onChanged: submitting
                    ? null
                    : (v) => setState(() => _frequency = v ?? _frequency),
              ),
              if (_frequency == 'weekly') ...[
                gap,
                DropdownButtonFormField<int>(
                  initialValue: _dayOfWeek,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.adminBackupDayOfWeek,
                  ),
                  items: [
                    for (var d = 0; d < 7; d++)
                      DropdownMenuItem(
                        value: d,
                        child: Text(_weekdayName(l10n.localeName, d)),
                      ),
                  ],
                  onChanged: submitting
                      ? null
                      : (v) => setState(() => _dayOfWeek = v ?? _dayOfWeek),
                ),
              ],
              if (_frequency == 'monthly') ...[
                gap,
                DropdownButtonFormField<int>(
                  initialValue: _dayOfMonth,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.adminBackupDayOfMonth,
                    helperText: l10n.adminBackupDayOfMonthHelper,
                    helperMaxLines: 2,
                  ),
                  items: [
                    // The backend caps day_of_month at 28.
                    for (var d = 1; d <= 28; d++)
                      DropdownMenuItem(value: d, child: Text('$d')),
                  ],
                  onChanged: submitting
                      ? null
                      : (v) => setState(() => _dayOfMonth = v ?? _dayOfMonth),
                ),
              ],
              gap,
              InkWell(
                onTap: submitting ? null : _pickTime,
                borderRadius: BorderRadius.circular(8),
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.adminBackupTimeOfDay,
                    suffixIcon: const Icon(Icons.schedule_outlined),
                    enabled: !submitting,
                  ),
                  child: Text(_timeText, textDirection: TextDirection.ltr),
                ),
              ),
              gap,
              TextFormField(
                controller: _retentionCtrl,
                enabled: !submitting,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                decoration: InputDecoration(
                  labelText: l10n.adminBackupRetention,
                  helperText: l10n.adminBackupRetentionHelper,
                ),
                validator: (v) {
                  final n = int.tryParse(v?.trim() ?? '');
                  return n == null || n < 1 || n > 100
                      ? l10n.adminBackupRetentionHelper
                      : null;
                },
              ),
              const SizedBox(height: HoomiSpacing.sm),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.adminBackupIncludeAttachments),
                value: _includeAttachments,
                onChanged: submitting
                    ? null
                    : (v) => setState(() => _includeAttachments = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.adminBackupScheduleEnabled),
                value: _enabled,
                onChanged: submitting
                    ? null
                    : (v) => setState(() => _enabled = v),
              ),
              if (state.sectionError != null) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    backupErrorText(l10n, state.sectionError),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: submitting ? null : () => Navigator.pop(context, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: submitting ? null : _save,
          child: submitting
              ? Semantics(
                  label: l10n.adminSave,
                  child: const SizedBox.square(
                    dimension: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : Text(l10n.adminSave),
        ),
      ],
    );
  }
}
