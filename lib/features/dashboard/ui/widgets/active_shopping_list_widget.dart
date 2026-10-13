import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shopping/data/shopping_list_preview_provider.dart';
import '../../../shopping/data/shopping_lists_controller.dart';
import '../../../shopping/data/shopping_repository.dart';
import '../../../shopping/models/shopping_models.dart';
import '../../../shopping/ui/widgets/shopping_ui_helpers.dart';
import 'dashboard_module_card.dart';

/// The first active (non-template) shopping list: progress, a preview of its
/// items that can be checked off in place, and a quick-add field.
class ActiveShoppingListWidget extends ConsumerWidget {
  const ActiveShoppingListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(shoppingListsControllerProvider);

    // Never silently fall back to a completed/archived list or a template.
    final active = state.items
        .where((l) => l.status == ShoppingListStatus.active && !l.isTemplate)
        .toList(growable: false);

    final Widget body;
    if (active.isNotEmpty) {
      final list = active.first;
      // Keyed by list so optimistic state never leaks to another list.
      body = _ActiveListBody(key: ValueKey(list.id), list: list);
    } else if (state.status == ShoppingListsStatus.initial ||
        state.status == ShoppingListsStatus.loading) {
      body = const DashboardCardLoading();
    } else if (state.status == ShoppingListsStatus.failure) {
      body = HoomiInlineErrorBanner(
        message: l10n.shoppingListsLoadFailure,
        retryLabel: l10n.commonRetry,
        onRetry: () =>
            ref.read(shoppingListsControllerProvider.notifier).retry(),
      );
    } else {
      body = DashboardCardMessage(
        icon: Icons.shopping_cart_outlined,
        message: l10n.dashboardNoActiveShoppingList,
        actionLabel: l10n.shoppingListNew,
        onAction: () => context.push(Routes.shoppingNew_),
      );
    }

    return DashboardModuleCard(
      icon: Icons.shopping_cart_outlined,
      title: l10n.shoppingListsTitle,
      actionLabel: l10n.dashboardSeeAll,
      onAction: () => context.go(Routes.shoppingRoot_),
      child: body,
    );
  }
}

class _ActiveListBody extends ConsumerStatefulWidget {
  const _ActiveListBody({super.key, required this.list});

  final ShoppingListOut list;

  @override
  ConsumerState<_ActiveListBody> createState() => _ActiveListBodyState();
}

class _ActiveListBodyState extends ConsumerState<_ActiveListBody> {
  static const _maxPreview = 5;

  final _quickAdd = TextEditingController();

  /// Optimistic checked state per item id, shown until the server answers.
  final Map<String, bool> _optimistic = <String, bool>{};
  final Set<String> _busy = <String>{};
  bool _adding = false;

  String get _listId => widget.list.id;

  @override
  void didUpdateWidget(covariant _ActiveListBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The list summary refreshes on shopping WS events; the item preview
    // does not, so reload it when the summary shows the list changed.
    final before = oldWidget.list;
    final after = widget.list;
    if (before.itemCount != after.itemCount ||
        before.checkedCount != after.checkedCount ||
        before.updatedAt != after.updatedAt) {
      ref.invalidate(shoppingListPreviewProvider(_listId));
    }
  }

  @override
  void dispose() {
    _quickAdd.dispose();
    super.dispose();
  }

  void _reloadFromServer() {
    ref.invalidate(shoppingListPreviewProvider(_listId));
    unawaited(ref.read(shoppingListsControllerProvider.notifier).refresh());
  }

