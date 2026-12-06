import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart'
    show HoomiColorPickerField, hexStringToColor;
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../models/expenses_models.dart';

enum _TagViewMode { list, grid }

/// Tags manager scoped to one group (or orphan tags if [groupId] is null):
/// List pattern with glass rows (drag to reorder) or a chip grid.
class ExpensesTagsScreen extends ConsumerStatefulWidget {
  const ExpensesTagsScreen({super.key, this.groupId, this.showAppBar = false});

  final String? groupId;

  /// Draws its own glass top bar (the shell routes show their back bar).
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTagsScreen> createState() => _ExpensesTagsScreenState();
}

class _ExpensesTagsScreenState extends ConsumerState<ExpensesTagsScreen> {
  static const double _desktopBreakpoint = 900;
  static const double _contentMaxWidth = HoomiOneUi.defaultMaxContentWidth;

  late final TextEditingController _searchController;
  _TagViewMode _viewMode = _TagViewMode.list;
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
    final state = ref.watch(tagsListControllerProvider(widget.groupId));
    final screenWidth = MediaQuery.sizeOf(context).width;
    final showDesktopAddButton = screenWidth >= _desktopBreakpoint;

    String title;
    if (widget.groupId != null) {
      final groups = ref.watch(tagGroupsListControllerProvider).groups;
      final group = groups.where((g) => g.id == widget.groupId).firstOrNull;
      title = group?.name ?? l10n.expensesTagsTitle;
    } else {
      title = l10n.expensesTagsTitle;
    }

    final allTags = state.tags;
    final filteredTags = _searchQuery.isEmpty
        ? allTags
        : allTags
              .where((t) => t.name.toLowerCase().contains(_searchQuery))
              .toList(growable: false);

