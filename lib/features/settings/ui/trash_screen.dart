import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/trash_controller.dart';

class TrashScreen extends ConsumerWidget {
  const TrashScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(trashControllerProvider);
    final notifier = ref.read(trashControllerProvider.notifier);

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(title: Text(l10n.trashTitle)),
      floatingActionButton: state.data.maybeWhen(
        data: (items) => items.isEmpty
            ? null
            : FloatingActionButton.extended(
                onPressed: state.isSubmitting
                    ? null
                    : () => _onRestoreAll(context, ref, l10n),
                icon: const Icon(Icons.restore),
                label: Text(l10n.trashRestoreAll),
              ),
        orElse: () => null,
      ),
      body: RefreshIndicator(
        onRefresh: () async => notifier.load(),
        child: state.data.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(
            message: l10n.trashLoadError,
            retryLabel: l10n.trashRetry,
            onRetry: () => notifier.load(),
          ),
          data: (items) {
            if (items.isEmpty) {
              return EmptyStateView(
                icon: Icons.delete_outline,
                title: l10n.trashEmpty,
                subtitle: l10n.trashEmptyHint,
              );
            }
            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // When optional app bar support is enabled, hide this page header so the
                      // title and navigation action remain single-source.
                      HoomiOneUiViewingHeader(
                        title: l10n.trashTitle,
                        subtitle: l10n.trashEmptyHint,
                      ),
                      if (state.sectionError != null) ...[
                        HoomiInlineErrorBanner(
                          message: l10n.settingsActionError,
                          retryLabel: l10n.retry,
                          onRetry: () => notifier.load(),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                      ],
                    ],
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.only(bottom: 80),
                  sliver: SliverList.separated(
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final item = items[i];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          _iconForType(item.type),
                          color: colorScheme.onSurfaceVariant,
                        ),
                        title: Text(
                          item.name,
                          style: HoomiOneUi.mainList(context),
                        ),
                        subtitle: Text(
                          item.locationName ?? _formatDate(item.deletedAt),
                          style: HoomiOneUi.subList(
                            context,
                          )?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                        trailing: state.isSubmitting
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : IconButton(
                                icon: const Icon(Icons.restore),
                                tooltip: l10n.trashRestore,
                                onPressed: () =>
                                    _onRestore(context, ref, l10n, item.id),
                              ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      final colors = Theme.of(
                        context,
                      ).extension<HoomiColors>()!;
                      return Divider(height: 1, color: colors.hairlineSoft);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'location':
        return Icons.location_on;
      default:
        return Icons.inventory_2;
    }
  }

  String _formatDate(DateTime dt) {
    return DateFormat('MMM d, y').format(dt);
  }

  Future<void> _onRestore(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String id,
  ) async {
    await ref.read(trashControllerProvider.notifier).restoreItem(id);
    if (!context.mounted) return;
    final state = ref.read(trashControllerProvider);
    if (state.sectionError == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.trashRestoreSuccess)));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.trashRestoreError)));
    }
  }

  Future<void> _onRestoreAll(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.trashRestoreAllConfirmTitle),
        content: Text(l10n.trashRestoreAllConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.trashRestoreAllConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    await ref.read(trashControllerProvider.notifier).restoreAll();
    if (!context.mounted) return;
    final state = ref.read(trashControllerProvider);
    if (state.sectionError == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.trashRestoreSuccess)));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.trashRestoreError)));
    }
  }
}
