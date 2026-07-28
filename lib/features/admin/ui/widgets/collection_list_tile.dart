import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/collections_controller.dart';
import '../../data/admin_repository.dart';
import '../../models/admin_models.dart';

class CollectionListTile extends ConsumerStatefulWidget {
  const CollectionListTile({super.key, required this.collection});

  final AdminCollection collection;

  @override
  ConsumerState<CollectionListTile> createState() => _CollectionListTileState();
}

class _CollectionListTileState extends ConsumerState<CollectionListTile> {
  bool _expanded = false;
  Future<List<MemberDetail>>? _membersFuture;

  void _onExpansionChanged(bool expanded) {
    setState(() {
      _expanded = expanded;
      if (expanded && _membersFuture == null) {
        _membersFuture = ref
            .read(adminRepositoryProvider)
            .fetchCollectionMembers(widget.collection.id);
      }
    });
  }

  Future<void> _removeMember(MemberDetail member) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.person_remove_outlined,
        title: l10n.adminRemoveMemberTitle,
        description: l10n.adminRemoveMemberBody(member.userName),
        destructiveLabel: l10n.adminRemoveMemberAction,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          try {
            await ref
                .read(adminRepositoryProvider)
                .removeCollectionMember(widget.collection.id, member.userId);
            if (!mounted) return;
            setState(() {
              _membersFuture = ref
                  .read(adminRepositoryProvider)
                  .fetchCollectionMembers(widget.collection.id);
            });
          } catch (error, stackTrace) {
            printError(
              error,
              stackTrace,
              '[CollectionListTile] remove member failed',
            );
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.adminRemoveMemberError)),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDeleting = ref.watch(
      collectionsControllerProvider.select(
        (state) => state.deletingId == widget.collection.id,
      ),
    );
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: EdgeInsets.zero,
      child: ExpansionTile(
        leading: CircleAvatar(
          radius: 20,
          backgroundColor: colorScheme.primaryContainer,
          child: const Icon(Icons.folder_outlined),
        ),
        title: Text(widget.collection.name, style: theme.textTheme.bodyLarge),
        subtitle: Text(
          l10n.adminCollectionMetadata(
            widget.collection.owners.isNotEmpty
                ? widget.collection.owners.first
                : l10n.adminCollectionOwnerUnknown,
            l10n.adminCollectionMemberCount(widget.collection.memberCount),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: isDeleting
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : IconButton(
                icon: const Icon(Icons.delete_outline),
                color: colorScheme.error,
                tooltip: l10n.adminDeleteCollection,
                onPressed: () => _confirmDelete(context, ref),
              ),
        onExpansionChanged: _onExpansionChanged,
        children: [
          if (_expanded)
            FutureBuilder<List<MemberDetail>>(
              future: _membersFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(HoomiSpacing.md),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (snapshot.hasError) {
                  return Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Column(
                      children: [
                        Text(
                          l10n.adminCollectionMembersLoadError,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.error,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        FilledButton.tonal(
                          onPressed: () => setState(() {
                            _membersFuture = ref
                                .read(adminRepositoryProvider)
                                .fetchCollectionMembers(widget.collection.id);
                          }),
                          child: Text(l10n.retry),
                        ),
                      ],
                    ),
                  );
                }
                final members = snapshot.data ?? [];
                if (members.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.all(HoomiSpacing.md),
                    child: Center(
                      child: Text(l10n.adminCollectionMembersEmpty),
                    ),
                  );
                }
                return Column(
                  children: members
                      .map(
                        (m) => _MemberTile(
                          member: m,
                          onRemove: () => _removeMember(m),
                        ),
                      )
                      .toList(),
                );
              },
            ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();

    final result = await showDialog<bool?>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminDeleteCollection),
        content: Text(l10n.adminDeleteCollectionConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: hoomiColors?.danger ?? colorScheme.error,
            ),
            child: Text(l10n.adminDelete),
          ),
        ],
      ),
    );

    if (result == true) {
      if (!context.mounted) return;
      ref
          .read(collectionsControllerProvider.notifier)
          .deleteCollection(widget.collection.id);
    }
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({required this.member, required this.onRemove});

  final MemberDetail member;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return ListTile(
      leading: CircleAvatar(
        child: Text(
          member.userName.isNotEmpty ? member.userName[0].toUpperCase() : '?',
        ),
      ),
      title: Text(member.userName, style: theme.textTheme.bodyMedium),
      subtitle: Text(
        l10n.adminMemberEmailRole(member.userEmail, member.roleName),
      ),
      trailing: IconButton(
        icon: Icon(
          Icons.person_remove_outlined,
          color: theme.colorScheme.error,
        ),
        tooltip: l10n.adminRemoveMemberAction,
        onPressed: onRemove,
      ),
    );
  }
}
