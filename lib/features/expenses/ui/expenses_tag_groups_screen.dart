import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/tag_groups_list_controller.dart';
import '../models/expenses_models.dart';

/// Top-level Tag Groups manager with drag-reorder + add/delete.
/// Follows One UI design system specification.
class ExpensesTagGroupsScreen extends ConsumerStatefulWidget {
  const ExpensesTagGroupsScreen({super.key, this.showAppBar = false});

  // Optional app bar integration placeholder:
  // final bool showAppBar;
  final bool showAppBar;

  // Optional app bar constructor placeholder:
  // const ExpensesTagGroupsScreen({super.key, this.showAppBar = true});

  @override
  ConsumerState<ExpensesTagGroupsScreen> createState() =>
      _ExpensesTagGroupsScreenState();
}

class _ExpensesTagGroupsScreenState
    extends ConsumerState<ExpensesTagGroupsScreen> {
  static const double _desktopBreakpoint = 900;
  static const double _contentMaxWidth = HoomiOneUi.defaultMaxContentWidth;

  late final TextEditingController _searchController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /*
  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations l10n) {
    return AppBar(
      title: Text(l10n.expensesTagGroupsTitle),
      leading: const BackButton(),
    );
  }
  */

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(tagGroupsListControllerProvider);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final showDesktopAddButton = screenWidth >= _desktopBreakpoint;

    final allGroups = state.groups;
    final filteredGroups = _searchQuery.isEmpty
        ? allGroups
        : allGroups
              .where((g) => g.name.toLowerCase().contains(_searchQuery))
              .toList(growable: false);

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
        if (allGroups.isEmpty) {
          sliverBody = SliverFillRemaining(
            hasScrollBody: false,
            child: _TagGroupsEmptyState(
              onAddGroup: () => _showCreateGroupSheet(context, ref),
            ),
          );
        } else if (filteredGroups.isEmpty) {
          sliverBody = SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: Text(
                  l10n.globalSearchNoResults,
                  style: TextStyle(fontSize: 16, color: colors.inkMuted),
                ),
              ),
            ),
          );
        } else {
          sliverBody = _TagGroupsList(
            groups: filteredGroups,
            tagCountFor: state.tagsForGroup,
            isFiltered: _searchQuery.isNotEmpty,
          );
        }
    }

    return Scaffold(
      // Optional app bar integration scaffold placeholder:
      // appBar: widget.showAppBar ? _buildAppBar(context, l10n) : null,
      appBar: widget.showAppBar
          ? AppBar(title: Text(l10n.expensesTagGroupsTitle))
          : null,
      floatingActionButton: showDesktopAddButton
          ? null
          : FloatingActionButton(
              tooltip: l10n.expensesAddTagGroupCta,
              backgroundColor: colors.accent,
              foregroundColor: colors.accentInk,
              onPressed: () => _showCreateGroupSheet(context, ref),
              child: const Icon(Icons.add),
            ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(
          maxWidth: _contentMaxWidth,
          child: CustomScrollView(
            slivers: [
              // When optional app bar support is enabled, hide this page header so the
              // title and navigation action remain single-source.
              if (!widget.showAppBar)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: HoomiOneUiViewingHeader(
                            title: l10n.expensesTagGroupsTitle,
                            subtitle: '',
                          ),
                        ),
                        if (showDesktopAddButton)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              end: HoomiOneUi.minimumSideMargin,
                              top: HoomiSpacing.md,
                            ),
                            child: FilledButton.icon(
                              onPressed: () =>
                                  _showCreateGroupSheet(context, ref),
                              icon: const Icon(Icons.add, size: 20),
                              label: Text(l10n.expensesAddTagGroupCta),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

              if (state.status == TagGroupsListStatus.loaded &&
                  allGroups.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiOneUi.minimumSideMargin,
                    ).copyWith(bottom: HoomiSpacing.md),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: l10n.expensesTagGroupsSearchHint,
                        prefixIcon: const Icon(Icons.search, size: 20),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 20),
                                onPressed: () => _searchController.clear(),
                              )
                            : null,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: HoomiSpacing.md,
                          vertical: HoomiSpacing.sm,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            HoomiOneUi.compactThumbnailRadius,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              if (state.error != null &&
                  state.status == TagGroupsListStatus.loaded)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiOneUi.minimumSideMargin,
                    ).copyWith(bottom: HoomiSpacing.sm),
                    child: HoomiInlineErrorBanner(
                      message: l10n.expensesTagGroupSaveError,
                      retryLabel: l10n.retry,
                      onRetry: () => ref
                          .read(tagGroupsListControllerProvider.notifier)
                          .load(),
                    ),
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

class _TagGroupsEmptyState extends StatelessWidget {
  const _TagGroupsEmptyState({required this.onAddGroup});

  final VoidCallback onAddGroup;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return EmptyStateView(
      icon: Icons.label_outline,
      title: l10n.expensesTagGroupsEmpty,
      subtitle: l10n.expensesTagGroupsEmptyBody,
      action: FilledButton(
        onPressed: onAddGroup,
        child: Text(l10n.expensesAddTagGroupCta),
      ),
    );
  }
}