  void _showError(String message) {
    ScaffoldMessenger.maybeOf(
      context,
    )?.showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _toggle(ShoppingItemOut item) async {
    if (_busy.contains(item.id)) return;
    final l10n = AppLocalizations.of(context)!;
    final next = !(_optimistic[item.id] ?? item.checked);
    setState(() {
      _busy.add(item.id);
      _optimistic[item.id] = next;
    });
    try {
      // The repository is called directly: the detail controller is an
      // autoDispose family that nothing on the dashboard listens to, so it
      // was disposed (cancelling the request) before the toggle finished.
      // Explicit state (D7): a stale preview must not flip it back.
      await ref
          .read(shoppingRepositoryProvider)
          .toggleItem(_listId, item.id, checked: next);
      if (!mounted) return;
      _reloadFromServer();
    } catch (_) {
      if (!mounted) return;
      setState(() => _optimistic.remove(item.id));
      _showError(l10n.shoppingItemToggleFailure);
    } finally {
      if (mounted) setState(() => _busy.remove(item.id));
    }
  }

  Future<void> _add() async {
    final name = _quickAdd.text.trim();
    if (name.isEmpty || _adding) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _adding = true);
    try {
      await ref
          .read(shoppingRepositoryProvider)
          .addItem(
            _listId,
            ShoppingItemCreate(
              name: name,
              quantity: 1,
              unit: PantryUnit.piece.toJson(),
            ),
          );
      if (!mounted) return;
      _quickAdd.clear();
      _reloadFromServer();
    } catch (_) {
      // Keep the typed text so the user can retry.
      if (mounted) _showError(l10n.shoppingItemAddFailure);
    } finally {
      if (mounted) setState(() => _adding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final list = widget.list;

    // Fresh server data supersedes the optimistic overrides that are settled.
    ref.listen(shoppingListPreviewProvider(_listId), (_, next) {
      if (next.hasValue && !next.isLoading && _optimistic.isNotEmpty) {
        setState(() => _optimistic.removeWhere((id, _) => !_busy.contains(id)));
      }
    });
    final preview = ref.watch(shoppingListPreviewProvider(_listId));
    final items = preview.valueOrNull ?? const <ShoppingItemOut>[];

    // Reflect pending toggles in the counts right away.
    var checkedCount = list.checkedCount;
    for (final item in items) {
      final override = _optimistic[item.id];
      if (override != null && override != item.checked) {
        checkedCount += override ? 1 : -1;
      }
    }
    final total = list.itemCount;
    checkedCount = checkedCount.clamp(0, total);
    final progress = total == 0 ? 0.0 : checkedCount / total;
    final progressLabel = l10n.dashboardShoppingProgress(checkedCount, total);
    final percent = NumberFormat.percentPattern(locale).format(progress);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          label: '${l10n.semanticsOpenActiveShoppingList}: ${list.name}',
          excludeSemantics: true,
          child: InkWell(
            onTap: () => context.push(Routes.shoppingListDetail_(id: list.id)),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      list.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Icon(Icons.chevron_right, color: colors.inkMuted),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Semantics(
          label: progressLabel,
          value: percent,
          excludeSemantics: true,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation<Color>(colors.accent),
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        ExcludeSemantics(
          child: Row(
            children: [
              Expanded(
                child: Text(
                  progressLabel,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Text(
                percent,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        preview.when(
          skipLoadingOnRefresh: true,
          skipLoadingOnReload: true,
          loading: () => const Padding(
            padding: EdgeInsetsDirectional.symmetric(vertical: HoomiSpacing.sm),
            child: LinearProgressIndicator(minHeight: 2),
          ),
          error: (_, _) => HoomiInlineErrorBanner(
            message: l10n.analyticsSectionError,
            retryLabel: l10n.commonRetry,
            onRetry: () => ref.invalidate(shoppingListPreviewProvider(_listId)),
          ),
          data: (items) {
            if (items.isEmpty) {
              return Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: HoomiSpacing.sm,
                ),
                child: Text(
                  l10n.shoppingListEmpty,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final item in items.take(_maxPreview))
                  _PreviewRow(
                    item: item,
                    checked: _optimistic[item.id] ?? item.checked,
                    busy: _busy.contains(item.id),
                    onToggle: () => _toggle(item),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _quickAdd,
                enabled: !_adding,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: l10n.dashboardShoppingQuickAddHint,
                ),
                onSubmitted: (_) => _add(),
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            IconButton(
              icon: _adding
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add),
              color: colors.accent,
              onPressed: _adding ? null : _add,
              tooltip: l10n.shoppingAddItemTooltip,
            ),
          ],
        ),
      ],
    );
  }
}

class _PreviewRow extends StatelessWidget {
  const _PreviewRow({
    required this.item,
    required this.checked,
    required this.busy,
    required this.onToggle,
  });

  final ShoppingItemOut item;
  final bool checked;
  final bool busy;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      controlAffinity: ListTileControlAffinity.leading,
      activeColor: colors.accent,
      value: checked,
      onChanged: busy ? null : (_) => onToggle(),
      title: Text(
        item.name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodyMedium?.copyWith(
          decoration: checked ? TextDecoration.lineThrough : null,
          color: checked ? colors.inkMuted : null,
        ),
      ),
      subtitle: item.quantity > 0
          ? Text(
              shoppingQuantityLabel(l10n, item.quantity, item.unit),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            )
          : null,
    );
  }
}
