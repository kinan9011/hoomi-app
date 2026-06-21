import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/event_list_controller.dart';
import '../models/expenses_models.dart';

/// Finance event list screen — shows all events with totalSpend subtitle.
class ExpensesEventListScreen extends ConsumerWidget {
  const ExpensesEventListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(eventListControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesEventTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesEventAddTitle,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(AppRoutes.eventCreate()),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: _EventListBody(state: state)),
    );
  }
}

// ─── Body ──────────────────────────────────────────────────────────────────────

class _EventListBody extends ConsumerWidget {
  const _EventListBody({required this.state});

  final EventListState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    switch (state.status) {
      case EventListStatus.initial:
      case EventListStatus.loading:
        return const LoadingView();
      case EventListStatus.error:
        return ErrorView(
          message: l10n.expensesEventListLoadError,
          onRetry: () => ref.read(eventListControllerProvider.notifier).load(),
        );
      case EventListStatus.loaded:
        if (state.events.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.event_note_outlined,
                    size: 64,
                    color: colors.inkMuted,
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  Text(
                    l10n.expensesEventListEmpty,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    l10n.expensesEventListEmptyBody,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: colors.inkMuted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.only(
            top: HoomiSpacing.sm,
            bottom: HoomiSpacing.xl2,
          ),
          itemCount: state.events.length,
          separatorBuilder: (ctx, idx) => Divider(color: colors.hairlineSoft),
          itemBuilder: (ctx, i) => _EventTile(event: state.events[i]),
        );
    }
  }
}

// ─── Tile ──────────────────────────────────────────────────────────────────────

class _EventTile extends ConsumerWidget {
  const _EventTile({required this.event});

  final FinanceEventOut event;

  String _formatDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    String subtitle =
        '${l10n.expensesEventTotalSpendLabel}: '
        '${event.totalSpend.toStringAsFixed(2)}';
    if (event.startDate != null && event.endDate != null) {
      subtitle +=
          '\n${_formatDate(event.startDate!)} – ${_formatDate(event.endDate!)}';
    } else if (event.startDate != null) {
      subtitle +=
          '\n${l10n.expensesEventStartDateLabel}: '
          '${_formatDate(event.startDate!)}';
    }

    return ListTile(
      title: Text(
        event.name,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: colors.ink,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 13, color: colors.inkMuted),
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push(AppRoutes.eventDetail(event.id)),
      onLongPress: () => _showDeleteSheet(context, ref, l10n, colors),
    );
  }

  void _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.expensesEventDeleteTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesEventDeleteBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: colors.danger),
                onPressed: () async {
                  Navigator.pop(context);
                  await ref
                      .read(eventListControllerProvider.notifier)
                      .delete(event.id);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.expensesEventDeletedSuccess)),
                  );
                },
                child: Text(l10n.expensesEventDeleteConfirm),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }
}
