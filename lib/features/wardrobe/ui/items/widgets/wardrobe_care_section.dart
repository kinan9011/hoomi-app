// Care / wash / damage-notes section (Phase 4, task 1). Wash events and
// damage notes are append-only — this widget only ever offers "log a new
// entry" actions, never edit/delete on a past row (care.md: wash events are
// DB-trigger-enforced append-only; damage notes have no mutate/delete
// route at all).
//
// Care enum fields use skip-update semantics server-side: leaving a field
// at "no change" sends an effectively-empty value, which the backend
// interprets as "leave unchanged", never "clear" — there is no way to
// clear an already-set enum back to unset via this API (accepted gap, see
// care.md), so this form deliberately does not offer a clear action.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../models/wardrobe_lifecycle_models.dart';
import '../wardrobe_item_format.dart';

const List<String> kWardrobeWashTemps = [
  'wash_cold',
  'wash_30',
  'wash_40',
  'wash_60',
  'wash_95',
];
const List<String> kWardrobeWashProcesses = [
  'wash_gentle',
  'wash_normal',
  'wash_hand',
];
const List<String> kWardrobeBleach = [
  'bleach_none',
  'bleach_any',
  'bleach_only',
];
const List<String> kWardrobeDry = ['dry_tumble', 'dry_natural', 'dry_both'];
const List<String> kWardrobeIron = [
  'iron_none',
  'iron_low',
  'iron_medium',
  'iron_high',
];
const List<String> kWardrobeProfessionalCare = ['prof_clean', 'prof_none'];

class WardrobeCareSection extends StatelessWidget {
  const WardrobeCareSection({
    super.key,
    required this.care,
    required this.hasCareRow,
    required this.washEvents,
    required this.damageNotes,
    required this.canManage,
    required this.onEditCare,
    required this.onLogWash,
    required this.onLogDamage,
  });

  final WardrobeCare? care;
  final bool hasCareRow;
  final List<WardrobeWashEvent> washEvents;
  final List<WardrobeDamageNote> damageNotes;
  final bool canManage;
  final Future<bool> Function(WardrobeCareUpdateRequest request) onEditCare;
  final Future<bool> Function(WardrobeWashEventCreateRequest request) onLogWash;
  final Future<bool> Function(WardrobeDamageNoteCreateRequest request)
  onLogDamage;

  Future<void> _openEditCare(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeCareUpdateRequest>(
      context: context,
      builder: (_) => _EditCareDialog(l10n: l10n, care: care),
    );
    if (request == null || !context.mounted) return;
    final ok = await onEditCare(request);
    if (!context.mounted) return;
    _snack(
      context,
      ok ? l10n.wardrobeCareSaveSuccess : l10n.wardrobeCareSaveError,
    );
  }

  Future<void> _openLogWash(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeWashEventCreateRequest>(
      context: context,
      builder: (_) => _LogWashDialog(l10n: l10n),
    );
    if (request == null || !context.mounted) return;
    final ok = await onLogWash(request);
    if (!context.mounted) return;
    _snack(
      context,
      ok ? l10n.wardrobeWashLogSuccess : l10n.wardrobeWashLogError,
    );
  }

  Future<void> _openLogDamage(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeDamageNoteCreateRequest>(
      context: context,
      builder: (_) => _LogDamageDialog(l10n: l10n),
    );
    if (request == null || !context.mounted) return;
    final ok = await onLogDamage(request);
    if (!context.mounted) return;
    _snack(
      context,
      ok ? l10n.wardrobeDamageLogSuccess : l10n.wardrobeDamageLogError,
    );
  }