// ─── Group List (drag-reorder) ────────────────────────────────────────────────

class _TagGroupsList extends ConsumerWidget {
  const _TagGroupsList({
    required this.groups,
    required this.tagCountFor,
    required this.isFiltered,
  });

  final List<TagGroupOut> groups;
  final List<TagOut> Function(String groupId) tagCountFor;
  final bool isFiltered;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return SliverReorderableList(
      itemCount: groups.length,
      onReorder: (oldIndex, newIndex) {
        if (isFiltered) return;
        ref
            .read(tagGroupsListControllerProvider.notifier)
            .reorder(oldIndex, newIndex);
      },
      itemBuilder: (context, i) {
        final group = groups[i];
        final tags = tagCountFor(group.id);
        final count = tags.length;

        final itemWidget = Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiOneUi.minimumSideMargin,
            vertical: HoomiSpacing.xs,
          ),
          child: HoomiOneUiInteractionBlock(
            padding: EdgeInsets.zero,
            child: ExpansionTile(
              shape: const Border(),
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
              leading: isFiltered
                  ? Icon(Icons.folder_outlined, color: colors.inkMuted)
                  : Icon(Icons.drag_handle, color: colors.inkMuted),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: l10n.expensesAddTagCta,
                    icon: Icon(Icons.add, color: colors.accent),
                    onPressed: () => context.push(
                      Routes.expensesTagGroupDetail_(groupId: group.id),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.expensesDeleteTagGroupConfirm,
                    icon: Icon(Icons.delete_outline, color: colors.danger),
                    onPressed: () => _confirmDeleteGroup(context, ref, group),
                  ),
                ],
              ),
              children: [
                if (tags.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Text(
                      l10n.expensesTagGroupNoTags,
                      style: TextStyle(color: colors.inkMuted),
                    ),
                  )
                else
                  ...tags.map((tag) {
                    final hex = tag.color.replaceFirst('#', '').padLeft(6, '0');
                    final color = Color(int.parse('FF$hex', radix: 16));
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.lg,
                      ),
                      leading: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      title: Text(tag.name),
                    );
                  }),
              ],
            ),
          ),
        );

        if (isFiltered) {
          return KeyedSubtree(key: ValueKey(group.id), child: itemWidget);
        }

        return ReorderableDelayedDragStartListener(
          key: ValueKey(group.id),
          index: i,
          child: itemWidget,
        );
      },
    );
  }
}

Future<void> _confirmDeleteGroup(
  BuildContext context,
  WidgetRef ref,
  TagGroupOut group,
) async {
  final l10n = AppLocalizations.of(context)!;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: false,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => ConfirmDeleteSheet(
      icon: Icons.delete_outline,
      title: l10n.expensesDeleteTagGroupTitle,
      description: l10n.expensesDeleteTagGroupBody,
      destructiveLabel: l10n.expensesDeleteTagGroupConfirm,
      keepLabel: l10n.expensesDeleteTagGroupCancel,
      onConfirm: () async {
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
      },
    ),
  );
}

// ─── Create Group Sheet ───────────────────────────────────────────────────────

Future<void> _showCreateGroupSheet(BuildContext context, WidgetRef ref) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => const _CreateTagGroupSheet(),
  );
}

class _CreateTagGroupSheet extends ConsumerStatefulWidget {
  const _CreateTagGroupSheet();

  @override
  ConsumerState<_CreateTagGroupSheet> createState() =>
      _CreateTagGroupSheetState();
}

class _CreateTagGroupSheetState extends ConsumerState<_CreateTagGroupSheet> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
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
          .read(tagGroupsListControllerProvider.notifier)
          .create(_controller.text.trim());
      if (mounted) Navigator.pop(context);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesTagGroupSaved)));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesTagGroupSaveError)));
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
              // Drag handle
              Center(
                child: Container(
                  width: 32,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                  decoration: BoxDecoration(
                    color: colors.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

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
                controller: _controller,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: l10n.expensesTagGroupNameLabel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.compactThumbnailRadius,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return l10n.expensesTagGroupNameRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.lg),
              SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: _saving ? null : _submit,
                  child: _saving
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : Text(l10n.expensesAddTagGroupCta),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              SizedBox(
                height: 48,
                child: TextButton(
                  onPressed: _saving ? null : () => Navigator.pop(context),
                  child: Text(l10n.expensesDeleteTagGroupCancel),
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
