import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../models/expenses_models.dart';

/// Tags manager scoped to one group (or orphan tags if [groupId] is null).
/// Phase 103 — UI-06.
class ExpensesTagsScreen extends ConsumerWidget {
  const ExpensesTagsScreen({super.key, this.groupId, this.showAppBar = false});

  final String? groupId;
  final bool showAppBar;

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

    Widget sliverBody;
    switch (state.status) {
      case TagsListStatus.initial:
      case TagsListStatus.loading:
        sliverBody = const SliverFillRemaining(child: LoadingView());
      case TagsListStatus.error:
        sliverBody = SliverFillRemaining(
          child: ErrorView(
            message: l10n.expensesTagsLoadError,
            onRetry: () =>
                ref.read(tagsListControllerProvider(groupId).notifier).load(),
          ),
        );
      case TagsListStatus.loaded:
        if (state.tags.isEmpty) {
          sliverBody = SliverFillRemaining(
            hasScrollBody: false,
            child: _TagsEmptyState(groupId: groupId),
          );
        } else {
          sliverBody = _TagsList(tags: state.tags, groupId: groupId);
        }
    }

    return Scaffold(
      appBar: showAppBar ? AppBar(title: Text(title)) : null,
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddTagCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => _showCreateTagSheet(context, ref, groupId: groupId),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        top: !showAppBar,
        child: HoomiOneUiResponsiveContent(
          child: CustomScrollView(
            slivers: [
              if (!showAppBar)
                SliverToBoxAdapter(
                  child: HoomiOneUiViewingHeader(title: title, subtitle: ''),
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

class _TagsEmptyState extends ConsumerWidget {
  const _TagsEmptyState({required this.groupId});

  final String? groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return EmptyStateView(
      icon: Icons.tag,
      title: l10n.expensesTagsEmpty,
      subtitle: l10n.expensesTagsEmptyBody,
      action: FilledButton(
        onPressed: () => _showCreateTagSheet(context, ref, groupId: groupId),
        child: Text(l10n.expensesAddTagCta),
      ),
    );
  }
}

// ─── Tag List ─────────────────────────────────────────────────────────────────

class _TagsList extends ConsumerWidget {
  const _TagsList({required this.tags, required this.groupId});

  final List<TagOut> tags;
  final String? groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiOneUi.minimumSideMargin,
        vertical: HoomiSpacing.md,
      ),
      sliver: SliverToBoxAdapter(
        child: HoomiOneUiInteractionBlock(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: tags
                .map((tag) => _TagChip(tag: tag, groupId: groupId))
                .toList(),
          ),
        ),
      ),
    );
  }
}

// ─── Tag Chip ─────────────────────────────────────────────────────────────────

class _TagChip extends ConsumerWidget {
  const _TagChip({required this.tag, required this.groupId});

  final TagOut tag;
  final String? groupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final hex = tag.color.replaceFirst('#', '').padLeft(6, '0');
    final color = Color(int.parse('FF$hex', radix: 16));

    return Chip(
      avatar: CircleAvatar(backgroundColor: color, radius: 8),
      label: Text(tag.name),
      deleteIcon: Icon(Icons.close, size: 18, color: colors.inkMuted),
      onDeleted: () => _confirmDelete(context, ref),
      backgroundColor: colors.surfaceAlt,
      side: BorderSide.none,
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
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesTagSaveError)));
      }
    }
  }
}

// ─── Create Tag Sheet ─────────────────────────────────────────────────────────

const _kPalette = <String>[
  '#F44336',
  '#E91E63',
  '#9C27B0',
  '#673AB7',
  '#3F51B5',
  '#2196F3',
  '#03A9F4',
  '#00BCD4',
  '#009688',
  '#4CAF50',
  '#8BC34A',
  '#CDDC39',
  '#FFEB3B',
  '#FFC107',
  '#FF9800',
  '#FF5722',
  '#795548',
  '#9E9E9E',
  '#607D8B',
  '#000000',
];

Future<void> _showCreateTagSheet(
  BuildContext context,
  WidgetRef ref, {
  required String? groupId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusLg),
      ),
    ),
    builder: (_) => _CreateTagSheet(groupId: groupId),
  );
}

class _CreateTagSheet extends ConsumerStatefulWidget {
  const _CreateTagSheet({required this.groupId});

  final String? groupId;

  @override
  ConsumerState<_CreateTagSheet> createState() => _CreateTagSheetState();
}

class _CreateTagSheetState extends ConsumerState<_CreateTagSheet> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  var _selectedColor = _kPalette.first;
  var _saving = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(tagsListControllerProvider(widget.groupId).notifier)
          .create(name: _controller.text.trim(), color: _selectedColor);
      if (mounted) Navigator.pop(context);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesTagSaved)));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesTagSaveError)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: HoomiSpacing.lg,
        right: HoomiSpacing.lg,
        top: HoomiSpacing.lg,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.add_circle_outline, size: 48, color: colors.accent),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesAddTagCta,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              TextFormField(
                controller: _controller,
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
              HoomiColorPickerField(
                value: _selectedColor,
                onChanged: (v) => setState(() => _selectedColor = v),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton(
                onPressed: _saving ? null : _submit,
                child: Text(l10n.expensesAddTagCta),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: _saving ? null : () => Navigator.pop(context),
                child: Text(
                  l10n.expensesDeleteTagCancel,
                ), // using delete cancel l10n just as a cancel
              ),
              const SizedBox(height: HoomiSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
