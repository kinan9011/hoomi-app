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
import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../models/wardrobe_lifecycle_models.dart';
import '../wardrobe_item_format.dart';
import 'wardrobe_section_card.dart';

/// The "Lend out" dialog, then [onLendOut] and a result snackbar. Shared by
/// the lending section and the detail hero's "Lend out" quick action.
Future<void> showWardrobeLendOutFlow(
  BuildContext context,
  Future<bool> Function(WardrobeLendOutRequest request) onLendOut,
) async {
  final l10n = AppLocalizations.of(context)!;
  final request = await showGlassSheet<WardrobeLendOutRequest>(
    context,
    title: l10n.wardrobeLendOutAction,
    builder: (_) => _LendOutDialog(l10n: l10n),
  );
  if (request == null || !context.mounted) return;
  final ok = await onLendOut(request);
  if (!context.mounted) return;
  WardrobeItemLendingSection._snack(
    context,
    ok ? l10n.wardrobeLendOutSuccess : l10n.wardrobeLendOutError,
  );
}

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

  Future<void> _openLendOut(BuildContext context) =>
      showWardrobeLendOutFlow(context, onLendOut);

  Future<void> _openReturn(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showGlassSheet<(String?, String?)>(
      context,
      title: l10n.wardrobeLendReturnAction,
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
      return Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.sm,
        children: [
          Text(
            l10n.wardrobeLendingNotLentOut,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          if (canManage)
            HButton.tonal(
              small: true,
              onPressed: () => _openLendOut(context),
              icon: Icons.outbox_outlined,
              label: l10n.wardrobeLendOutAction,
            ),
        ],
      );
    }

    // nextReminderAt is reminderDays before the real due date; use dueBack.
    final dueBack = lending.dueBack?.toLocal();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final overdue =
        dueBack != null &&
        DateTime(dueBack.year, dueBack.month, dueBack.day).isBefore(today);

    final rows = <(String, String)>[
      if (dueBack != null)
        (l10n.wardrobeLendingDueBackLabel, dateFormat.format(dueBack)),
      if (lending.contact?.trim().isNotEmpty ?? false)
        (l10n.wardrobeLendingContactLabel, lending.contact!.trim()),
      if (lending.conditionBefore != null)
        (
          l10n.wardrobeLendingConditionBeforeLabel,
          wardrobeConditionLabel(l10n, lending.conditionBefore!),
        ),
      if (lending.conditionNotes != null && lending.conditionNotes!.isNotEmpty)
        (l10n.wardrobeLendingNotesLabel, lending.conditionNotes!),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HPill(
          tone: overdue ? HTone.danger : HTone.info,
          icon: overdue
              ? Icons.warning_amber_rounded
              : Icons.swap_horiz_rounded,
          label: overdue
              ? l10n.wardrobeLendingOverdueBadge
              : l10n.wardrobeLendingLentOutBadge,
        ),
        const SizedBox(height: HoomiSpacing.xs),
        WardrobeDetailRows(rows: rows),
        if (canManage) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: HButton.tonal(
              small: true,
              onPressed: () => _openReturn(context),
              label: l10n.wardrobeLendReturnAction,
            ),
          ),
        ],
      ],
    );
  }
}

/// Condition choice chips ("Not set" + [kWardrobeLendingConditions]) under
/// a small label.
class _ConditionChips extends StatelessWidget {
  const _ConditionChips({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(
            label,
            style: hText(
              context,
              13,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final condition in <String?>[
              null,
              ...kWardrobeLendingConditions,
            ])
              HChip(
                label: condition == null
                    ? l10n.wardrobeFormNotSetOption
                    : wardrobeConditionLabel(l10n, condition),
                selected: value == condition,
                onTap: () => onChanged(condition),
              ),
          ],
        ),
      ],
    );
  }
}

/// "Lend out" sheet body (the title is drawn by the glass sheet). Pops a
/// [WardrobeLendOutRequest]; Save needs a due-back date.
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _contactController,
          decoration: InputDecoration(
            labelText: l10n.wardrobeLendingContactLabel,
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        HRow(
          title: Text(l10n.wardrobeLendingDueBackLabel),
          subtitle: Text(
            _dueBack == null
                ? l10n.wardrobeLendingDueBackRequired
                : DateFormat.yMMMd(locale).format(_dueBack!),
          ),
          trailing: Icon(
            Icons.calendar_month_outlined,
            color: context.glass.inkSoft,
          ),
          onTap: _pickDueBack,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        _ConditionChips(
          label: l10n.wardrobeLendingConditionBeforeLabel,
          value: _condition,
          onChanged: (value) => setState(() => _condition = value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextField(
          controller: _notesController,
          minLines: 1,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: l10n.wardrobeLendingNotesLabel,
          ),
        ),
        const SizedBox(height: 18),
        HButton(
          full: true,
          label: l10n.save,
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
        ),
        const SizedBox(height: 10),
        HButton.glass(
          full: true,
          label: l10n.cancel,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

/// "Return" sheet body. Pops `(conditionAfter, notes)`.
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ConditionChips(
          label: l10n.wardrobeLendingConditionAfterLabel,
          value: _condition,
          onChanged: (value) => setState(() => _condition = value),
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextField(
          controller: _notesController,
          minLines: 1,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: l10n.wardrobeLendingNotesLabel,
          ),
        ),
        const SizedBox(height: 18),
        HButton(
          full: true,
          label: l10n.save,
          onPressed: () => Navigator.of(context).pop((
            _condition,
            _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          )),
        ),
        const SizedBox(height: 10),
        HButton.glass(
          full: true,
          label: l10n.cancel,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
