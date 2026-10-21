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
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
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
    final request = await showGlassSheet<WardrobeBorrowRequest>(
      context,
      title: l10n.wardrobeBorrowingCreateAction,
      builder: (_) => const _CreateBorrowingForm(),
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
    final result = await showGlassSheet<(String?, String?)>(
      context,
      title: l10n.wardrobeLendingReturnTitle,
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
    final confirmed = await showGlassSheet<bool>(
      context,
      title: l10n.wardrobeLendingReturnTitle,
      builder: (_) => const _ConfirmReturnBody(),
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
    final locale = Localizations.localeOf(context).toString();
    final count = NumberFormat.decimalPattern(locale);

    final List<Widget> content = switch (state.status) {
      WardrobeLendingListStatus.initial ||
      WardrobeLendingListStatus.loading => [
        SizedBox(
          height: 320,
          child: LoadingView(
            message: l10n.wardrobeLendingAction,
            semanticsLabel: l10n.wardrobeLendingAction,
          ),
        ),
      ],
      WardrobeLendingListStatus.failure => [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: ErrorView(
            message: l10n.wardrobeLendingLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
        ),
      ],
      WardrobeLendingListStatus.loaded =>
        state.lendings.isEmpty && state.borrowed.isEmpty
            ? [
                EmptyStateView(
                  icon: Icons.swap_horiz_rounded,
                  title: l10n.wardrobeLendingEmptyTitle,
                  subtitle:
                      '${l10n.wardrobeLendingEmptyBody}\n\n'
                      '${l10n.wardrobeLendingEmptyHint}',
                ),
              ]
            : [
                if (state.lendings.isNotEmpty) ...[
                  SecTitle(
                    title:
                        '${l10n.wardrobeLendingOutHeading} '
                        '(${count.format(state.lendings.length)})',
                  ),
                  for (final lending in state.lendings)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Builder(
                        builder: (context) {
                          final name =
                              itemsById[lending.itemId]?.name ??
                              l10n.wardrobePlanningUnknownItem;
                          return _LendingCard(
                            lending: lending,
                            itemName: name,
                            isPendingReturn: state.pendingReturnLendingIds
                                .contains(lending.id),
                            canManage: canManage,
                            onOpenItem: () => context.push(
                              Routes.wardrobeItemDetail_(id: lending.itemId),
                            ),
                            onReturn: () =>
                                _returnLending(context, ref, lending, name),
                          );
                        },
                      ),
                    ),
                ],
                if (state.borrowed.isNotEmpty) ...[
                  SecTitle(
                    title:
                        '${l10n.wardrobeBorrowingHeading} '
                        '(${count.format(state.borrowed.length)})',
                  ),
                  for (final borrowing in state.borrowed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _BorrowingCard(
                        borrowing: borrowing,
                        isPendingReturn: state.pendingReturnBorrowingIds
                            .contains(borrowing.id),
                        canManage: canManage,
                        onReturn: () =>
                            _returnBorrowing(context, ref, borrowing),
                      ),
                    ),
                ],
                // Keeps the last card clear of the FAB.
                const SizedBox(height: 72),
              ],
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canManage
          ? HFab(
              label: l10n.wardrobeBorrowingCreateAction,
              onPressed: () => _openCreateBorrowing(context, ref),
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: controller.refresh,
        children: [
          BigTitle(
            title: l10n.wardrobeLendingAction,
            module: HoomiModule.wardrobe,
          ),
          ...content,
        ],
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
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: HButton.glass(
          icon: Icons.assignment_return_outlined,
          label: l10n.wardrobeLendReturnAction,
          loading: isPending,
          onPressed: onReturn,
        ),
      ),
    );
  }
}

/// Small grey detail line inside a card.
class _Detail extends StatelessWidget {
  const _Detail(this.text, {this.maxLines});

  final String text;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        text,
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
        style: hText(context, 13.5, color: g.inkSoft),
      ),
    );
  }
}

/// Hue of the design's danger tone (`makeT`, `hoomi-core.jsx:121`).
const double _kDangerHue = 25;

/// Item name + due pill + detail lines next to a tinted thumb.
class _LendCardBody extends StatelessWidget {
  const _LendCardBody({
    required this.icon,
    required this.overdue,
    required this.title,
    required this.titleMaxLines,
    required this.dueLabel,
    required this.details,
  });

  final IconData icon;
  final bool overdue;
  final String title;
  final int titleMaxLines;
  final String? dueLabel;
  final List<Widget> details;

