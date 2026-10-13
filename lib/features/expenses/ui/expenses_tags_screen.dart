import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_color_picker_field.dart'
    show HoomiColorPickerField, hexStringToColor;
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../models/expenses_models.dart';

enum _TagViewMode { list, grid }

/// Tags manager scoped to one group (or orphan tags if [groupId] is null).
/// Follows One UI design system specification.
class ExpensesTagsScreen extends ConsumerStatefulWidget {
  const ExpensesTagsScreen({super.key, this.groupId, this.showAppBar = false});

  final String? groupId;

  // Optional app bar integration placeholder:
  // final bool showAppBar;
  final bool showAppBar;

  // Optional app bar constructor placeholder:
  // const ExpensesTagsScreen({super.key, this.showAppBar = true, this.groupId});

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

  /*
  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations l10n, String title) {
    return AppBar(
      title: Text(title),
      leading: const BackButton(),
    );
  }
  */

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
      // Optional app bar integration scaffold placeholder:
      // appBar: widget.showAppBar ? _buildAppBar(context, l10n, title) : null,
      appBar: widget.showAppBar ? AppBar(title: Text(title)) : null,
      floatingActionButton: showDesktopAddButton
          ? null
          : FloatingActionButton(
              tooltip: l10n.expensesAddTagCta,
              backgroundColor: colors.accent,
              foregroundColor: colors.accentInk,
              onPressed: () =>
                  _showTagSheet(context, ref, groupId: widget.groupId),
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
                            title: title,
                            subtitle: l10n.expensesTagCount(allTags.length),
                          ),
                        ),
                        if (showDesktopAddButton)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              end: HoomiOneUi.minimumSideMargin,
                              top: HoomiSpacing.md,
                            ),
                            child: FilledButton.icon(
                              onPressed: () => _showTagSheet(
                                context,
                                ref,
                                groupId: widget.groupId,
                              ),
                              icon: const Icon(Icons.add, size: 20),
                              label: Text(l10n.expensesAddTagCta),
                            ),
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
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: l10n.expensesTagsSearchHint,
                              prefixIcon: const Icon(Icons.search, size: 20),
                              suffixIcon: _searchQuery.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.clear, size: 20),
                                      onPressed: () =>
                                          _searchController.clear(),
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
                        const SizedBox(width: HoomiSpacing.sm),
                        SegmentedButton<_TagViewMode>(
                          segments: [
                            ButtonSegment(
                              value: _TagViewMode.list,
                              icon: const Icon(Icons.view_list, size: 18),
                              tooltip: l10n.expensesTagViewModeList,
                            ),
                            ButtonSegment(
                              value: _TagViewMode.grid,
                              icon: const Icon(Icons.grid_view, size: 18),
                              tooltip: l10n.expensesTagViewModeGrid,
                            ),
                          ],
                          selected: {_viewMode},
                          onSelectionChanged: (selected) {
                            setState(() {
                              _viewMode = selected.first;
                            });
                          },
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
      action: FilledButton(
        onPressed: onAddTag,
        child: Text(l10n.expensesAddTagCta),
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

    // List view with drag reorder when not actively filtered
    return SliverReorderableList(
      itemCount: tags.length,
      onReorder: (oldIndex, newIndex) {
        if (isFiltered) return;
        ref
            .read(tagsListControllerProvider(groupId).notifier)
            .reorder(oldIndex, newIndex);
      },
      itemBuilder: (context, i) {
        final tag = tags[i];
        final color = hexStringToColor(tag.color);
        final colors = Theme.of(context).extension<HoomiColors>()!;
        final l10n = AppLocalizations.of(context)!;

        final rowChild = Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiOneUi.minimumSideMargin,
            vertical: HoomiSpacing.xs,
          ),
          child: HoomiOneUiInteractionBlock(
            padding: EdgeInsets.zero,
            child: ListTile(
              onTap: () =>
                  _showTagSheet(context, ref, groupId: groupId, tag: tag),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.xs,
              ),
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isFiltered)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        end: HoomiSpacing.sm,
                      ),
                      child: Icon(Icons.drag_handle, color: colors.inkMuted),
                    ),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.outlineVariant,
                        width: 1,
                      ),
                    ),
                  ),
                ],
              ),
              title: Text(
                tag.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: colors.ink,
                ),
              ),
              trailing: IconButton(
                tooltip: l10n.expensesDeleteTagConfirm,
                icon: Icon(Icons.delete_outline, color: colors.danger),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final color = hexStringToColor(tag.color);

    return InputChip(
      avatar: CircleAvatar(backgroundColor: color, radius: 8),
      label: Text(tag.name),
      onPressed: () => _showTagSheet(context, ref, groupId: groupId, tag: tag),
      deleteIcon: Icon(Icons.close, size: 18, color: colors.inkMuted),
      deleteButtonTooltipMessage: l10n.expensesDeleteTagConfirm,
      onDeleted: () => _confirmDeleteTag(context, ref, tag, groupId),
      backgroundColor: colors.surfaceAlt,
      side: BorderSide.none,
    );
  }
}

Future<void> _confirmDeleteTag(
  BuildContext context,
  WidgetRef ref,
  TagOut tag,
  String? groupId,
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
      title: l10n.expensesDeleteTagTitle,
      description: l10n.expensesDeleteTagBody,
      destructiveLabel: l10n.expensesDeleteTagConfirm,
      keepLabel: l10n.expensesDeleteTagCancel,
      onConfirm: () async {
        try {
          await ref
              .read(tagsListControllerProvider(groupId).notifier)
              .delete(tag.id);
          _syncOtherTagLists(ref, groupId, tag);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.expensesDeleteTagSuccess)),
            );
          }
        } catch (_) {
          if (context.mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.expensesTagSaveError)));
          }
        }
      },
    ),
  );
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
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final title = _isEdit ? l10n.expensesEditTagTitle : l10n.expensesAddTagCta;

    return Padding(
      padding: EdgeInsetsDirectional.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        start: HoomiSpacing.lg,
        end: HoomiSpacing.lg,
        top: HoomiSpacing.lg,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag handle bar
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

              Icon(
                _isEdit ? Icons.edit_outlined : Icons.add_circle_outline,
                size: 48,
                color: colors.accent,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                title,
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
                autofocus: !_isEdit,
                maxLength: 64,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  labelText: l10n.expensesTagNameLabel,
                  counterText: '',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      HoomiOneUi.compactThumbnailRadius,
                    ),
                  ),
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
              SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: _saving ? null : _submit,
                  child: _saving
                      ? SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: colors.accentInk,
                          ),
                        )
                      : Text(
                          _isEdit ? l10n.commonSave : l10n.expensesAddTagCta,
                        ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              SizedBox(
                height: 48,
                child: TextButton(
                  onPressed: _saving ? null : () => Navigator.pop(context),
                  child: Text(l10n.commonCancel),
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

/// Normalizes a stored tag color to `#RRGGBB` for the picker.
String _tagHex(String raw) {
  final cleaned = raw.trim().replaceFirst('#', '');
  return cleaned.length == 6 && int.tryParse(cleaned, radix: 16) != null
      ? '#${cleaned.toUpperCase()}'
      : _kPalette.first;
}