    Widget sliverBody;
    switch (state.status) {
      case TagsListStatus.initial:
      case TagsListStatus.loading:
        sliverBody = const SliverFillRemaining(child: LoadingView());
      case TagsListStatus.error:
        sliverBody = SliverFillRemaining(
          child: ErrorView(
            message: l10n.expensesTagsLoadError,
            retryLabel: l10n.commonRetry,
            onRetry: () => ref
                .read(tagsListControllerProvider(widget.groupId).notifier)
                .load(),
          ),
        );
      case TagsListStatus.loaded:
        if (allTags.isEmpty) {
          sliverBody = SliverFillRemaining(
            hasScrollBody: false,
            child: _TagsEmptyState(
              groupId: widget.groupId,
              onAddTag: () =>
                  _showTagSheet(context, ref, groupId: widget.groupId),
            ),
          );
        } else if (filteredTags.isEmpty) {
          sliverBody = SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyStateView(
              icon: Icons.search_off,
              title: l10n.globalSearchNoResults,
            ),
          );
        } else {
          sliverBody = _TagListContent(
            tags: filteredTags,
            groupId: widget.groupId,
            viewMode: _viewMode,
            isFiltered: _searchQuery.isNotEmpty,
          );
        }
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: widget.showAppBar ? shellTopBar(context, title: title) : null,
      floatingActionButton: showDesktopAddButton
          ? null
          : HFab(
              label: l10n.expensesAddTagCta,
              onPressed: () =>
                  _showTagSheet(context, ref, groupId: widget.groupId),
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
                            title: title,
                            subtitle: l10n.expensesTagCount(allTags.length),
                            module: HoomiModule.expenses,
                          ),
                        ),
                        if (showDesktopAddButton)
                          HButton(
                            onPressed: () => _showTagSheet(
                              context,
                              ref,
                              groupId: widget.groupId,
                            ),
                            icon: Icons.add_rounded,
                            label: l10n.expensesAddTagCta,
                          ),
                      ],
                    ),
                  ),
                ),

              if (state.status == TagsListStatus.loaded && allTags.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiOneUi.minimumSideMargin,
                    ).copyWith(bottom: HoomiSpacing.md),
                    child: Row(
                      children: [
                        Expanded(
                          child: HField(
                            controller: _searchController,
                            hint: l10n.expensesTagsSearchHint,
                            icon: Icons.search_rounded,
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 116,
                          child: HSeg<_TagViewMode>(
                            options: [
                              HSegOption(
                                value: _TagViewMode.list,
                                icon: Icons.view_list_rounded,
                                tooltip: l10n.expensesTagViewModeList,
                              ),
                              HSegOption(
                                value: _TagViewMode.grid,
                                icon: Icons.grid_view_rounded,
                                tooltip: l10n.expensesTagViewModeGrid,
                              ),
                            ],
                            value: _viewMode,
                            onChanged: (mode) =>
                                setState(() => _viewMode = mode),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              if (state.error != null && state.status == TagsListStatus.loaded)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiOneUi.minimumSideMargin,
                    ).copyWith(bottom: HoomiSpacing.sm),
                    child: HoomiInlineErrorBanner(
                      message: l10n.expensesTagSaveError,
                      retryLabel: l10n.retry,
                      onRetry: () => ref
                          .read(
                            tagsListControllerProvider(widget.groupId).notifier,
                          )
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

class _TagsEmptyState extends StatelessWidget {
  const _TagsEmptyState({required this.groupId, required this.onAddTag});

  final String? groupId;
  final VoidCallback onAddTag;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return EmptyStateView(
      icon: Icons.tag,
      title: l10n.expensesTagsEmpty,
      subtitle: l10n.expensesTagsEmptyBody,
      action: HButton(
        onPressed: onAddTag,
        icon: Icons.add_rounded,
        label: l10n.expensesAddTagCta,
      ),
    );
  }
}

// ─── Tag List & Grid Content ──────────────────────────────────────────────────

class _TagListContent extends ConsumerWidget {
  const _TagListContent({
    required this.tags,
    required this.groupId,
    required this.viewMode,
    required this.isFiltered,
  });

  final List<TagOut> tags;
  final String? groupId;
  final _TagViewMode viewMode;
  final bool isFiltered;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (viewMode == _TagViewMode.grid) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiOneUi.minimumSideMargin,
          vertical: HoomiSpacing.xs,
        ),
        sliver: SliverToBoxAdapter(
          child: GlassCard(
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

    // List view with drag reorder when not actively filtered
    return SliverReorderableList(
      itemCount: tags.length,
      // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
      onReorder: (oldIndex, newIndex) {
        if (isFiltered) return;
        ref
            .read(tagsListControllerProvider(groupId).notifier)
            .reorder(oldIndex, newIndex);
      },
      itemBuilder: (context, i) {
        final tag = tags[i];
        final color = hexStringToColor(tag.color);
        final g = context.glass;
        final l10n = AppLocalizations.of(context)!;

        final rowChild = Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiOneUi.minimumSideMargin,
            vertical: 5,
          ),
          child: GlassCard(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 6, 0),
            child: HRow(
              onTap: () =>
                  _showTagSheet(context, ref, groupId: groupId, tag: tag),
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isFiltered)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 10),
                      child: Icon(Icons.drag_handle, color: g.inkMuted),
                    ),
                  _TagDot(color: color, size: 24),
                ],
              ),
              title: Text(tag.name),
              trailing: HIconButton(
                label: l10n.expensesDeleteTagConfirm,
                icon: Icons.delete_outline_rounded,
                onPressed: () => _confirmDeleteTag(context, ref, tag, groupId),
              ),
            ),
          ),
        );

        if (isFiltered) {
          return KeyedSubtree(key: ValueKey(tag.id), child: rowChild);
        }

        return ReorderableDelayedDragStartListener(
          key: ValueKey(tag.id),
          index: i,
          child: rowChild,
        );
      },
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final pill = BorderRadius.circular(999);

    return Pressable(
      onTap: () => _showTagSheet(context, ref, groupId: groupId, tag: tag),
      borderRadius: pill,
      child: GlassSurface(
        decoration: g.card(radius: 999).copyWith(boxShadow: const []),
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _TagDot(color: hexStringToColor(tag.color), size: 14),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  tag.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 14, weight: FontWeight.w600),
                ),
              ),
              IconButton(
                tooltip: l10n.expensesDeleteTagConfirm,
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                icon: Icon(Icons.close_rounded, size: 18, color: g.inkMuted),
                onPressed: () => _confirmDeleteTag(context, ref, tag, groupId),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TagDot extends StatelessWidget {
  const _TagDot({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
      border: Border.all(color: context.glass.hair),
    ),
  );
}

Future<void> _confirmDeleteTag(
  BuildContext context,
  WidgetRef ref,
  TagOut tag,
  String? groupId,
) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final confirmed = await ConfirmDeleteSheet.show(
    context,
    icon: Icons.delete_outline_rounded,
    title: l10n.expensesDeleteTagTitle,
    description: l10n.expensesDeleteTagBody,
    destructiveLabel: l10n.expensesDeleteTagConfirm,
    keepLabel: l10n.expensesDeleteTagCancel,
  );
  if (!confirmed) return;
  try {
    await ref.read(tagsListControllerProvider(groupId).notifier).delete(tag.id);
    _syncOtherTagLists(ref, groupId, tag);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.expensesDeleteTagSuccess)),
    );
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.expensesTagSaveError)));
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

