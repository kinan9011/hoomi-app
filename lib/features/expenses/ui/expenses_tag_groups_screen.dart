import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/tag_groups_list_controller.dart';
import '../models/expenses_models.dart';

/// Top-level Tag Groups manager with drag-reorder + add/delete.
/// Phase 103 — UI-06.
class ExpensesTagGroupsScreen extends ConsumerWidget {
  const ExpensesTagGroupsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(tagGroupsListControllerProvider);

    Widget sliverBody;
    switch (state.status) {
      case TagGroupsListStatus.initial:
      case TagGroupsListStatus.loading:
        sliverBody = const SliverFillRemaining(child: LoadingView());
      case TagGroupsListStatus.error:
        sliverBody = SliverFillRemaining(
          child: ErrorView(
            message: l10n.expensesTagGroupsLoadError,
            onRetry: () =>
                ref.read(tagGroupsListControllerProvider.notifier).load(),
          ),
        );
      case TagGroupsListStatus.loaded:
        if (state.groups.isEmpty) {
          sliverBody = SliverFillRemaining(
            hasScrollBody: false,
            child: _TagGroupsEmptyState(),
          );
        } else {
          sliverBody = _TagGroupsList(
            groups: state.groups,
            tagCountFor: state.tagsForGroup,
          );
        }
    }

    return Scaffold(
      appBar: showAppBar ? AppBar(title: Text(l10n.expensesTagGroupsTitle)) : null,
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddTagGroupCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => _showCreateGroupSheet(context, ref),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        top: !showAppBar,
        child: HoomiOneUiResponsiveContent(
          child: CustomScrollView(
            slivers: [
              if (!showAppBar)
                SliverToBoxAdapter(
                  child: HoomiOneUiViewingHeader(
                    title: l10n.expensesTagGroupsTitle,
                    subtitle: '',
                  ),
                ),
              sliverBody,
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _TagGroupsEmptyState extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return EmptyStateView(
      icon: Icons.label_outline,
      title: l10n.expensesTagGroupsEmpty,
      subtitle: l10n.expensesTagGroupsEmptyBody,
      action: FilledButton(
        onPressed: () => _showCreateGroupSheet(context, ref),
        child: Text(l10n.expensesAddTagGroupCta),
      ),
    );
  }
}

// ─── Group List (drag-reorder) ────────────────────────────────────────────────

class _TagGroupsList extends ConsumerWidget {
  const _TagGroupsList({required this.groups, required this.tagCountFor});

  final List<TagGroupOut> groups;
  final List<TagOut> Function(String groupId) tagCountFor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return SliverReorderableList(
      itemCount: groups.length,
      onReorder: (oldIndex, newIndex) {
        ref
            .read(tagGroupsListControllerProvider.notifier)
            .reorder(oldIndex, newIndex);
      },
      itemBuilder: (context, i) {
        final group = groups[i];
        final tags = tagCountFor(group.id);
        final count = tags.length;
        return ReorderableDelayedDragStartListener(
          key: ValueKey(group.id),
          index: i,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
              vertical: HoomiSpacing.xs,
            ),
            child: HoomiOneUiInteractionBlock(
              padding: EdgeInsets.zero,
              child: ExpansionTile(
                title: Text(
                  group.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                subtitle: Text(
                  l10n.expensesTagCount(count),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: colors.inkMuted,
                  ),
                ),
                leading: Icon(Icons.drag_handle, color: colors.inkMuted),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.add, color: colors.accent),
                      onPressed: () => context.push(
                        Routes.expensesTagGroupDetail_(groupId: group.id),
                      ), // We simulate adding a tag to this group by navigating to its detail screen
                    ),
                    IconButton(
                      tooltip: l10n.expensesDeleteTagGroupConfirm,
                      icon: Icon(Icons.delete_outline, color: colors.danger),
                      onPressed: () => _confirmDelete(context, ref, group),
                    ),
                  ],
                ),
                children: [
                  if (tags.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      child: Text(
                        'No tags in this group.',
                        style: TextStyle(color: colors.inkMuted),
                      ),
                    )
                  else
                    ...tags.map((tag) => ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: HoomiSpacing.lg,
                          ),
                          leading: Icon(Icons.label, color: colors.inkMuted),
                          title: Text(tag.name),
                        )),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, TagGroupOut group) async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (sheetCtx) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.expensesDeleteTagGroupTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesDeleteTagGroupBody,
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
                onPressed: () => Navigator.pop(sheetCtx, true),
                child: Text(l10n.expensesDeleteTagGroupConfirm),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(sheetCtx, false),
              child: Text(l10n.expensesDeleteTagGroupCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(tagGroupsListControllerProvider.notifier).delete(group.id);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesTagGroupSaveError)));
      }
    }
  }
}

// ─── Create Group Sheet ───────────────────────────────────────────────────────

Future<void> _showCreateGroupSheet(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context)!;
  final controller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final colors = Theme.of(context).extension<HoomiColors>()!;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusLg),
      ),
    ),
    builder: (sheetCtx) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        left: HoomiSpacing.lg,
        right: HoomiSpacing.lg,
        top: HoomiSpacing.lg,
      ),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(Icons.add_circle_outline, size: 48, color: colors.accent),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.expensesAddTagGroupCta,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.lg),
            TextFormField(
              controller: controller,
              autofocus: true,
              decoration: InputDecoration(
                labelText: l10n.expensesTagGroupNameLabel,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.expensesTagGroupNameRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                try {
                  await ref
                      .read(tagGroupsListControllerProvider.notifier)
                      .create(controller.text.trim());
                  if (sheetCtx.mounted) Navigator.pop(sheetCtx);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.expensesTagGroupSaved)),
                    );
                  }
                } catch (_) {
                  if (sheetCtx.mounted) {
                    ScaffoldMessenger.of(sheetCtx).showSnackBar(
                      SnackBar(content: Text(l10n.expensesTagGroupSaveError)),
                    );
                  }
                }
              },
              child: Text(l10n.expensesAddTagGroupCta),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(sheetCtx),
              child: Text(l10n.expensesDeleteTagGroupCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    ),
  );
  controller.dispose();
}
