// `/wardrobe/lending` — active lending (out) and active borrowing (in)
// lists with due-state messaging and explicit return actions (Phase 4,
// task 3). Lending a specific item out is started from that item's detail
// screen; this screen only shows what is already out/borrowed and lets the
// owner record a new borrowing (which has no owned-item link at all, see
// lending.md) or mark something returned.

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
import '../../controllers/wardrobe_lending_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_lifecycle_models.dart';
import '../items/wardrobe_item_format.dart';

class WardrobeLendingScreen extends ConsumerWidget {
  const WardrobeLendingScreen({super.key});

  Future<void> _openCreateBorrowing(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeBorrowRequest>(
      context: context,
      builder: (_) => _CreateBorrowingDialog(l10n: l10n),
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
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeLendingAction)),
      floatingActionButton: capabilities.canManageLifecycle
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
                ? EmptyStateView(
                    icon: Icons.swap_horiz_outlined,
                    title: l10n.wardrobeLendingEmptyTitle,
                    subtitle: l10n.wardrobeLendingEmptyBody,
                  )
                : ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    children: [
                      if (state.lendings.isNotEmpty) ...[
                        Text(
                          l10n.wardrobeLendingOutHeading,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        for (final lending in state.lendings) ...[
                          _LendingCard(
                            lending: lending,
                            isPendingReturn: state.pendingReturnLendingIds
                                .contains(lending.id),
                            canManage: capabilities.canManageLifecycle,
                            onOpenItem: () => context.push(
                              Routes.wardrobeItemDetail_(id: lending.itemId),
                            ),
                            onReturn: () async {
                              final ok = await controller.returnLending(
                                lending,
                              );
                              if (!context.mounted) return;
                              _snack(
                                context,
                                ok
                                    ? l10n.wardrobeLendReturnSuccess
                                    : l10n.wardrobeLendReturnError,
                              );
                            },
                          ),
                          const SizedBox(height: HoomiSpacing.sm),
                        ],
                        const SizedBox(height: HoomiSpacing.md),
                      ],
                      if (state.borrowed.isNotEmpty) ...[
                        Text(
                          l10n.wardrobeBorrowingHeading,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        for (final borrowing in state.borrowed) ...[
                          _BorrowingCard(
                            borrowing: borrowing,
                            isPendingReturn: state.pendingReturnBorrowingIds
                                .contains(borrowing.id),
                            canManage: capabilities.canManageLifecycle,
                            onReturn: () async {
                              final ok = await controller.returnBorrowing(
                                borrowing.id,
                              );
                              if (!context.mounted) return;
                              _snack(
                                context,
                                ok
                                    ? l10n.wardrobeLendReturnSuccess
                                    : l10n.wardrobeLendReturnError,
                              );
                            },
                          ),
                          const SizedBox(height: HoomiSpacing.sm),
                        ],
                      ],
                    ],
                  ),
        },
      ),
    );
  }
}

class _LendingCard extends StatelessWidget {
  const _LendingCard({
    required this.lending,
    required this.isPendingReturn,
    required this.canManage,
    required this.onOpenItem,
    required this.onReturn,
  });

  final WardrobeLendingDetail lending;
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
    final now = DateTime.now();
    final overdue =
        lending.nextReminderAt != null && lending.nextReminderAt!.isBefore(now);

    return HoomiCard(
      onTap: onOpenItem,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            overdue ? Icons.warning_amber_outlined : Icons.swap_horiz_outlined,
            color: overdue ? colors.danger : colors.accent,
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (lending.nextReminderAt != null)
                  Text(
                    overdue
                        ? l10n.wardrobeLendingOverdueSince(
                            DateFormat.yMMMd(
                              locale,
                            ).format(lending.nextReminderAt!.toLocal()),
                          )
                        : l10n.wardrobeLendingDueOn(
                            DateFormat.yMMMd(
                              locale,
                            ).format(lending.nextReminderAt!.toLocal()),
                          ),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: overdue ? colors.danger : null,
                    ),
                  ),
                if (lending.conditionBefore != null)
                  Text(
                    l10n.wardrobeLendingConditionBeforeValue(
                      formatWardrobeEnumValue(lending.conditionBefore!),
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
              ],
            ),
          ),
          if (canManage)
            isPendingReturn
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : OutlinedButton(
                    onPressed: onReturn,
                    child: Text(l10n.wardrobeLendReturnAction),
                  ),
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
    final now = DateTime.now();
    final overdue = borrowing.dueBackAt.isBefore(now);

    return HoomiCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            overdue ? Icons.warning_amber_outlined : Icons.inventory_2_outlined,
            color: overdue ? colors.danger : colors.info,
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  borrowing.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.wardrobeBorrowingFromLabel(borrowing.lenderName),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
                Text(
                  overdue
                      ? l10n.wardrobeLendingOverdueSince(
                          DateFormat.yMMMd(locale).format(borrowing.dueBackAt),
                        )
                      : l10n.wardrobeLendingDueOn(
                          DateFormat.yMMMd(locale).format(borrowing.dueBackAt),
                        ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: overdue ? colors.danger : colors.inkSoft,
                    fontWeight: overdue ? FontWeight.w700 : null,
                  ),
                ),
              ],
            ),
          ),
          if (canManage)
            isPendingReturn
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : OutlinedButton(
                    onPressed: onReturn,
                    child: Text(l10n.wardrobeLendReturnAction),
                  ),
        ],
      ),
    );
  }
}

class _CreateBorrowingDialog extends StatefulWidget {
  const _CreateBorrowingDialog({required this.l10n});

  final AppLocalizations l10n;

  @override
  State<_CreateBorrowingDialog> createState() => _CreateBorrowingDialogState();
}

class _CreateBorrowingDialogState extends State<_CreateBorrowingDialog> {
  final _lenderNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _notesController = TextEditingController();
  DateTime? _dueBackAt;

  @override
  void dispose() {
    _lenderNameController.dispose();
    _descriptionController.dispose();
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
    if (picked != null) setState(() => _dueBackAt = picked);
  }

  bool get _canSubmit =>
      _lenderNameController.text.trim().isNotEmpty &&
      _descriptionController.text.trim().isNotEmpty &&
      _dueBackAt != null;

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    final locale = Localizations.localeOf(context).toString();
    return AlertDialog(
      title: Text(l10n.wardrobeBorrowingCreateAction),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _lenderNameController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l10n.wardrobeBorrowingLenderNameLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _descriptionController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l10n.wardrobeBorrowingDescriptionLabel,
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
                    dueBackAt: _dueBackAt!,
                    description: _descriptionController.text.trim(),
                    notes: _notesController.text.trim().isEmpty
                        ? null
                        : _notesController.text.trim(),
                  ),
                )
              : null,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