  @override
  Widget build(BuildContext context) {
    final pill = dueLabel == null
        ? null
        : Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: HPill(
                label: dueLabel!,
                tone: overdue ? HTone.danger : HTone.info,
                icon: overdue ? Icons.warning_amber_rounded : Icons.event,
              ),
            ),
          );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HThumb(
          icon: icon,
          hue: overdue ? _kDangerHue : HoomiModule.wardrobe.hue,
          size: 44,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: titleMaxLines,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 16, weight: FontWeight.w700),
              ),
              ?pill,
              ...details,
            ],
          ),
        ),
      ],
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
    final locale = Localizations.localeOf(context).toString();
    final due = lending.dueBack;
    final dueInfo = due == null ? null : _dueText(l10n, locale, due);
    final deposit = formatWardrobeMoney(
      lending.depositMinor,
      lending.currency,
      locale,
    );

    return GlassCard(
      onTap: onOpenItem,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _LendCardBody(
            icon: Icons.swap_horiz_rounded,
            overdue: dueInfo?.$2 ?? false,
            title: itemName,
            titleMaxLines: 2,
            dueLabel: dueInfo?.$1,
            details: [
              if (lending.contact?.trim().isNotEmpty ?? false)
                _Detail(
                  l10n.wardrobeLendingLentToValue(lending.contact!.trim()),
                  maxLines: 2,
                ),
              if (lending.conditionBefore != null &&
                  lending.conditionBefore!.isNotEmpty)
                _Detail(
                  l10n.wardrobeLendingConditionBeforeValue(
                    wardrobeConditionLabel(l10n, lending.conditionBefore!),
                  ),
                ),
              if (deposit != null)
                _Detail(l10n.wardrobeLendingDepositValue(deposit)),
              if (lending.conditionNotes != null &&
                  lending.conditionNotes!.isNotEmpty)
                _Detail(lending.conditionNotes!, maxLines: 3),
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
    final locale = Localizations.localeOf(context).toString();
    final (dueLabel, overdue) = _dueText(l10n, locale, borrowing.dueBackAt);
    final contact = borrowing.lenderContact?.trim() ?? '';

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _LendCardBody(
            icon: Icons.inventory_2_rounded,
            overdue: overdue,
            title: borrowing.description,
            titleMaxLines: 3,
            dueLabel: dueLabel,
            details: [
              _Detail(l10n.wardrobeBorrowingFromLabel(borrowing.lenderName)),
              if (contact.isNotEmpty) _Detail(contact),
              if (borrowing.notes != null && borrowing.notes!.isNotEmpty)
                _Detail(borrowing.notes!, maxLines: 3),
            ],
          ),
          if (canManage)
            _ReturnButtonRow(isPending: isPendingReturn, onReturn: onReturn),
        ],
      ),
    );
  }
}

/// Confirms a borrowed item's return. Pops `true` on confirm.
class _ConfirmReturnBody extends StatelessWidget {
  const _ConfirmReturnBody();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.wardrobeBorrowingReturnBody,
          style: hText(context, 15, color: g.inkSoft),
        ),
        const SizedBox(height: 18),
        HButton(
          full: true,
          icon: Icons.assignment_return_outlined,
          label: l10n.wardrobeLendReturnAction,
          onPressed: () => Navigator.of(context).pop(true),
        ),
        const SizedBox(height: 10),
        HButton.glass(
          full: true,
          label: l10n.cancel,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}

/// Collects the optional condition after and return notes. Pops
/// `(conditionAfter, notes)`. The title is drawn by the sheet frame.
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
    final g = context.glass;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          widget.itemName,
          style: hText(context, 16, weight: FontWeight.w700),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          l10n.wardrobeLendingReturnBody,
          style: hText(context, 14.5, color: g.inkSoft),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(
            l10n.wardrobeLendingConditionAfterLabel,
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
                    ? l10n.wardrobeLendingConditionNotRecorded
                    : wardrobeConditionLabel(l10n, condition),
                selected: _condition == condition,
                onTap: () => setState(() => _condition = condition),
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _notesController,
          minLines: 1,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: l10n.wardrobeLendingReturnNotesLabel,
          ),
        ),
        const SizedBox(height: 18),
        HButton(
          full: true,
          icon: Icons.assignment_return_outlined,
          label: l10n.wardrobeLendReturnAction,
          onPressed: () => Navigator.of(context).pop((
            _condition,
            _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          )),
        ),
      ],
    );
  }
}

class _CreateBorrowingForm extends StatefulWidget {
  const _CreateBorrowingForm();

  @override
  State<_CreateBorrowingForm> createState() => _CreateBorrowingFormState();
}

class _CreateBorrowingFormState extends State<_CreateBorrowingForm> {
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

  void _submit() => Navigator.of(context).pop(
    WardrobeBorrowRequest(
      lenderName: _lenderNameController.text.trim(),
      lenderContact: _optional(_contactController),
      // End of the chosen local day, so the item only counts as overdue from
      // the next day on and the stored UTC instant never lands on the
      // previous calendar day.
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
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    return Column(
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
        const SizedBox(height: 12),
        TextField(
          controller: _lenderNameController,
          onChanged: (_) => setState(() {}),
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(
            labelText: l10n.wardrobeBorrowingLenderNameLabel,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _contactController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: l10n.wardrobeLendingContactLabel,
          ),
        ),
        const SizedBox(height: 4),
        HRow(
          title: Text(l10n.wardrobeLendingDueBackLabel),
          subtitle: Text(
            _dueBackAt == null
                ? l10n.wardrobeLendingDueBackRequired
                : DateFormat.yMMMd(locale).format(_dueBackAt!),
          ),
          trailing: Icon(
            Icons.calendar_month_outlined,
            color: context.glass.inkSoft,
          ),
          onTap: _pickDueBack,
        ),
        const SizedBox(height: 4),
        TextField(
          controller: _notesController,
          minLines: 1,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: l10n.wardrobeLendingNotesLabel,
          ),
        ),
        const SizedBox(height: 18),
        HButton(
          full: true,
          label: l10n.save,
          onPressed: _canSubmit ? _submit : null,
        ),
      ],
    );
  }
}