  static void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat.yMMMd(locale).add_Hm();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ─── Care instructions ────────────────────────────────────────────
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                l10n.wardrobeCareInstructionsHeading,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (canManage)
              TextButton(
                onPressed: () => _openEditCare(context),
                child: Text(
                  hasCareRow
                      ? l10n.wardrobeCareEditAction
                      : l10n.wardrobeCareSetUpAction,
                ),
              ),
          ],
        ),
        if (!hasCareRow)
          Text(
            l10n.wardrobeCareNotSetUp,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          )
        else
          _CareFields(care: care!),
        const SizedBox(height: HoomiSpacing.md),
        const Divider(),
        const SizedBox(height: HoomiSpacing.sm),
        // ─── Wash history ──────────────────────────────────────────────────
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.wardrobeWashHistoryHeading,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (canManage)
              TextButton(
                onPressed: hasCareRow ? () => _openLogWash(context) : null,
                child: Text(l10n.wardrobeWashLogAction),
              ),
          ],
        ),
        if (!hasCareRow && canManage)
          Text(
            l10n.wardrobeWashRequiresCareNotice,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
          )
        else if (washEvents.isEmpty)
          Text(
            l10n.wardrobeWashHistoryEmpty,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          )
        else
          for (final event in washEvents)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.local_laundry_service_outlined,
                    size: 16,
                    color: colors.inkSoft,
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dateFormat.format(event.washedAt.toLocal()),
                          style: theme.textTheme.bodyMedium,
                        ),
                        if (event.notes != null && event.notes!.isNotEmpty)
                          Text(
                            event.notes!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.inkSoft,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        const SizedBox(height: HoomiSpacing.md),
        const Divider(),
        const SizedBox(height: HoomiSpacing.sm),
        // ─── Damage notes ──────────────────────────────────────────────────
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.wardrobeDamageNotesHeading,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (canManage)
              TextButton(
                onPressed: () => _openLogDamage(context),
                child: Text(l10n.wardrobeDamageLogAction),
              ),
          ],
        ),
        if (damageNotes.isEmpty)
          Text(
            l10n.wardrobeDamageNotesEmpty,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          )
        else
          for (final note in damageNotes)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.warning_amber_outlined,
                    size: 16,
                    color: colors.warning,
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(note.note, style: theme.textTheme.bodyMedium),
                        Text(
                          dateFormat.format(note.notedAt.toLocal()),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

class _CareFields extends StatelessWidget {
  const _CareFields({required this.care});

  final WardrobeCare care;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final dateFormat = DateFormat.yMMMd(locale);

    final rows = <(String, String)>[
      if (care.washTemp != null)
        (
          l10n.wardrobeCareWashTempLabel,
          formatWardrobeEnumValue(care.washTemp!),
        ),
      if (care.washProcess != null)
        (
          l10n.wardrobeCareWashProcessLabel,
          formatWardrobeEnumValue(care.washProcess!),
        ),
      if (care.bleach != null)
        (l10n.wardrobeCareBleachLabel, formatWardrobeEnumValue(care.bleach!)),
      if (care.dry != null)
        (l10n.wardrobeCareDryLabel, formatWardrobeEnumValue(care.dry!)),
      if (care.iron != null)
        (l10n.wardrobeCareIronLabel, formatWardrobeEnumValue(care.iron!)),
      if (care.professionalCare != null)
        (
          l10n.wardrobeCareProfessionalCareLabel,
          formatWardrobeEnumValue(care.professionalCare!),
        ),
      if (care.intervalDays != null)
        (
          l10n.wardrobeCareIntervalDaysLabel,
          l10n.wardrobeCareIntervalDaysValue(care.intervalDays!),
        ),
      if (care.lastWashedAt != null)
        (
          l10n.wardrobeCareLastWashedAtLabel,
          dateFormat.format(care.lastWashedAt!.toLocal()),
        ),
      (l10n.wardrobeCareTimesWashedLabel, '${care.timesWashed}'),
      if (care.nextReminderAt != null)
        (
          l10n.wardrobeCareNextReminderAtLabel,
          dateFormat.format(care.nextReminderAt!.toLocal()),
        ),
    ];

    if (rows.isEmpty) {
      return Text(
        l10n.wardrobeCareNoDetails,
        style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 160,
                  child: Text(
                    row.$1,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(row.$2, style: theme.textTheme.bodyMedium),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _EditCareDialog extends StatefulWidget {
  const _EditCareDialog({required this.l10n, required this.care});

  final AppLocalizations l10n;
  final WardrobeCare? care;

  @override
  State<_EditCareDialog> createState() => _EditCareDialogState();
}

class _EditCareDialogState extends State<_EditCareDialog> {
  String? _washTemp;
  String? _washProcess;
  String? _bleach;
  String? _dry;
  String? _iron;
  String? _professionalCare;
  final _intervalController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final care = widget.care;
    _washTemp = care?.washTemp;
    _washProcess = care?.washProcess;
    _bleach = care?.bleach;
    _dry = care?.dry;
    _iron = care?.iron;
    _professionalCare = care?.professionalCare;
    if (care?.intervalDays != null) {
      _intervalController.text = '${care!.intervalDays}';
    }
  }

  @override
  void dispose() {
    _intervalController.dispose();
    super.dispose();
  }

  Widget _dropdown({
    required String label,
    required String? value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String?>(
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      items: [
        DropdownMenuItem<String?>(
          value: null,
          child: Text(widget.l10n.wardrobeCareNoChange),
        ),
        for (final option in options)
          DropdownMenuItem<String?>(
            value: option,
            child: Text(formatWardrobeEnumValue(option)),
          ),
      ],
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return AlertDialog(
      title: Text(
        widget.care == null
            ? l10n.wardrobeCareSetUpAction
            : l10n.wardrobeCareEditAction,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _dropdown(
              label: l10n.wardrobeCareWashTempLabel,
              value: _washTemp,
              options: kWardrobeWashTemps,
              onChanged: (v) => setState(() => _washTemp = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _dropdown(
              label: l10n.wardrobeCareWashProcessLabel,
              value: _washProcess,
              options: kWardrobeWashProcesses,
              onChanged: (v) => setState(() => _washProcess = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _dropdown(
              label: l10n.wardrobeCareBleachLabel,
              value: _bleach,
              options: kWardrobeBleach,
              onChanged: (v) => setState(() => _bleach = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _dropdown(
              label: l10n.wardrobeCareDryLabel,
              value: _dry,
              options: kWardrobeDry,
              onChanged: (v) => setState(() => _dry = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _dropdown(
              label: l10n.wardrobeCareIronLabel,
              value: _iron,
              options: kWardrobeIron,
              onChanged: (v) => setState(() => _iron = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _dropdown(
              label: l10n.wardrobeCareProfessionalCareLabel,
              value: _professionalCare,
              options: kWardrobeProfessionalCare,
              onChanged: (v) => setState(() => _professionalCare = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _intervalController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: l10n.wardrobeCareIntervalDaysLabel,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(
            WardrobeCareUpdateRequest(
              washTemp: _washTemp,
              washProcess: _washProcess,
              bleach: _bleach,
              dry: _dry,
              iron: _iron,
              professionalCare: _professionalCare,
              intervalDays: int.tryParse(_intervalController.text.trim()),
            ),
          ),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

class _LogWashDialog extends StatefulWidget {
  const _LogWashDialog({required this.l10n});

  final AppLocalizations l10n;

  @override
  State<_LogWashDialog> createState() => _LogWashDialogState();
}

class _LogWashDialogState extends State<_LogWashDialog> {
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return AlertDialog(
      title: Text(l10n.wardrobeWashLogAction),
      content: TextField(
        controller: _notesController,
        minLines: 1,
        maxLines: 3,
        decoration: InputDecoration(labelText: l10n.wardrobeWashNotesLabel),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(
            WardrobeWashEventCreateRequest(
              notes: _notesController.text.trim().isEmpty
                  ? null
                  : _notesController.text.trim(),
            ),
          ),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

class _LogDamageDialog extends StatefulWidget {
  const _LogDamageDialog({required this.l10n});

  final AppLocalizations l10n;

  @override
  State<_LogDamageDialog> createState() => _LogDamageDialogState();
}

class _LogDamageDialogState extends State<_LogDamageDialog> {
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return AlertDialog(
      title: Text(l10n.wardrobeDamageLogAction),
      content: TextField(
        controller: _noteController,
        minLines: 2,
        maxLines: 4,
        autofocus: true,
        decoration: InputDecoration(labelText: l10n.wardrobeDamageNoteLabel),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _noteController,
          builder: (context, value, _) => FilledButton(
            onPressed: value.text.trim().isEmpty
                ? null
                : () => Navigator.of(context).pop(
                    WardrobeDamageNoteCreateRequest(note: value.text.trim()),
                  ),
            child: Text(l10n.save),
          ),
        ),
      ],
    );
  }
}
