import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart'
    show hexStringToColor;
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/tag_groups_list_controller.dart';
import '../models/expenses_models.dart';

/// Tag Groups manager (List pattern): glass group cards with drag-reorder,
/// expand to see the tags, open / rename / delete.
class ExpensesTagGroupsScreen extends ConsumerStatefulWidget {
  const ExpensesTagGroupsScreen({super.key, this.showAppBar = false});

  /// Draws its own glass top bar (the shell route shows its back bar).
  final bool showAppBar;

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
            retryLabel: l10n.commonRetry,
            onRetry: () =>
                ref.read(tagGroupsListControllerProvider.notifier).load(),
          ),
        );
      case TagGroupsListStatus.loaded:
        if (allGroups.isEmpty) {
          sliverBody = SliverFillRemaining(
            hasScrollBody: false,
            child: _TagGroupsEmptyState(
              onAddGroup: () => _showGroupSheet(context, ref),
            ),
          );
        } else if (filteredGroups.isEmpty) {
          sliverBody = SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyStateView(
              icon: Icons.search_off,
              title: l10n.globalSearchNoResults,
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
      backgroundColor: Colors.transparent,
      appBar: widget.showAppBar
          ? shellTopBar(context, title: l10n.expensesTagGroupsTitle)
          : null,
      floatingActionButton: showDesktopAddButton
          ? null
          : HFab(
              label: l10n.expensesAddTagGroupCta,
              onPressed: () => _showGroupSheet(context, ref),
            ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(
          maxWidth: _contentMaxWidth,
          child: CustomScrollView(
            slivers: [
              // With its own bar the title lives there (single source).
              if (!widget.showAppBar)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiOneUi.minimumSideMargin,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: BigTitle(
                            title: l10n.expensesTagGroupsTitle,
                            subtitle: state.status == TagGroupsListStatus.loaded
                                ? l10n.moneyTagsGroupCount(allGroups.length)
                                : null,
                            module: HoomiModule.expenses,
                          ),
                        ),
                        if (showDesktopAddButton)
                          HButton(
                            onPressed: () => _showGroupSheet(context, ref),
                            icon: Icons.add_rounded,
                            label: l10n.expensesAddTagGroupCta,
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
                    child: HField(
                      controller: _searchController,
                      hint: l10n.expensesTagGroupsSearchHint,
                      icon: Icons.search_rounded,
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
              // Keeps the last row clear of the floating Add button.
              if (!showDesktopAddButton && sliverBody is! SliverFillRemaining)
                const SliverToBoxAdapter(child: SizedBox(height: 112)),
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
      action: HButton(
        onPressed: onAddGroup,
        icon: Icons.add_rounded,
        label: l10n.expensesAddTagGroupCta,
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return SliverReorderableList(
      itemCount: groups.length,
      // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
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
          child: GlassCard(
            padding: EdgeInsets.zero,
            child: ExpansionTile(
              shape: const Border(),
              collapsedShape: const Border(),
              tilePadding: const EdgeInsetsDirectional.fromSTEB(14, 4, 6, 4),
              title: Text(
                group.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 16, weight: FontWeight.w700),
              ),
              subtitle: Text(
                l10n.expensesTagCount(count),
                style: hText(context, 14, color: g.inkSoft),
              ),
              leading: Icon(
                isFiltered ? Icons.folder_outlined : Icons.drag_handle,
                color: g.inkMuted,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  HIconButton(
                    label: l10n.expensesTagsTitle,
                    icon: Icons.sell_outlined,
                    onPressed: () async {
                      await context.push(
                        Routes.expensesTagGroupDetail_(groupId: group.id),
                      );
                      // Tags may have been added / edited in the group.
                      await ref
                          .read(tagGroupsListControllerProvider.notifier)
                          .load();
                    },
                  ),
                  const SizedBox(width: 4),
                  HIconButton(
                    label: l10n.expensesRenameTagGroup,
                    icon: Icons.edit_outlined,
                    onPressed: () =>
                        _showGroupSheet(context, ref, group: group),
                  ),
                  const SizedBox(width: 4),
                  HIconButton(
                    label: l10n.expensesDeleteTagGroupConfirm,
                    icon: Icons.delete_outline_rounded,
                    onPressed: () => _confirmDeleteGroup(context, ref, group),
                  ),
                ],
              ),
              childrenPadding: const EdgeInsetsDirectional.fromSTEB(
                14,
                0,
                14,
                8,
              ),
              children: [
                if (tags.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      l10n.expensesTagGroupNoTags,
                      style: hText(context, 14, color: g.inkMuted),
                    ),
                  )
                else
                  for (final (i, tag) in tags.indexed)
                    HRow(
                      divider: true,
                      key: ValueKey('tag-${tag.id}-$i'),
                      leading: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: hexStringToColor(tag.color),
                          shape: BoxShape.circle,
                        ),
                      ),
                      title: Text(tag.name),
                    ),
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
  final messenger = ScaffoldMessenger.of(context);
  final confirmed = await ConfirmDeleteSheet.show(
    context,
    icon: Icons.delete_outline_rounded,
    title: l10n.expensesDeleteTagGroupTitle,
    description: l10n.expensesDeleteTagGroupBody,
    destructiveLabel: l10n.expensesDeleteTagGroupConfirm,
    keepLabel: l10n.expensesDeleteTagGroupCancel,
  );
  if (!confirmed) return;
  try {
    await ref.read(tagGroupsListControllerProvider.notifier).delete(group.id);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.expensesDeleteTagGroupSuccess)),
    );
  } catch (_) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.expensesTagGroupSaveError)),
    );
  }
}

