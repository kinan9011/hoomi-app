import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/item_tab_permissions.dart';
import '../../../data/lending_tab_controller.dart';
import '../../../models/item_models.dart';
import '../lending_record_tile.dart';
import 'item_section_states.dart';

/// Active loans first (newest lend date first), then returned ones (most
/// recently returned first).
List<LendingRecord> sortLendingRecords(Iterable<LendingRecord> records) {
  int newestFirst(DateTime? a, DateTime? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return b.compareTo(a);
  }

  final active = records.where((r) => !r.isReturned).toList()
    ..sort((a, b) => newestFirst(a.lentDate, b.lentDate));
  final returned = records.where((r) => r.isReturned).toList()
    ..sort((a, b) => newestFirst(a.returnedDate, b.returnedDate));
  return [...active, ...returned];
}

/// Lending section of the item detail page and the lending screen (was a
/// tab): "Active" and "History" groups plus "Lend Item" while nothing is
/// lent out. [showTitle] is off on the lending screen, whose top bar names
/// it.
class LendingTabView extends ConsumerStatefulWidget {
  const LendingTabView({
    super.key,
    required this.itemId,
    this.showTitle = true,
  });

  final String itemId;
  final bool showTitle;

  @override
  ConsumerState<LendingTabView> createState() => _LendingTabViewState();
}

class _LendingTabViewState extends ConsumerState<LendingTabView> {
  @override
  void initState() {
    super.initState();
    // The detail page may already have loaded it (for its banner).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !ref.read(itemTabPermissionsProvider('lending')).view) {
        return;
      }
      final provider = lendingTabControllerProvider(widget.itemId);
      if (ref.read(provider).status == LendingTabStatus.initial) {
        ref.read(provider.notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(lendingTabControllerProvider(widget.itemId));
    final controller = ref.read(
      lendingTabControllerProvider(widget.itemId).notifier,
    );
    final perms = ref.watch(itemTabPermissionsProvider('lending'));
    final records = sortLendingRecords(state.records);
    final active = records.where((r) => !r.isReturned).toList();
    final history = records.where((r) => r.isReturned).toList();
    final loaded =
        state.status == LendingTabStatus.loaded || records.isNotEmpty;
    // One open loan at a time: a second one is a 409 `already_lent`.
    // Lending changes the item: also needs `items:edit` (Review Focus 4).
    final canLend =
        ref.watch(canEditItemProvider) &&
        perms.view &&
        perms.create &&
        loaded &&
        active.isEmpty;

    final children = <Widget>[
      if (widget.showTitle) SecTitle(title: l10n.tabLending),
    ];
    // The lending routes need `lending:view` (a 403 otherwise).
    if (!perms.view) {
      children.add(
        ItemSectionNotice(
          icon: Icons.lock_outline_rounded,
          title: l10n.itemsTabNoPermission,
        ),
      );
    } else if ((state.status == LendingTabStatus.loading ||
            state.status == LendingTabStatus.initial) &&
        records.isEmpty) {
      children.add(const ItemSectionLoading());
    } else if (state.status == LendingTabStatus.failure && records.isEmpty) {
      children.add(
        ItemSectionNotice(
          icon: Icons.error_outline_rounded,
          title: l10n.lendingLoadError,
          actionLabel: l10n.lendingReloadAction,
          onAction: controller.load,
        ),
      );
    } else {
      Widget group(String label, List<LendingRecord> list, String empty) =>
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 4, 8),
                child: Text(
                  label,
                  style: hText(context, 15, weight: FontWeight.w800),
                ),
              ),
              if (list.isEmpty)
                GlassCard(
                  child: Text(
                    empty,
                    style: hText(context, 14.5, color: context.glass.inkSoft),
                  ),
                )
              else
                GlassList(
                  children: [
                    for (final record in list)
                      LendingRecordItem(itemId: widget.itemId, record: record),
                  ],
                ),
            ],
          );
      if (records.isEmpty) {
        children.add(
          ItemSectionNotice(
            icon: Icons.handshake_outlined,
            title: l10n.lendingEmptyTitle,
            subtitle: l10n.lendingEmptyBody,
          ),
        );
      } else {
        children
          ..add(
            group(l10n.lendingSectionActive, active, l10n.lendingNoActiveLoans),
          )
          ..add(const SizedBox(height: 10))
          ..add(
            group(l10n.lendingSectionHistory, history, l10n.lendingNoHistory),
          );
      }
    }
    if (canLend) {
      children.add(
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: HButton.tonal(
            icon: Icons.handshake_rounded,
            label: l10n.lendingLendAction,
            full: true,
            onPressed: () => showLendItemSheet(context, widget.itemId),
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}
