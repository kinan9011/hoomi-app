import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/tags_providers.dart';
import '../data/tags_repository.dart';
import '../models/tag_models.dart';
import 'widgets/tag_color_dot.dart';
import 'widgets/tag_delete_dialog.dart';
import 'widgets/tag_editor_sheet.dart';

/// Tags (`TagsScreen`, `hoomi-screens3.jsx:270`): big title, search, a glass
/// list of colour-toned rows and a "New tag" FAB.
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
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: perms.create
          ? HFab(
              label: l10n.tagsNewTag,
              onPressed: () => TagEditorSheet.show(context),
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: _refresh,
        children: [
          BigTitle(
            title: l10n.navTags,
            subtitle: l10n.moduleDescTags,
            module: HoomiModule.tags,
          ),
          ...tagsAsync.when(
            skipLoadingOnRefresh: true,
            skipLoadingOnReload: true,
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (e, _) => [
              ErrorView(
                message: l10n.couldNotLoadTags,
                retryLabel: l10n.retry,
                onRetry: () => ref.invalidate(tagsListProvider),
              ),
            ],
            data: (tags) => _buildList(context, tags, perms),
          ),
          // Keeps the last row clear of the FAB.
          if (perms.create) const SizedBox(height: 72),
        ],
      ),
    );
  }

  List<Widget> _buildList(
    BuildContext context,
    List<InventoryTag> tags,
    TagPermissions perms,
  ) {
    final l10n = AppLocalizations.of(context)!;
    if (tags.isEmpty) {
      return [
        EmptyStateView(
          icon: Icons.sell_outlined,
          title: l10n.tagsEmptyTitle,
          subtitle: l10n.tagsEmptySubtitle,
          actionLabel: perms.create ? l10n.tagsCreateFirst : null,
          actionIcon: Icons.add_rounded,
          onAction: perms.create ? () => TagEditorSheet.show(context) : null,
        ),
      ];
    }

    final query = _query.trim().toLowerCase();
    final visible = query.isEmpty
        ? tags
        : tags
              .where((t) => t.name.toLowerCase().contains(query))
              .toList(growable: false);

    return [
      HField(
        controller: _searchController,
        hint: l10n.tagsSearchHint,
        icon: Icons.search_rounded,
        onChanged: (v) => setState(() => _query = v),
      ),
      const SizedBox(height: 14),
      if (visible.isEmpty)
        EmptyStateView(
          icon: Icons.search_off,
          title: l10n.tagsNoMatches(_query.trim()),
        )
      else
        GlassList(children: [for (final tag in visible) _buildRow(tag, perms)]),
    ];
  }

  Widget _buildRow(InventoryTag tag, TagPermissions perms) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final count = l10n.tagsItemCount(tag.itemCount ?? 0);

    return HRow(
      leading: TagToneIcon(color: tag.color),
      title: Text(tag.name),
      subtitle: Text(
        tag.description.isEmpty ? count : '$count · ${tag.description}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: perms.edit || perms.delete
          ? PopupMenuButton<_TagAction>(
              tooltip: l10n.tagsMoreActions(tag.name),
              icon: Icon(Icons.more_vert, color: g.inkSoft),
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
                      leading: Icon(Icons.delete_outline, color: g.danger.fg),
                      title: Text(
                        l10n.tagsMenuDelete,
                        style: TextStyle(color: g.danger.fg),
                      ),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                    ),
                  ),
              ],
            )
          : Icon(Icons.chevron_right_rounded, color: g.inkMuted),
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

enum _TagAction { edit, delete }
