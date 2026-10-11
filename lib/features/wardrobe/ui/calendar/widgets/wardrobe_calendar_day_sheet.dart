// Day detail sheet for the Wardrobe calendar — plans (create/edit/delete)
// and read-only actual wear events for one date (Phase 4, task 7).
//
// NOTE (calendar.md blocker): editing a plan's `note` is exposed here (the
// field is not hidden) but the backend never actually persists a `note`
// change through `PUT /plans/{id}` — `NoteSet` is unsettable from the
// wire. After a save, [WardrobeCalendarState.lastNoteNotPersisted] is
// checked and, when true, this sheet shows an inline warning instead of
// silently pretending the edit took effect.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../core/routing/app_router.dart';
import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_calendar_controller.dart';
import '../../../controllers/wardrobe_looks_controller.dart';
import '../../../models/wardrobe_planning_models.dart';

class WardrobeCalendarDaySheet extends ConsumerWidget {
  const WardrobeCalendarDaySheet({
    super.key,
    required this.date,
    required this.day,
    required this.monthKey,
  });

  final DateTime date;
  final WardrobeCalendarDay? day;
  final String monthKey;

  String? _stateFor(String planId) {
    final match = day?.planStates.where((s) => s.planId == planId);
    if (match == null || match.isEmpty) return null;
    final value = match.first.state;
    return value.isEmpty ? null : value;
  }

  Future<void> _openCreate(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    await ref.read(wardrobeLooksControllerProvider.notifier).load();
    if (!context.mounted) return;
    final looks = ref.read(wardrobeLooksControllerProvider).looks;
    final result = await showDialog<(String, String?)>(
      context: context,
      builder: (_) => _PlanFormDialog(l10n: l10n, looks: looks),
    );
    if (result == null || !context.mounted) return;
    final controller = ref.read(
      wardrobeCalendarControllerProvider(monthKey).notifier,
    );
    final ok = await controller.createPlan(
      WardrobePlanCreateRequest(
        lookId: result.$1,
        plannedOn: date,
        note: result.$2,
      ),
    );
    if (!context.mounted) return;
    _snack(
      context,
      ok
          ? l10n.wardrobeCalendarPlanSaveSuccess
          : l10n.wardrobeCalendarPlanSaveError,
    );
  }

