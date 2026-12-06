// Day detail sheet for the Wardrobe calendar — plans (create/edit/delete)
// and read-only actual wear events for one date (Phase 4, task 7).
//
// The sheet reads the day from the month controller on every build (not a
// snapshot passed in when it opened), so adding, editing or cancelling a
// plan shows up immediately.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../core/routing/app_router.dart';
import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../_shared/module_definitions.dart';
import '../../../controllers/wardrobe_calendar_controller.dart';
import '../../../controllers/wardrobe_looks_controller.dart';
import '../../../controllers/wardrobe_mutation_status.dart';
import '../../../controllers/wardrobe_picker_providers.dart';
import '../../../data/wardrobe_capabilities_provider.dart';
import '../../../models/wardrobe_planning_models.dart';

class WardrobeCalendarDaySheet extends ConsumerWidget {
  const WardrobeCalendarDaySheet({
    super.key,
    required this.date,
    required this.monthKey,
    this.framed = false,
  });

  /// Local calendar date (time part ignored).
  final DateTime date;
  final String monthKey;

  /// Shown inside a glass sheet frame: the frame already carries the date
  /// title, scrolling and padding, so the sheet draws only its content.
  final bool framed;

  static WardrobeCalendarDay? dayFor(
    WardrobeCalendarState state,
    DateTime date,
  ) {
    for (final day in state.days) {
      if (day.date.year == date.year &&
          day.date.month == date.month &&
          day.date.day == date.day) {
        return day;
      }
    }
    return null;
  }

  static String? _stateFor(WardrobeCalendarDay? day, String planId) {
    if (day == null) return null;
    for (final s in day.planStates) {
      if (s.planId == planId) return s.state;
    }
    return null;
  }

  WardrobeCalendarController _controller(WidgetRef ref) =>
      ref.read(wardrobeCalendarControllerProvider(monthKey).notifier);

  /// Loads the looks for the plan form. Without any look there is nothing
  /// to plan: the user is pointed at the Looks screen instead.
  Future<List<WardrobeLookSummary>?> _loadLooks(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    List<WardrobeLookSummary> looks;
    try {
      looks = await ref.read(wardrobePickableLooksProvider.future);
    } catch (_) {
      if (context.mounted) _snack(context, l10n.wardrobeLooksLoadError);
      return null;
    }
    if (!context.mounted) return null;
    if (looks.isEmpty) {
      final goToLooks = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          icon: const Icon(Icons.style_outlined),
          title: Text(l10n.wardrobeCalendarNoLooksTitle),
          content: Text(l10n.wardrobeCalendarNoLooksBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.wardrobeCalendarGoToLooksAction),
            ),
          ],
        ),
      );
      if (goToLooks == true && context.mounted) {
        final router = GoRouter.of(context);
        Navigator.of(context).pop();
        router.push(Routes.wardrobeLooks_);
      }
      return null;
    }
    return looks;
  }

  Future<void> _openCreate(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final looks = await _loadLooks(context, ref);
    if (looks == null || !context.mounted) return;
    final result = await showDialog<(String, String?)>(
      context: context,
      builder: (_) => _PlanFormDialog(looks: looks),
    );
    if (result == null || !context.mounted) return;
    final ok = await _controller(ref).createPlan(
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
    final looks = await _loadLooks(context, ref);
    if (looks == null || !context.mounted) return;
    final result = await showDialog<(String, String?)>(
      context: context,
      builder: (_) => _PlanFormDialog(
        looks: looks,
        initialLookId: plan.lookId,
        initialNote: plan.note,
      ),
    );
    if (result == null || !context.mounted) return;
    final ok = await _controller(
      ref,
    ).editPlan(plan, lookId: result.$1, note: result.$2);
    if (!context.mounted) return;
    _snack(
      context,
      ok
          ? l10n.wardrobeCalendarPlanSaveSuccess
          : l10n.wardrobeCalendarPlanSaveError,
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    WardrobePlanEntry plan,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = _controller(ref);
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
        destructiveLabel: l10n.wardrobeCalendarPlanDeleteAction,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final ok = await controller.deletePlan(plan.id);
          if (!context.mounted) return;
          showHToast(
            context,
            ok
                ? l10n.wardrobeCalendarPlanDeleteSuccess
                : l10n.wardrobeCalendarPlanDeleteError,
            icon: ok ? Icons.check_circle_rounded : Icons.error_outline_rounded,
          );
        },
      ),
    );
  }

  static void _snack(BuildContext context, String message) =>
      showHToast(context, message);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final state = ref.watch(wardrobeCalendarControllerProvider(monthKey));
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManagePlanning;
    // Prefetch (and keep alive while the sheet is open) the looks the plan
    // form offers.
    if (canManage) ref.watch(wardrobePickableLooksProvider);
    final day = dayFor(state, date);
    final plans = day?.plans ?? const <WardrobePlanEntry>[];
    final actuals = day?.actuals ?? const <WardrobeCalendarActual>[];
    final busy =
        state.planMutationStatus == WardrobeMutationStatus.submitting ||
        state.status == WardrobeCalendarLoadStatus.loading;
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!framed)
          Semantics(
            header: true,
            child: Text(
              DateFormat.yMMMMEEEEd(locale).format(date),
              style: hText(context, 21, weight: FontWeight.w800),
            ),
          ),
        if (busy)
          const Padding(
            padding: EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: LinearProgressIndicator(minHeight: 2),
          ),
        if (!framed) const SizedBox(height: HoomiSpacing.md),
        // Wrap, not Row: at 320 px / 2x text the heading and the button each
        // keep a readable width.
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: HoomiSpacing.sm,
          children: [
            Text(
              l10n.wardrobeCalendarPlansHeading,
              style: hText(context, 16, weight: FontWeight.w800),
            ),
            if (canManage)
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: HButton.tonal(
                  small: true,
                  icon: Icons.add_rounded,
                  label: l10n.wardrobeCalendarAddPlanAction,
                  onPressed: busy ? null : () => _openCreate(context, ref),
                ),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.xs),
        if (plans.isEmpty)
          Text(
            l10n.wardrobeCalendarNoPlans,
            style: hText(context, 14, color: g.inkSoft),
          )
        else
          for (final plan in plans)
            _PlanTile(
              plan: plan,
              state: _stateFor(day, plan.id),
              canManage: canManage && !busy,
              onOpenLook: plan.lookId == null
                  ? null
                  : () {
                      final router = GoRouter.of(context);
                      Navigator.of(context).pop();
                      router.push(Routes.wardrobeLookDetail_(id: plan.lookId!));
                    },
              onEdit: () => _openEdit(context, ref, plan),
              onDelete: () => _confirmDelete(context, ref, plan),
            ),
        const SizedBox(height: HoomiSpacing.lg),
        Text(
          l10n.wardrobeCalendarActualsHeading,
          style: hText(context, 16, weight: FontWeight.w800),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        if (actuals.isEmpty)
          Text(
            l10n.wardrobeCalendarNoActuals,
            style: hText(context, 14, color: g.inkSoft),
          )
        else
          for (final (i, actual) in actuals.indexed)
            HRow(
              divider: i > 0,
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: g.ok.bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.checkroom_rounded, size: 22, color: g.ok.fg),
              ),
              title: Text(
                actual.itemName?.isNotEmpty == true
                    ? actual.itemName!
                    : l10n.wardrobePlanningUnknownItem,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                final router = GoRouter.of(context);
                Navigator.of(context).pop();
                router.push(Routes.wardrobeItemDetail_(id: actual.itemId));
              },
            ),
      ],
    );
    if (framed) return content;
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: HoomiSpacing.lg,
          end: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.lg,
        ),
        child: SingleChildScrollView(child: content),
      ),
    );
  }
}

