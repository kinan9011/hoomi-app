// `/wardrobe/lending` — active lending (out) and active borrowing (in)
// lists with due-state messaging and explicit return actions (Phase 4,
// task 3). Lending a specific item out is started from that item's detail
// screen; this screen only shows what is already out/borrowed and lets the
// owner record a new borrowing (which has no owned-item link at all, see
// lending.md) or mark something returned.
//
// Due dates come from WardrobeLendingDetail.dueBack (`due_back`, rebuilt
// from `next_reminder_at` for older rows). "Overdue" compares local calendar
// days, so an item due today is "due today", not overdue.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_item_detail_controller.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_lending_controller.dart';
import '../../controllers/wardrobe_lifecycle_controller.dart';
import '../../controllers/wardrobe_picker_providers.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_lifecycle_models.dart';
import '../items/wardrobe_item_format.dart';

/// Whole local days from today until [due] (negative when overdue). Uses
/// UTC date components so a DST switch never turns 1 day into 0.
int wardrobeDaysUntil(DateTime due, {DateTime? now}) {
  final local = due.toLocal();
  final today = (now ?? DateTime.now()).toLocal();
  return DateTime.utc(
    local.year,
    local.month,
    local.day,
  ).difference(DateTime.utc(today.year, today.month, today.day)).inDays;
}

class WardrobeLendingScreen extends ConsumerWidget {
  const WardrobeLendingScreen({super.key});

  Future<void> _openCreateBorrowing(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeBorrowRequest>(
      context: context,
      builder: (_) => const _CreateBorrowingDialog(),
    );
    if (request == null || !context.mounted) return;
    final ok = await ref
        .read(wardrobeLendingControllerProvider.notifier)
        .createBorrowing(request);
    if (!context.mounted) return;
    _snack(
      context,
      ok
          ? l10n.wardrobeBorrowingCreateSuccess
          : l10n.wardrobeBorrowingCreateError,
    );
  }