  Future<void> _openEdit(
    BuildContext context,
    WidgetRef ref,
    WardrobePlanEntry plan,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await ref.read(wardrobeLooksControllerProvider.notifier).load();
    if (!context.mounted) return;
    final looks = ref.read(wardrobeLooksControllerProvider).looks;
    final result = await showDialog<(String, String?)>(
      context: context,
      builder: (_) => _PlanFormDialog(
        l10n: l10n,
        looks: looks,
        initialLookId: plan.lookId,
        initialNote: plan.note,
      ),
    );
    if (result == null || !context.mounted) return;
    final controller = ref.read(
      wardrobeCalendarControllerProvider(monthKey).notifier,
    );
    final ok = await controller.updatePlan(
      plan.id,
      WardrobePlanUpdateRequest(lookId: result.$1, note: result.$2),
    );
    if (!context.mounted) return;
    final noteNotPersisted = ref
        .read(wardrobeCalendarControllerProvider(monthKey))
        .lastNoteNotPersisted;
    if (ok && noteNotPersisted) {
      _snack(context, l10n.wardrobeCalendarNoteNotPersistedWarning);
    } else {
      _snack(
        context,
        ok
            ? l10n.wardrobeCalendarPlanSaveSuccess
            : l10n.wardrobeCalendarPlanSaveError,
      );
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    WardrobePlanEntry plan,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.event_busy_outlined,
        title: l10n.wardrobeCalendarPlanDeleteTitle,
        description: l10n.wardrobeCalendarPlanDeleteBody,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final controller = ref.read(
            wardrobeCalendarControllerProvider(monthKey).notifier,
          );
          final ok = await controller.deletePlan(plan.id);
          if (!context.mounted) return;
          _snack(
            context,
            ok
                ? l10n.wardrobeCalendarPlanDeleteSuccess
                : l10n.wardrobeCalendarPlanDeleteError,
          );
        },
      ),
    );
  }

  static void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final state = ref.watch(wardrobeCalendarControllerProvider(monthKey));
    final plans = day?.plans ?? const <WardrobePlanEntry>[];
    final actuals = day?.actuals ?? const <WardrobeCalendarActual>[];

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.lg,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                DateFormat.yMMMEd(locale).format(date),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.wardrobeCalendarPlansHeading,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _openCreate(context, ref),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.wardrobeCalendarAddPlanAction),
                  ),
                ],
              ),
              if (plans.isEmpty)
                Text(
                  l10n.wardrobeCalendarNoPlans,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkSoft,
                  ),
                )
              else
                for (final plan in plans)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plan.lookName ?? l10n.wardrobeLookUnnamed,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (plan.note != null && plan.note!.isNotEmpty)
                                Text(
                                  plan.note!,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.inkSoft,
                                  ),
                                ),
                              if (_stateFor(plan.id) != null)
                                _PlanStateChip(state: _stateFor(plan.id)!),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'edit') _openEdit(context, ref, plan);
                            if (value == 'delete') {
                              _confirmDelete(context, ref, plan);
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'edit',
                              child: Text(l10n.wardrobeCalendarPlanEditAction),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text(
                                l10n.wardrobeCalendarPlanDeleteAction,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.wardrobeCalendarActualsHeading,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (actuals.isEmpty)
                Text(
                  l10n.wardrobeCalendarNoActuals,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkSoft,
                  ),
                )
              else
                for (final actual in actuals)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.checkroom_outlined),
                    title: Text(actual.itemName ?? actual.itemId),
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(
                        Routes.wardrobeItemDetail_(id: actual.itemId),
                      );
                    },
                  ),
              if (state.status == WardrobeCalendarLoadStatus.loading)
                const Padding(
                  padding: EdgeInsets.only(top: HoomiSpacing.sm),
                  child: LinearProgressIndicator(minHeight: 2),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanStateChip extends StatelessWidget {
  const _PlanStateChip({required this.state});

  final String state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final (label, color) = switch (state) {
      'matched' => (l10n.wardrobeCalendarPlanStateMatched, colors.success),
      'different' => (l10n.wardrobeCalendarPlanStateDifferent, colors.warning),
      'not_logged' => (l10n.wardrobeCalendarPlanStateNotLogged, colors.inkSoft),
      _ => (l10n.wardrobeCalendarPlanStateNotLogged, colors.inkSoft),
    };
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Chip(
        label: Text(label),
        labelStyle: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: color),
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}

class _PlanFormDialog extends StatefulWidget {
  const _PlanFormDialog({
    required this.l10n,
    required this.looks,
    this.initialLookId,
    this.initialNote,
  });

  final AppLocalizations l10n;
  final List<WardrobeLookSummary> looks;
  final String? initialLookId;
  final String? initialNote;

  @override
  State<_PlanFormDialog> createState() => _PlanFormDialogState();
}

class _PlanFormDialogState extends State<_PlanFormDialog> {
  String? _lookId;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _lookId = widget.initialLookId;
    _noteController = TextEditingController(text: widget.initialNote ?? '');
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return AlertDialog(
      title: Text(l10n.wardrobeCalendarAddPlanAction),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            initialValue: widget.looks.any((look) => look.id == _lookId)
                ? _lookId
                : null,
            decoration: InputDecoration(
              labelText: l10n.wardrobeCalendarPlanLookLabel,
            ),
            items: [
              for (final look in widget.looks)
                DropdownMenuItem(
                  value: look.id,
                  child: Text(
                    look.name?.isNotEmpty == true
                        ? look.name!
                        : l10n.wardrobeLookUnnamed,
                  ),
                ),
            ],
            onChanged: (v) => setState(() => _lookId = v),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _noteController,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: l10n.wardrobeCalendarPlanNoteLabel,
              helperText: widget.initialLookId != null
                  ? l10n.wardrobeCalendarNotePersistWarning
                  : null,
              helperMaxLines: 3,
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
          onPressed: _lookId == null
              ? null
              : () => Navigator.of(context).pop((
                  _lookId!,
                  _noteController.text.trim().isEmpty
                      ? null
                      : _noteController.text.trim(),
                )),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