/// Other lists that show the same tags (the all-tags list, the group's list
/// and the tag-groups / transaction pickers) would otherwise stay stale.
void _syncOtherTagLists(WidgetRef ref, String? groupId, TagOut? tag) {
  ref.invalidate(tagGroupsListControllerProvider);
  if (groupId != null) {
    ref.invalidate(tagsListControllerProvider(null));
  } else if (tag?.tagGroupId != null) {
    ref.invalidate(tagsListControllerProvider(tag!.tagGroupId));
  }
}

Future<void> _showTagSheet(
  BuildContext context,
  WidgetRef ref, {
  required String? groupId,
  TagOut? tag,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: tag == null ? l10n.expensesAddTagCta : l10n.expensesEditTagTitle,
    builder: (_) => _TagSheet(groupId: groupId, tag: tag),
  );
}

class _TagSheet extends ConsumerStatefulWidget {
  const _TagSheet({required this.groupId, this.tag});

  final String? groupId;

  /// Non-null → edit mode.
  final TagOut? tag;

  @override
  ConsumerState<_TagSheet> createState() => _TagSheetState();
}

class _TagSheetState extends ConsumerState<_TagSheet> {
  late final _controller = TextEditingController(text: widget.tag?.name ?? '');
  final _formKey = GlobalKey<FormState>();
  late var _selectedColor = widget.tag == null
      ? _kPalette.first
      : _tagHex(widget.tag!.color);
  var _saving = false;

  bool get _isEdit => widget.tag != null;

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
    final notifier = ref.read(
      tagsListControllerProvider(widget.groupId).notifier,
    );
    try {
      if (_isEdit) {
        await notifier.update(
          widget.tag!.id,
          name: _controller.text.trim(),
          color: _selectedColor,
        );
      } else {
        await notifier.create(
          name: _controller.text.trim(),
          color: _selectedColor,
        );
      }
      _syncOtherTagLists(ref, widget.groupId, widget.tag);
      if (mounted) Navigator.pop(context);
      messenger.showSnackBar(SnackBar(content: Text(l10n.expensesTagSaved)));
    } catch (_) {
      if (mounted) setState(() => _saving = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesTagSaveError)),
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
            autofocus: !_isEdit,
            maxLength: 64,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: l10n.expensesTagNameLabel,
              counterText: '',
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return l10n.expensesTagNameRequired;
              }
              final taken = ref
                  .read(tagsListControllerProvider(widget.groupId).notifier)
                  .isNameTaken(value, exceptId: widget.tag?.id);
              if (taken) return l10n.expensesTagNameDuplicate;
              return null;
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.expensesTagColorLabel,
            style: hText(context, 14.5, weight: FontWeight.w800),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          HoomiColorPickerField(
            value: _selectedColor,
            onChanged: (v) => setState(() => _selectedColor = v),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          HButton(
            full: true,
            loading: _saving,
            onPressed: _submit,
            label: _isEdit ? l10n.commonSave : l10n.expensesAddTagCta,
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

/// Normalizes a stored tag color to `#RRGGBB` for the picker.
String _tagHex(String raw) {
  final cleaned = raw.trim().replaceFirst('#', '');
  return cleaned.length == 6 && int.tryParse(cleaned, radix: 16) != null
      ? '#${cleaned.toUpperCase()}'
      : _kPalette.first;
}