// ─── Create / Rename Group Sheet ─────────────────────────────────────────────

Future<void> _showGroupSheet(
  BuildContext context,
  WidgetRef ref, {
  TagGroupOut? group,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: group == null
        ? l10n.expensesAddTagGroupCta
        : l10n.expensesRenameTagGroup,
    builder: (_) => _TagGroupSheet(group: group),
  );
}

class _TagGroupSheet extends ConsumerStatefulWidget {
  const _TagGroupSheet({this.group});

  /// Non-null → rename mode.
  final TagGroupOut? group;

  @override
  ConsumerState<_TagGroupSheet> createState() => _TagGroupSheetState();
}

class _TagGroupSheetState extends ConsumerState<_TagGroupSheet> {
  late final _controller = TextEditingController(
    text: widget.group?.name ?? '',
  );
  final _formKey = GlobalKey<FormState>();
  var _saving = false;

  bool get _isEdit => widget.group != null;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    final notifier = ref.read(tagGroupsListControllerProvider.notifier);
    try {
      if (_isEdit) {
        await notifier.rename(widget.group!.id, _controller.text.trim());
      } else {
        await notifier.create(_controller.text.trim());
      }
      if (mounted) Navigator.pop(context);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesTagGroupSaved)),
      );
    } catch (_) {
      if (mounted) setState(() => _saving = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesTagGroupSaveError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _controller,
            autofocus: true,
            maxLength: 64,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: l10n.expensesTagGroupNameLabel,
              counterText: '',
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.expensesTagGroupNameRequired;
              }
              final taken = ref
                  .read(tagGroupsListControllerProvider.notifier)
                  .isNameTaken(value, exceptId: widget.group?.id);
              if (taken) return l10n.expensesTagGroupNameDuplicate;
              return null;
            },
          ),
          const SizedBox(height: HoomiSpacing.lg),
          HButton(
            full: true,
            loading: _saving,
            onPressed: _submit,
            label: _isEdit ? l10n.commonSave : l10n.expensesAddTagGroupCta,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          HButton.ghost(
            full: true,
            onPressed: _saving ? null : () => Navigator.pop(context),
            label: l10n.commonCancel,
          ),
        ],
      ),
    );
  }
}
