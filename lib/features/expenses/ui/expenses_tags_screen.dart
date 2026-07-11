import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../models/expenses_models.dart';

/// Tags manager scoped to one group (or orphan tags if [groupId] is null).
/// Phase 103 — UI-06.
class ExpensesTagsScreen extends ConsumerWidget {
  const ExpensesTagsScreen({super.key, this.groupId});

  final String? groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(tagsListControllerProvider(groupId));

    String title;
    if (groupId != null) {
      final groups = ref.watch(tagGroupsListControllerProvider).groups;
      final group = groups.where((g) => g.id == groupId).firstOrNull;
      title = group?.name ?? l10n.expensesTagsTitle;
    } else {
      title = l10n.expensesTagsTitle;
    }

    Widget body;
    switch (state.status) {
      case TagsListStatus.initial:
      case TagsListStatus.loading:
        body = const LoadingView();
      case TagsListStatus.error:
        body = ErrorView(
          message: l10n.expensesTagsLoadError,
          onRetry: () =>
              ref.read(tagsListControllerProvider(groupId).notifier).load(),
        );
      case TagsListStatus.loaded:
        if (state.tags.isEmpty) {
          body = _TagsEmptyState(groupId: groupId);
        } else {
          body = _TagsList(tags: state.tags, groupId: groupId);
        }
    }

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddTagCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () =>
                _showCreateTagSheet(context, ref, groupId: groupId),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: body),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _TagsEmptyState extends ConsumerWidget {
  const _TagsEmptyState({required this.groupId});

  final String? groupId;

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
            Icon(Icons.tag, size: 64, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.expensesTagsEmpty,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesTagsEmptyBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton(
onPressed: () => _showCreateTagSheet(context, ref, groupId: groupId),
              child: Text(l10n.expensesAddTagCta),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Tag List (drag-reorder) ──────────────────────────────────────────────────

class _TagsList extends ConsumerWidget {
  const _TagsList({required this.tags, required this.groupId});

  final List<TagOut> tags;
  final String? groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return ReorderableListView.builder(
      padding: const EdgeInsets.only(
        top: HoomiSpacing.sm,
        bottom: HoomiSpacing.xl2,
      ),
      buildDefaultDragHandles: false,
      itemCount: tags.length,
      onReorder: (oldIndex, newIndex) {
        ref
            .read(tagsListControllerProvider(groupId).notifier)
            .reorder(oldIndex, newIndex);
      },
      itemBuilder: (context, i) {
        final tag = tags[i];
        return _TagRow(
          key: ValueKey(tag.id),
          tag: tag,
          index: i,
          groupId: groupId,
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

class _TagRow extends ConsumerWidget {
  const _TagRow({
    super.key,
    required this.tag,
    required this.index,
    required this.groupId,
  });

  final TagOut tag;
  final int index;
  final String? groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final hex = tag.color.replaceFirst('#', '').padLeft(6, '0');
    final color = Color(int.parse('FF$hex', radix: 16));

    return Semantics(
      label: '${tag.name}, color ${tag.color}',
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
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Text(
                  tag.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.expensesDeleteTagConfirm,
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
              l10n.expensesDeleteTagTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: colors.danger),
                onPressed: () => Navigator.pop(sheetCtx, true),
                child: Text(l10n.expensesDeleteTagConfirm),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(sheetCtx, false),
              child: Text(l10n.expensesDeleteTagCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
    if (ok != true) return;
    try {
      await ref
          .read(tagsListControllerProvider(groupId).notifier)
          .delete(tag.id);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.expensesTagSaveError)),
        );
      }
    }
  }
}

// ─── Create Tag Sheet ─────────────────────────────────────────────────────────

const _kPalette = <String>[
  '#F44336', '#E91E63', '#9C27B0', '#673AB7',
  '#3F51B5', '#2196F3', '#03A9F4', '#00BCD4',
  '#009688', '#4CAF50', '#8BC34A', '#CDDC39',
  '#FFEB3B', '#FFC107', '#FF9800', '#FF5722',
  '#795548', '#9E9E9E', '#607D8B', '#000000',
];

Future<void> _showCreateTagSheet(
  BuildContext context,
  WidgetRef ref, {
  required String? groupId,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final controller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final colors = Theme.of(context).extension<HoomiColors>()!;
  var selectedColor = _kPalette.first;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusLg),
      ),
    ),
    builder: (sheetCtx) => StatefulBuilder(
      builder: (sheetCtx, setSheetState) => Padding(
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
                l10n.expensesAddTagCta,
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
                  labelText: l10n.expensesTagNameLabel,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.expensesTagNameRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesTagColorLabel,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.sm,
                runSpacing: HoomiSpacing.sm,
                children: [
                  for (final hex in _kPalette)
                    GestureDetector(
                      onTap: () => setSheetState(() {
                        selectedColor = hex;
                      }),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Color(
                            int.parse('FF${hex.substring(1)}', radix: 16),
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selectedColor == hex
                                ? colors.ink
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;
                  try {
                    await ref
                        .read(tagsListControllerProvider(groupId).notifier)
                        .create(
                          name: controller.text.trim(),
                          color: selectedColor,
                        );
                    if (sheetCtx.mounted) Navigator.pop(sheetCtx);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.expensesTagSaved)),
                      );
                    }
                  } catch (_) {
                    if (sheetCtx.mounted) {
                      ScaffoldMessenger.of(sheetCtx).showSnackBar(
                        SnackBar(content: Text(l10n.expensesTagSaveError)),
                      );
                    }
                  }
                },
                child: Text(l10n.expensesAddTagCta),
              ),
              const SizedBox(height: HoomiSpacing.lg),
            ],
          ),
        ),
      ),
    ),
  );
  controller.dispose();
}