  Future<void> _returnLending(
    BuildContext context,
    WidgetRef ref,
    WardrobeLendingDetail lending,
    String itemName,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showModalBottomSheet<(String?, String?)>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _ReturnLendingSheet(itemName: itemName),
    );
    if (result == null || !context.mounted) return;
    final ok = await ref
        .read(wardrobeLendingControllerProvider.notifier)
        .returnLending(lending, conditionAfter: result.$1, notes: result.$2);
    if (!context.mounted) return;
    if (ok) {
      // A return flips the item back to `owned` (lending.md): refresh every
      // view that shows its status.
      ref.invalidate(wardrobeLifecycleControllerProvider(lending.itemId));
      ref.invalidate(wardrobeItemDetailControllerProvider(lending.itemId));
      ref.invalidate(wardrobeItemsControllerProvider);
    }
    _snack(
      context,
      ok ? l10n.wardrobeLendReturnSuccess : l10n.wardrobeLendReturnError,
    );
  }

  Future<void> _returnBorrowing(
    BuildContext context,
    WidgetRef ref,
    WardrobeBorrowingRecord borrowing,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.wardrobeLendingReturnTitle),
        content: Text(l10n.wardrobeBorrowingReturnBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.wardrobeLendReturnAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final ok = await ref
        .read(wardrobeLendingControllerProvider.notifier)
        .returnBorrowing(borrowing.id);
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
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeLendingControllerProvider);
    final controller = ref.read(wardrobeLendingControllerProvider.notifier);
    final canManage = ref
        .watch(wardrobeCapabilitiesProvider)
        .canManageLifecycle;
    final itemsById = ref.watch(wardrobeItemsByIdProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeLendingAction)),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              onPressed: () => _openCreateBorrowing(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.wardrobeBorrowingCreateAction),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: switch (state.status) {
          WardrobeLendingListStatus.initial ||
          WardrobeLendingListStatus.loading => LoadingView(
            message: l10n.wardrobeLendingAction,
            semanticsLabel: l10n.wardrobeLendingAction,
          ),
          WardrobeLendingListStatus.failure => ErrorView(
            message: l10n.wardrobeLendingLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
          WardrobeLendingListStatus.loaded =>
            state.lendings.isEmpty && state.borrowed.isEmpty
                ? LayoutBuilder(
                    builder: (context, constraints) => SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Center(
                          child: EmptyStateView(
                            icon: Icons.swap_horiz_outlined,
                            title: l10n.wardrobeLendingEmptyTitle,
                            subtitle:
                                '${l10n.wardrobeLendingEmptyBody}\n\n'
                                '${l10n.wardrobeLendingEmptyHint}',
                          ),
                        ),
                      ),
                    ),
                  )
                : Align(
                    alignment: AlignmentDirectional.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          HoomiSpacing.md,
                          HoomiSpacing.md,
                          HoomiSpacing.md,
                          HoomiSpacing.md + 72,
                        ),
                        children: [
                          if (state.lendings.isNotEmpty) ...[
                            _SectionHeading(
                              text: l10n.wardrobeLendingOutHeading,
                              count: state.lendings.length,
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: HoomiSpacing.sm),
                            for (final lending in state.lendings) ...[
                              Builder(
                                builder: (context) {
                                  final name =
                                      itemsById[lending.itemId]?.name ??
                                      l10n.wardrobePlanningUnknownItem;
                                  return _LendingCard(
                                    lending: lending,
                                    itemName: name,
                                    isPendingReturn: state
                                        .pendingReturnLendingIds
                                        .contains(lending.id),
                                    canManage: canManage,
                                    onOpenItem: () => context.push(
                                      Routes.wardrobeItemDetail_(
                                        id: lending.itemId,
                                      ),
                                    ),
                                    onReturn: () => _returnLending(
                                      context,
                                      ref,
                                      lending,
                                      name,
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: HoomiSpacing.sm),
                            ],
                            const SizedBox(height: HoomiSpacing.md),
                          ],
                          if (state.borrowed.isNotEmpty) ...[
                            _SectionHeading(
                              text: l10n.wardrobeBorrowingHeading,
                              count: state.borrowed.length,
                              style: theme.textTheme.titleMedium,
                            ),
                            const SizedBox(height: HoomiSpacing.sm),
                            for (final borrowing in state.borrowed) ...[
                              _BorrowingCard(
                                borrowing: borrowing,
                                isPendingReturn: state.pendingReturnBorrowingIds
                                    .contains(borrowing.id),
                                canManage: canManage,
                                onReturn: () =>
                                    _returnBorrowing(context, ref, borrowing),
                              ),
                              const SizedBox(height: HoomiSpacing.sm),
                            ],
                          ],
                        ],
                      ),
                    ),
                  ),
        },
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.text,
    required this.count,
    required this.style,
  });

  final String text;
  final int count;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    return Semantics(
      header: true,
      child: Text(
        '$text (${NumberFormat.decimalPattern(locale).format(count)})',
        style: style?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}

/// "Due {date}" / "Due today" / "Overdue since {date}" plus its colour.
(String, bool) _dueText(AppLocalizations l10n, String locale, DateTime due) {
  final days = wardrobeDaysUntil(due);
  final formatted = DateFormat.yMMMd(locale).format(due.toLocal());
  if (days < 0) return (l10n.wardrobeLendingOverdueSince(formatted), true);
  if (days == 0) return (l10n.wardrobeLendingDueToday, false);
  return (l10n.wardrobeLendingDueOn(formatted), false);
}

/// The return action sits on its own line under the text, so the text keeps
/// the full card width at 320 px / large text instead of being squeezed
/// next to the button.
class _ReturnButtonRow extends StatelessWidget {
  const _ReturnButtonRow({required this.isPending, required this.onReturn});

  final bool isPending;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: isPending
          ? const SizedBox.square(
              dimension: 48,
              child: Center(
                child: SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          : OutlinedButton.icon(
              onPressed: onReturn,
              icon: const Icon(Icons.assignment_return_outlined),
              label: Text(l10n.wardrobeLendReturnAction),
            ),
    );
  }
}

class _LendingCard extends StatelessWidget {
  const _LendingCard({
    required this.lending,
    required this.itemName,
    required this.isPendingReturn,
    required this.canManage,
    required this.onOpenItem,
    required this.onReturn,
  });

  final WardrobeLendingDetail lending;
  final String itemName;
  final bool isPendingReturn;
  final bool canManage;
  final VoidCallback onOpenItem;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final due = lending.dueBack;
    final dueInfo = due == null ? null : _dueText(l10n, locale, due);
    final overdue = dueInfo?.$2 ?? false;
    final deposit = formatWardrobeMoney(
      lending.depositMinor,
      lending.currency,
      locale,
    );

    return HoomiCard(
      onTap: onOpenItem,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                overdue
                    ? Icons.warning_amber_outlined
                    : Icons.swap_horiz_outlined,
                color: overdue ? colors.danger : colors.accent,
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      itemName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (dueInfo != null)
                      Text(
                        dueInfo.$1,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: overdue ? FontWeight.w700 : null,
                          color: overdue ? colors.danger : colors.inkSoft,
                        ),
                      ),
                    if (lending.contact?.trim().isNotEmpty ?? false)
                      Text(
                        l10n.wardrobeLendingLentToValue(
                          lending.contact!.trim(),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    if (lending.conditionBefore != null &&
                        lending.conditionBefore!.isNotEmpty)
                      Text(
                        l10n.wardrobeLendingConditionBeforeValue(
                          wardrobeConditionLabel(
                            l10n,
                            lending.conditionBefore!,
                          ),
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    if (deposit != null)
                      Text(
                        l10n.wardrobeLendingDepositValue(deposit),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    if (lending.conditionNotes != null &&
                        lending.conditionNotes!.isNotEmpty)
                      Text(
                        lending.conditionNotes!,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (canManage)
            _ReturnButtonRow(isPending: isPendingReturn, onReturn: onReturn),
        ],
      ),
    );
  }
}

class _BorrowingCard extends StatelessWidget {
  const _BorrowingCard({
    required this.borrowing,
    required this.isPendingReturn,
    required this.canManage,
    required this.onReturn,
  });

  final WardrobeBorrowingRecord borrowing;
  final bool isPendingReturn;
  final bool canManage;
  final VoidCallback onReturn;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final (dueLabel, overdue) = _dueText(l10n, locale, borrowing.dueBackAt);
    final contact = borrowing.lenderContact?.trim() ?? '';

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                overdue
                    ? Icons.warning_amber_outlined
                    : Icons.inventory_2_outlined,
                color: overdue ? colors.danger : colors.info,
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      borrowing.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l10n.wardrobeBorrowingFromLabel(borrowing.lenderName),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkSoft,
                      ),
                    ),
                    if (contact.isNotEmpty)
                      Text(
                        contact,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    Text(
                      dueLabel,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: overdue ? colors.danger : colors.inkSoft,
                        fontWeight: overdue ? FontWeight.w700 : null,
                      ),
                    ),
                    if (borrowing.notes != null && borrowing.notes!.isNotEmpty)
                      Text(
                        borrowing.notes!,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (canManage)
            _ReturnButtonRow(isPending: isPendingReturn, onReturn: onReturn),
        ],
      ),
    );
  }
}