class _PlanTile extends StatelessWidget {
  const _PlanTile({
    required this.plan,
    required this.state,
    required this.canManage,
    required this.onOpenLook,
    required this.onEdit,
    required this.onDelete,
  });

  final WardrobePlanEntry plan;
  final String? state;
  final bool canManage;
  final VoidCallback? onOpenLook;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final tone = g.modTone(HoomiModule.wardrobe.hue);
    final name = plan.lookName?.isNotEmpty == true
        ? plan.lookName!
        : l10n.wardrobeLookUnnamed;

    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
      child: Material(
        color: g.field,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onOpenLook,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 4, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: tone.bg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.style_rounded, size: 22, color: tone.fg),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: hText(context, 15, weight: FontWeight.w800),
                      ),
                      if (plan.note != null && plan.note!.isNotEmpty)
                        Text(
                          plan.note!,
                          style: hText(context, 13.5, color: g.inkSoft),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                        child: _PlanStateChip(state: state ?? ''),
                      ),
                    ],
                  ),
                ),
                if (canManage)
                  PopupMenuButton<String>(
                    tooltip: l10n.wardrobePlanningActionsFor(name),
                    icon: Icon(Icons.more_horiz_rounded, color: g.inkMuted),
                    onSelected: (value) {
                      if (value == 'edit') onEdit();
                      if (value == 'delete') onDelete();
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'edit',
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.edit_outlined),
                          title: Text(l10n.wardrobeCalendarPlanEditAction),
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            Icons.event_busy_outlined,
                            color: g.danger.fg,
                          ),
                          title: Text(l10n.wardrobeCalendarPlanDeleteAction),
                        ),
                      ),
                    ],
                  )
                else
                  const SizedBox(width: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// `state` is `matched`/`different`/`not_logged` for past days and EMPTY
/// for today and future days ("upcoming" — never the same as not logged).
class _PlanStateChip extends StatelessWidget {
  const _PlanStateChip({required this.state});

  final String state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (label, tone, icon) = switch (state) {
      'matched' => (
        l10n.wardrobeCalendarPlanStateMatched,
        HTone.ok,
        Icons.check_circle_outline_rounded,
      ),
      'different' => (
        l10n.wardrobeCalendarPlanStateDifferent,
        HTone.warn,
        Icons.change_circle_outlined,
      ),
      'not_logged' => (
        l10n.wardrobeCalendarPlanStateNotLogged,
        HTone.info,
        Icons.help_outline_rounded,
      ),
      _ => (
        l10n.wardrobeCalendarPlanStatePlanned,
        HTone.info,
        Icons.schedule_rounded,
      ),
    };
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: HPill(label: label, tone: tone, icon: icon),
    );
  }
}

class _PlanFormDialog extends StatefulWidget {
  const _PlanFormDialog({
    required this.looks,
    this.initialLookId,
    this.initialNote,
  });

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
    _lookId = widget.looks.any((look) => look.id == widget.initialLookId)
        ? widget.initialLookId
        : (widget.looks.length == 1 ? widget.looks.first.id : null);
    _noteController = TextEditingController(text: widget.initialNote ?? '');
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(
        widget.initialLookId == null
            ? l10n.wardrobeCalendarAddPlanAction
            : l10n.wardrobeCalendarPlanEditAction,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _lookId,
              isExpanded: true,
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
                      overflow: TextOverflow.ellipsis,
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
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.wardrobeCalendarPlanNoteLabel,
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
