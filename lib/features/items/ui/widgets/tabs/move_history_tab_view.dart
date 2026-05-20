import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/move_history_tab_controller.dart';

class MoveHistoryTabView extends ConsumerStatefulWidget {
  const MoveHistoryTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<MoveHistoryTabView> createState() => _MoveHistoryTabViewState();
}

class _MoveHistoryTabViewState extends ConsumerState<MoveHistoryTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(itemMoveHistoryProvider(widget.itemId).notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // required for AutomaticKeepAliveClientMixin

    final state = ref.watch(itemMoveHistoryProvider(widget.itemId));
    final controller =
        ref.read(itemMoveHistoryProvider(widget.itemId).notifier);
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();

    // Loading (initial, no data)
    if (state.status == MoveHistoryTabStatus.loading && state.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    // Error (no data)
    if (state.status == MoveHistoryTabStatus.failure && state.items.isEmpty) {
      return Center(
        child: ErrorView(
          message: l10n.moveHistoryLoadError,
          onRetry: controller.load,
          retryLabel: l10n.moveHistoryReloadAction,
        ),
      );
    }

    // Empty (loaded but no items)
    if (state.items.isEmpty && state.status == MoveHistoryTabStatus.loaded) {
      return Center(
        child: EmptyStateView(
          icon: Icons.swap_horiz_outlined,
          title: l10n.moveHistoryEmpty,
        ),
      );
    }

    // List with load-more footer
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      itemCount: state.items.length + 1,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        if (index < state.items.length) {
          final event = state.items[index];
          final from =
              event.fromLocation?.name ?? l10n.moveHistoryUnknownLocation;
          final to = event.toLocation.name;
          final ts = DateFormat.yMd(locale).add_jm().format(event.movedAt);
          return ListTile(
            leading: const Icon(Icons.arrow_forward, size: 20),
            title: Text('$from → $to'),
            subtitle: Text(ts),
          );
        }
        // Footer slot
        if (!state.hasMore) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
          child: Column(
            children: [
              if (state.isLoadingMore)
                const LinearProgressIndicator()
              else
                FilledButton.tonal(
                  onPressed: controller.loadMore,
                  child: Text(l10n.moveHistoryLoadMore),
                ),
            ],
          ),
        );
      },
    );
  }
}
