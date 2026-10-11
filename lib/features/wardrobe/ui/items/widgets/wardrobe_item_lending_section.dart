// Lending (out) section for a single item (Phase 4, task 1/3). There is no
// per-item "am I lent out" endpoint — the controller derives
// [activeLending] by filtering the group-wide active-lendings list (see
// wardrobe_lifecycle_controller.dart). `host_record_id` is an opaque,
// server-issued round-trip token (a hardcoded stub server-side at this
// snapshot, see lending.md) — this widget never asks the user for it or
// implies any real host-system verification behind it.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../models/wardrobe_lifecycle_models.dart';
import '../wardrobe_item_format.dart';

const List<String> _kConditions = ['new', 'excellent', 'good', 'fair', 'poor'];

class WardrobeItemLendingSection extends StatelessWidget {
  const WardrobeItemLendingSection({
    super.key,
    required this.activeLending,
    required this.canManage,
    required this.onLendOut,
    required this.onReturn,
  });

  final WardrobeLendingDetail? activeLending;
  final bool canManage;
  final Future<bool> Function(WardrobeLendOutRequest request) onLendOut;
  final Future<bool> Function({String? conditionAfter, String? notes}) onReturn;

  Future<void> _openLendOut(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeLendOutRequest>(
      context: context,
      builder: (_) => _LendOutDialog(l10n: l10n),
    );
    if (request == null || !context.mounted) return;
    final ok = await onLendOut(request);
    if (!context.mounted) return;
    _snack(
      context,
      ok ? l10n.wardrobeLendOutSuccess : l10n.wardrobeLendOutError,
    );
  }

  Future<void> _openReturn(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showDialog<(String?, String?)>(
      context: context,
      builder: (_) => _ReturnDialog(l10n: l10n),
    );
    if (result == null || !context.mounted) return;
    final ok = await onReturn(conditionAfter: result.$1, notes: result.$2);
    if (!context.mounted) return;
    _snack(
      context,
      ok ? l10n.wardrobeLendReturnSuccess : l10n.wardrobeLendReturnError,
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
    final dateFormat = DateFormat.yMMMd(locale);
    final lending = activeLending;

    if (lending == null) {
      return Row(
        children: [
          Expanded(
            child: Text(
              l10n.wardrobeLendingNotLentOut,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.inkSoft,
              ),
            ),
          ),
          if (canManage)
            OutlinedButton(
              onPressed: () => _openLendOut(context),
              child: Text(l10n.wardrobeLendOutAction),
            ),
        ],
      );
    }

    final now = DateTime.now();
    final overdue =
        lending.nextReminderAt != null && lending.nextReminderAt!.isBefore(now);

    final rows = <(String, String)>[
      if (lending.nextReminderAt != null)
        (
          l10n.wardrobeLendingDueBackLabel,
          dateFormat.format(lending.nextReminderAt!.toLocal()),
        ),
      if (lending.conditionBefore != null)
        (
          l10n.wardrobeLendingConditionBeforeLabel,
          formatWardrobeEnumValue(lending.conditionBefore!),
        ),
      if (lending.conditionNotes != null && lending.conditionNotes!.isNotEmpty)
        (l10n.wardrobeLendingNotesLabel, lending.conditionNotes!),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Chip(
              avatar: Icon(
                overdue
                    ? Icons.warning_amber_outlined
                    : Icons.swap_horiz_outlined,
                size: 18,
                color: overdue ? colors.danger : colors.accent,
              ),
              label: Text(
                overdue
                    ? l10n.wardrobeLendingOverdueBadge
                    : l10n.wardrobeLendingLentOutBadge,
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.xs),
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
        if (canManage) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton.tonal(
              onPressed: () => _openReturn(context),
              child: Text(l10n.wardrobeLendReturnAction),
            ),
          ),
        ],
      ],
    );
  }
}

class _LendOutDialog extends StatefulWidget {
  const _LendOutDialog({required this.l10n});

  final AppLocalizations l10n;

  @override
  State<_LendOutDialog> createState() => _LendOutDialogState();
}

class _LendOutDialogState extends State<_LendOutDialog> {
  final _contactController = TextEditingController();
  final _notesController = TextEditingController();
  String? _condition;
  DateTime? _dueBack;

  @override
  void dispose() {
    _contactController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDueBack() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
    );
    if (picked != null) setState(() => _dueBack = picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    final locale = Localizations.localeOf(context).toString();
    return AlertDialog(
      title: Text(l10n.wardrobeLendOutAction),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _contactController,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLendingContactLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.wardrobeLendingDueBackLabel),
              subtitle: Text(
                _dueBack == null
                    ? l10n.wardrobeLendingDueBackRequired
                    : DateFormat.yMMMd(locale).format(_dueBack!),
              ),
              trailing: const Icon(Icons.calendar_month_outlined),
              onTap: _pickDueBack,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String?>(
              initialValue: _condition,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLendingConditionBeforeLabel,
              ),
              items: [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text(l10n.wardrobeCareNoChange),
                ),
                for (final condition in _kConditions)
                  DropdownMenuItem<String?>(
                    value: condition,
                    child: Text(formatWardrobeEnumValue(condition)),
                  ),
              ],
              onChanged: (value) => setState(() => _condition = value),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _notesController,
              minLines: 1,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLendingNotesLabel,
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
          onPressed: _dueBack == null
              ? null
              : () => Navigator.of(context).pop(
                  WardrobeLendOutRequest(
                    contact: _contactController.text.trim().isEmpty
                        ? null
                        : _contactController.text.trim(),
                    dueBack: _dueBack!,
                    conditionBefore: _condition,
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

class _ReturnDialog extends StatefulWidget {
  const _ReturnDialog({required this.l10n});

  final AppLocalizations l10n;

  @override
  State<_ReturnDialog> createState() => _ReturnDialogState();
}

class _ReturnDialogState extends State<_ReturnDialog> {
  final _notesController = TextEditingController();
  String? _condition;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return AlertDialog(
      title: Text(l10n.wardrobeLendReturnAction),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String?>(
            initialValue: _condition,
            decoration: InputDecoration(
              labelText: l10n.wardrobeLendingConditionAfterLabel,
            ),
            items: [
              DropdownMenuItem<String?>(
                value: null,
                child: Text(l10n.wardrobeCareNoChange),
              ),
              for (final condition in _kConditions)
                DropdownMenuItem<String?>(
                  value: condition,
                  child: Text(formatWardrobeEnumValue(condition)),
                ),
            ],
            onChanged: (value) => setState(() => _condition = value),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _notesController,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: l10n.wardrobeLendingNotesLabel,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop((
            _condition,
            _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          )),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
