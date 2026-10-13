import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/tags_providers.dart';
import '../data/tags_repository.dart';
import '../models/tag_models.dart';
import 'widgets/tag_color_dot.dart';
import 'widgets/tag_delete_dialog.dart';
import 'widgets/tag_editor_sheet.dart';

class TagsListScreen extends ConsumerStatefulWidget {
  const TagsListScreen({super.key, this.openCreate = false});

  /// Opens the new-tag editor on first frame (quick-create entry).
  final bool openCreate;

  @override
  ConsumerState<TagsListScreen> createState() => _TagsListScreenState();
}

class _TagsListScreenState extends ConsumerState<TagsListScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    if (widget.openCreate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) TagEditorSheet.show(context);
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    ref.invalidate(tagsListProvider);
    try {
      await ref.read(tagsListProvider.future);
    } catch (_) {
      // The error state renders from the provider.
    }
  }

  @override
  Widget build(BuildContext context) {
    final tagsAsync = ref.watch(tagsListProvider);
    final perms = ref.watch(tagPermissionsProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        leading: shellLeading(context),
        title: Text(l10n.navTags),
        backgroundColor: colors.bg,
      ),
      floatingActionButton: perms.create
          ? FloatingActionButton.extended(
              heroTag: null,
              tooltip: l10n.tagsNewTag,
              onPressed: () => TagEditorSheet.show(context),
              icon: const Icon(Icons.add),
              label: Text(l10n.tagsNewTag),
            )
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: tagsAsync.when(
                skipLoadingOnRefresh: true,
                skipLoadingOnReload: true,
                loading: () => const LoadingView(),
                error: (e, _) => _Scrollable(
                  child: ErrorView(
                    message: l10n.couldNotLoadTags,
                    retryLabel: l10n.retry,
                    onRetry: () => ref.invalidate(tagsListProvider),
                  ),
                ),
                data: (tags) => _buildList(context, tags, perms),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    List<InventoryTag> tags,
    TagPermissions perms,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (tags.isEmpty) {
      return _Scrollable(
        child: EmptyStateView(
          icon: Icons.sell_outlined,
          title: l10n.tagsEmptyTitle,
          subtitle: l10n.tagsEmptySubtitle,
          action: perms.create
              ? FilledButton.icon(
                  onPressed: () => TagEditorSheet.show(context),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.tagsCreateFirst),
                )
              : null,
        ),
      );
    }

    final query = _query.trim().toLowerCase();
    final visible = query.isEmpty
        ? tags
        : tags
              .where((t) => t.name.toLowerCase().contains(query))
              .toList(growable: false);

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.md,
            HoomiSpacing.sm,
          ),
          sliver: SliverToBoxAdapter(
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _query = v),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.tagsSearchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l10n.clearSearch,
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
            ),
          ),
        ),
        if (visible.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyStateView(
              icon: Icons.search_off,
              title: l10n.tagsNoMatches(_query.trim()),
            ),
          )
        else
          SliverPadding(
            // Room for the extended FAB over the last row.
            padding: const EdgeInsets.only(bottom: 96),
            sliver: SliverList.separated(
              itemCount: visible.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) =>
                  _buildTile(context, visible[index], perms),
            ),
          ),
      ],
    );
  }

  Widget _buildTile(
    BuildContext context,
    InventoryTag tag,
    TagPermissions perms,
  ) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final count = l10n.tagsItemCount(tag.itemCount ?? 0);

    return ListTile(
      leading: SizedBox(
        width: 40,
        child: Center(child: TagColorDot(color: tag.color, size: 20)),
      ),
      title: Text(
        tag.name,
        style: theme.textTheme.bodyLarge,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        tag.description.isEmpty ? count : '$count · ${tag.description}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: perms.edit || perms.delete
          ? PopupMenuButton<_TagAction>(
              tooltip: l10n.tagsMoreActions(tag.name),
              icon: Icon(Icons.more_vert, color: colors.inkSoft),
              onSelected: (action) => switch (action) {
                _TagAction.edit => TagEditorSheet.show(context, tag: tag),
                _TagAction.delete => _confirmDelete(context, tag),
              },
              itemBuilder: (_) => [
                if (perms.edit)
                  PopupMenuItem(
                    value: _TagAction.edit,
                    child: ListTile(
                      leading: const Icon(Icons.edit_outlined),
                      title: Text(l10n.tagsMenuEdit),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    ),
                  ),
                if (perms.delete)
                  PopupMenuItem(
                    value: _TagAction.delete,
                    child: ListTile(
                      leading: Icon(Icons.delete_outline, color: colors.danger),
                      title: Text(
                        l10n.tagsMenuDelete,
                        style: TextStyle(color: colors.danger),
                      ),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    ),
                  ),
              ],
            )
          : null,
      onTap: () => context.push(Routes.tagDetail_(id: tag.id)),
    );
  }

  Future<void> _confirmDelete(BuildContext context, InventoryTag tag) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final repo = ref.read(tagsRepositoryProvider);
    final confirmed = await TagDeleteDialog.show(
      context,
      tagName: tag.name,
      itemCount: tag.itemCount,
    );
    if (!confirmed) return;
    try {
      await repo.deleteTag(tag.id);
      refreshTagViews(ref);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.tagsDeleted(tag.name))),
      );
    } catch (error) {
      // 404: already gone (deleted on another device) — drop it here too.
      if (error is NotFoundException) refreshTagViews(ref);
      messenger.showSnackBar(
        SnackBar(
          content: Text(tagMutationErrorMessage(error, l10n, deleting: true)),
        ),
      );
    }
  }
}

/// Lets a non-list state (error, empty) take part in pull-to-refresh.
class _Scrollable extends StatelessWidget {
  const _Scrollable({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [SliverFillRemaining(hasScrollBody: false, child: child)],
    );
  }
}

enum _TagAction { edit, delete }
