import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/tag_groups_list_controller.dart';
import '../models/expenses_models.dart';

/// Top-level Tag Groups manager with drag-reorder + add/delete.
/// Phase 103 — UI-06.
class ExpensesTagGroupsScreen extends ConsumerWidget {
  const ExpensesTagGroupsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(tagGroupsListControllerProvider);

    Widget body;
    switch (state.status) {
      case TagGroupsListStatus.initial:
      case TagGroupsListStatus.loading:
        body = const LoadingView();
      case TagGroupsListStatus.error:
        body = ErrorView(
          message: l10n.expensesTagGroupsLoadError,
          onRetry: () =>
              ref.read(tagGroupsListControllerProvider.notifier).load(),
        );
      case TagGroupsListStatus.loaded:
        if (state.groups.isEmpty) {
          body = _TagGroupsEmptyState();
        } else {
          body = _TagGroupsList(
            groups: state.groups,
            tagCountFor: state.tagsForGroup,
          );
        }
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.expensesTagGroupsTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddTagGroupCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => _showCreateGroupSheet(context, ref),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: body),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _TagGroupsEmptyState extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.label_outline, size: 64, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.expensesTagGroupsEmpty,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesTagGroupsEmptyBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton(
              onPressed: () => _showCreateGroupSheet(context, ref),
              child: Text(l10n.expensesAddTagGroupCta),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Group List (drag-reorder) ────────────────────────────────────────────────

class _TagGroupsList extends ConsumerWidget {
  const _TagGroupsList({
    required this.groups,
    required this.tagCountFor,
  });

  final List<TagGroupOut> groups;
  final List<TagOut> Function(String groupId) tagCountFor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return ReorderableListView.builder(
      padding: const EdgeInsets.only(
        top: HoomiSpacing.sm,
        bottom: HoomiSpacing.xl2,
      ),
      buildDefaultDragHandles: false,
      itemCount: groups.length,
      onReorder: (oldIndex, newIndex) {
        ref
            .read(tagGroupsListControllerProvider.notifier)
            .reorder(oldIndex, newIndex);
      },
      itemBuilder: (context, i) {
        final group = groups[i];
        final count = tagCountFor(group.id).length;
        return _TagGroupRow(
          key: ValueKey(group.id),
          group: group,
          index: i,
          tagCount: count,
          tagCountLabel: l10n.expensesTagCount(count),
        );
      },
      proxyDecorator: (child, index, animation) => Material(
        elevation: 4,
        color: colors.surface,
        child: child,
      ),
    );
  }
}

// ─── Row ──────────────────────────────────────────────────────────────────────

class _TagGroupRow extends ConsumerWidget {
  const _TagGroupRow({
    super.key,
    required this.group,
    required this.index,
    required this.tagCount,
    required this.tagCountLabel,
  });

  final TagGroupOut group;
  final int index;
  final int tagCount;
  final String tagCountLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Semantics(
      label: '${group.name}, $tagCountLabel',
      button: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Icon(
                Icons.drag_handle,
                color: colors.inkMuted,
                size: 24,
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: InkWell(
                onTap: () => context.push(
                  Routes.expensesTagGroupDetail_(groupId: group.id),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        group.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: colors.ink,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        tagCountLabel,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.expensesDeleteTagGroupConfirm,
              icon: Icon(Icons.delete_outline, color: colors.danger, size: 22),
              onPressed: () => _confirmDelete(context, ref),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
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
      await ref
          .read(tagGroupsListControllerProvider.notifier)
          .delete(group.id);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.expensesTagGroupSaveError)),
        );
      }
    }
  }
}

// ─── Create Group Sheet ───────────────────────────────────────────────────────

Future<void> _showCreateGroupSheet(
  BuildContext context,
  WidgetRef ref,
) async {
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
            Text(
              l10n.expensesAddTagGroupCta,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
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
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    ),
  );
  controller.dispose();
}