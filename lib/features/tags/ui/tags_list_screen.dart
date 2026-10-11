import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/tags_repository.dart';
import '../models/tag_models.dart';
import 'widgets/tag_delete_dialog.dart';
import 'widgets/tag_inline_editor.dart';
import '../../../core/routing/adaptive_shell.dart';

final _tagsProvider = FutureProvider<List<InventoryTag>>(
  (ref) => ref.read(tagsRepositoryProvider).fetchTags(),
);

class TagsListScreen extends ConsumerStatefulWidget {
  const TagsListScreen({super.key, this.openCreate = false});

  /// Opens the new-tag editor on first frame (quick-create entry).
  final bool openCreate;

  @override
  ConsumerState<TagsListScreen> createState() => _TagsListScreenState();
}

class _TagsListScreenState extends ConsumerState<TagsListScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.openCreate) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openEditor(context, ref, tag: null);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tagsAsync = ref.watch(_tagsProvider);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        leading: shellLeading(context),
        title: Text(l10n.navTags),
        backgroundColor: colors.bg,
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        tooltip: l10n.tagsNewTag,
        backgroundColor: colors.accent,
        foregroundColor: colors.bg,
        onPressed: () => _openEditor(context, ref, tag: null),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: tagsAsync.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(
            message: l10n.couldNotLoadTags,
            retryLabel: l10n.retry,
            onRetry: () => ref.invalidate(_tagsProvider),
          ),
          data: (tags) => ListView.separated(
            itemCount: tags.length,
            separatorBuilder: (_, i) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final tag = tags[index];
              final tagColor = _parseTagColor(tag.color);
              return ListTile(
                leading: CircleAvatar(backgroundColor: tagColor, radius: 12),
                title: Text(tag.name, style: theme.textTheme.bodyLarge),
                subtitle: Text('${tag.itemCount ?? 0} items'),
                trailing: PopupMenuButton<_TagAction>(
                  tooltip: l10n.tagsMoreActions(tag.name),
                  icon: Icon(Icons.more_vert, color: colors.inkSoft),
                  onSelected: (action) =>
                      _handleAction(context, ref, action, tag),
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: _TagAction.edit,
                      child: ListTile(
                        leading: const Icon(Icons.edit_outlined),
                        title: Text(l10n.tagsMenuEdit),
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                      ),
                    ),
                    PopupMenuItem(
                      value: _TagAction.delete,
                      child: ListTile(
                        leading: Icon(
                          Icons.delete_outline,
                          color: colors.danger,
                        ),
                        title: Text(
                          l10n.tagsMenuDelete,
                          style: TextStyle(color: colors.danger),
                        ),
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                      ),
                    ),
                  ],
                ),
                onTap: () => context.push('/tags/${tag.id}'),
              );
            },
          ),
        ),
      ),
    );
  }

  void _handleAction(
    BuildContext context,
    WidgetRef ref,
    _TagAction action,
    InventoryTag tag,
  ) {
    switch (action) {
      case _TagAction.edit:
        _openEditor(context, ref, tag: tag);
      case _TagAction.delete:
        _confirmDelete(context, ref, tag);
    }
  }

  Future<void> _openEditor(
    BuildContext context,
    WidgetRef ref, {
    required InventoryTag? tag,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => TagInlineEditor(
        initialTag: tag,
        onDone: () {
          ref.invalidate(_tagsProvider);
        },
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    InventoryTag tag,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final repo = ref.read(tagsRepositoryProvider);
    await TagDeleteDialog.show(
      context,
      tagName: tag.name.isEmpty ? l10n.tagsNewTag : tag.name,
      itemCount: tag.itemCount,
      onConfirm: () async {
        try {
          await repo.deleteTag(tag.id);
          ref.invalidate(_tagsProvider);
        } catch (_) {
          // ponytail: surfaced via repo's _guard → AppException; list re-fetches on next view.
        }
      },
    );
  }

  Color _parseTagColor(String hex) {
    if (hex.isEmpty) return const Color(0xFF9E9E9E);
    final value = int.tryParse(hex.replaceFirst('#', '0xFF'));
    return value != null ? Color(value) : const Color(0xFF9E9E9E);
  }
}

enum _TagAction { edit, delete }