/// Confirms a lending return and collects the optional condition after
/// and return notes. Pops `(conditionAfter, notes)`.
class _ReturnLendingSheet extends StatefulWidget {
  const _ReturnLendingSheet({required this.itemName});

  final String itemName;

  @override
  State<_ReturnLendingSheet> createState() => _ReturnLendingSheetState();
}

class _ReturnLendingSheetState extends State<_ReturnLendingSheet> {
  String? _condition;
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: HoomiSpacing.lg,
        end: HoomiSpacing.lg,
        bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.wardrobeLendingReturnTitle,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              widget.itemName,
              style: theme.textTheme.titleSmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(l10n.wardrobeLendingReturnBody),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<String?>(
              initialValue: _condition,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLendingConditionAfterLabel,
              ),
              items: [
                DropdownMenuItem<String?>(
                  value: null,
                  child: Text(l10n.wardrobeLendingConditionNotRecorded),
                ),
                for (final condition in kWardrobeLendingConditions)
                  DropdownMenuItem<String?>(
                    value: condition,
                    child: Text(wardrobeConditionLabel(l10n, condition)),
                  ),
              ],
              onChanged: (value) => setState(() => _condition = value),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _notesController,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLendingReturnNotesLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).pop((
                _condition,
                _notesController.text.trim().isEmpty
                    ? null
                    : _notesController.text.trim(),
              )),
              icon: const Icon(Icons.assignment_return_outlined),
              label: Text(l10n.wardrobeLendReturnAction),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreateBorrowingDialog extends StatefulWidget {
  const _CreateBorrowingDialog();

  @override
  State<_CreateBorrowingDialog> createState() => _CreateBorrowingDialogState();
}

class _CreateBorrowingDialogState extends State<_CreateBorrowingDialog> {
  final _lenderNameController = TextEditingController();
  final _contactController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _notesController = TextEditingController();
  DateTime? _dueBackAt;

  @override
  void dispose() {
    _lenderNameController.dispose();
    _contactController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDueBack() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueBackAt ?? today.add(const Duration(days: 7)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 3650)),
    );
    if (picked != null) setState(() => _dueBackAt = picked);
  }

  bool get _canSubmit =>
      _lenderNameController.text.trim().isNotEmpty &&
      _descriptionController.text.trim().isNotEmpty &&
      _dueBackAt != null;

  static String? _optional(TextEditingController controller) {
    final text = controller.text.trim();
    return text.isEmpty ? null : text;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    return AlertDialog(
      title: Text(l10n.wardrobeBorrowingCreateAction),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _descriptionController,
              onChanged: (_) => setState(() {}),
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.wardrobeBorrowingDescriptionLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _lenderNameController,
              onChanged: (_) => setState(() {}),
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.wardrobeBorrowingLenderNameLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _contactController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLendingContactLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.wardrobeLendingDueBackLabel),
              subtitle: Text(
                _dueBackAt == null
                    ? l10n.wardrobeLendingDueBackRequired
                    : DateFormat.yMMMd(locale).format(_dueBackAt!),
              ),
              trailing: const Icon(Icons.calendar_month_outlined),
              onTap: _pickDueBack,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _notesController,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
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
          onPressed: _canSubmit
              ? () => Navigator.of(context).pop(
                  WardrobeBorrowRequest(
                    lenderName: _lenderNameController.text.trim(),
                    lenderContact: _optional(_contactController),
                    // End of the chosen local day, so the item only counts
                    // as overdue from the next day on and the stored UTC
                    // instant never lands on the previous calendar day.
                    dueBackAt: DateTime(
                      _dueBackAt!.year,
                      _dueBackAt!.month,
                      _dueBackAt!.day,
                      23,
                      59,
                    ),
                    description: _descriptionController.text.trim(),
                    notes: _optional(_notesController),
                  ),
                )
              : null,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
